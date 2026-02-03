# AI Agents Workshop: Database Builder

This project implements a multi-agent system using Google's Agent Development Kit (ADK) to automatically design and build SQLite databases from natural language requirements.

## Overview

The system employs a sequential chain of three specialized AI agents to transform a user's high-level description into a fully functional SQLite database.

### The Agent Workflow

The `root_db_builder` agent orchestrates the following three sub-agents in a sequential pipeline:

1.  **Requirements Writer Agent** (`agents/requirements_writer`)
    *   **Role**: Business Analyst / Requirements Engineer
    *   **Input**: User's natural language query (e.g., "Create a library management system").
    *   **Output**: A comprehensive Database Requirements Document.
    *   **Task**: Analyzes the request to identify entities, attributes, and relationships. It produces a detailed text file describing the data needs.

2.  **Designer Agent** (`agents/designer`)
    *   **Role**: Database Architect
    *   **Input**: Database Requirements Document (from the previous step).
    *   **Output**: Database Design Specification & SQL Schema.
    *   **Task**: Translates requirements into a concrete technical design. It defines the Global Database Design System (naming conventions, data types), details the table structures, keys, and indexes, and prepares the `CREATE TABLE` statements.

3.  **SQL Writer Agent** (`agents/sql_writer`)
    *   **Role**: Database Developer
    *   **Input**: Database Design Specification.
    *   **Output**: A `.sqlite` database file.
    *   **Task**: Takes the design specification and executes the necessary SQL statements to generate the actual physical database file. It uses the `file_writer` tool to save the result.

### Architecture

```mermaid
graph TD
    User[User Input] -->|Natural Language| Root[Root DB Builder Agent]
    subgraph "Sequential Flow"
        Root --> ReqAgent[Requirements Writer Agent]
        ReqAgent -->|Requirements Doc| DesAgent[Designer Agent]
        DesAgent -->|Design Spec| SqlAgent[SQL Writer Agent]
    end
    SqlAgent -->|Creates| DB[(SQLite Database)]
    DB --> OutputFolder[./output/]
```

## Folder Structure

*   `agents/`: Contains the definitions for the four agents.
    *   `root_db_builder/`: The main orchestrator.
    *   `requirements_writer/`: Handles requirement gathering.
    *   `designer/`: Handles schema design.
    *   `sql_writer/`: Handles SQL generation and execution.
*   `tools/`: Helper tools used by the agents.
    *   `file_writer_tool.py`: Tools to write files and create SQLite databases.
*   `utils/`: Utility scripts (e.g., file loading).
*   `output/`: The generated artifacts (requirements, designs, and SQLite DBs) are saved here.

## Setup & Installation

### Prerequisites
*   Python 3.11 or higher
*   [uv](https://github.com/astral-sh/uv) (recommended for dependency management)

### Installation

1.  Clone the repository (if applicable) or navigate to the project directory.
2.  Install dependencies using `uv`:
    ```bash
    uv sync
    ```
    (Or `pip install -e .` if you prefer standard pip)

3.  **Environment Variables**:
    Create a `.env` file in the root directory and add your Google Gemini API key:
    ```env
    GOOGLE_API_KEY=your_api_key_here
    ```
    (This key is required for the GenAI models used by the agents).

## Usage

To run the database builder, you need to invoke the `root_agent` defined in `agents/root_db_builder/agent.py`.

Example run script (you can create a `run.py` file):

```python
from agents.root_db_builder.agent import root_agent

def main():
    user_query = input("Describe the database you want to build: ")
    print("Building database... this may take a moment.")
    
    # Run the agent
    result = root_agent.invoke(user_query)
    
    print("\nProcess Complete!")
    print("Check the 'output' directory for your generated files.")

if __name__ == "__main__":
    main()
```

The system will generate:
1.  A requirements text file.
2.  A design specification text file.
3.  A final `.sqlite` database file.

All outputs can be found in the `output/` directory with timestamped filenames.

## Examples

Looking for a starting point? The repository includes a complete example for a habit tracker app:

- `examples/habit_tracker/requirements.md`
- `examples/habit_tracker/design.md`
- `examples/habit_tracker/schema.sql`
