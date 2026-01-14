import os
import sys
from dotenv import load_dotenv

# Load environment variables
load_dotenv()

# Add the project root to the python path
sys.path.append(os.path.dirname(os.path.abspath(__file__)))

from agents.root_db_builder.agent import root_agent

def main():
    print("Welcome to the AI Database Builder Workshop!")
    print("---------------------------------------------")
    
    if not os.getenv("GOOGLE_API_KEY"):
        print("Error: GOOGLE_API_KEY not found in environment variables.")
        print("Please create a .env file with your API key.")
        return

    user_query = input("\nDescribe the database you want to build (e.g., 'A simple todo list app with users and tasks'): ")
    
    if not user_query.strip():
        print("Empty query. Exiting.")
        return

    print("\nStarting the agent workflow...")
    print("1. Requirements Writer is analyzing your request...")
    print("2. Designer Agent is creating the schema...")
    print("3. SQL Writer is building the database...")
    print("(This process may take a minute)\n")
    
    try:
        # Invoke the root agent
        result = root_agent.invoke(user_query)
        
        print("\n---------------------------------------------")
        print("Workfow Completed Successfully!")
        print(f"Result: {result}")
        print("Check the 'output/' directory for your artifacts.")
        
    except Exception as e:
        print(f"\nAn error occurred: {e}")

if __name__ == "__main__":
    main()
