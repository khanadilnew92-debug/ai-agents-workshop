# Habit Tracker Database Design

## Naming conventions
- Tables: snake_case plural nouns.
- Primary keys: `id` (INTEGER, primary key, autoincrement).
- Foreign keys: `{table}_id`.
- Timestamps: `created_at`, `updated_at` where needed.

## Tables

### users
Stores user profile and preference data.

| Column | Type | Notes |
| --- | --- | --- |
| id | INTEGER | PK |
| name | TEXT | required |
| email | TEXT | unique, required |
| timezone | TEXT | default `UTC` |
| created_at | TEXT | ISO-8601 |

### habits
Stores habit definitions and goals.

| Column | Type | Notes |
| --- | --- | --- |
| id | INTEGER | PK |
| user_id | INTEGER | FK users.id |
| name | TEXT | required |
| description | TEXT | optional |
| goal_unit | TEXT | e.g., times, minutes |
| target_value | INTEGER | optional |
| status | TEXT | active/paused/archived |
| start_date | TEXT | ISO-8601 date |
| archived_at | TEXT | nullable |
| created_at | TEXT | ISO-8601 |

### habit_schedules
Defines how often a habit should occur.

| Column | Type | Notes |
| --- | --- | --- |
| id | INTEGER | PK |
| habit_id | INTEGER | FK habits.id |
| schedule_type | TEXT | daily/weekly/monthly/custom |
| interval_count | INTEGER | defaults to 1 |
| weekdays | TEXT | comma list for weekly |
| month_days | TEXT | comma list for monthly |
| created_at | TEXT | ISO-8601 |

### habit_checkins
Tracks habit completion events.

| Column | Type | Notes |
| --- | --- | --- |
| id | INTEGER | PK |
| habit_id | INTEGER | FK habits.id |
| checkin_date | TEXT | ISO-8601 date |
| value | INTEGER | numeric progress value |
| notes | TEXT | optional |
| mood | TEXT | optional |
| created_at | TEXT | ISO-8601 |

### tags
User-defined habit tags.

| Column | Type | Notes |
| --- | --- | --- |
| id | INTEGER | PK |
| user_id | INTEGER | FK users.id |
| name | TEXT | required |
| color | TEXT | optional |
| created_at | TEXT | ISO-8601 |

### habit_tags
Join table between habits and tags.

| Column | Type | Notes |
| --- | --- | --- |
| habit_id | INTEGER | FK habits.id |
| tag_id | INTEGER | FK tags.id |

### reminders
Scheduled notifications for habits.

| Column | Type | Notes |
| --- | --- | --- |
| id | INTEGER | PK |
| habit_id | INTEGER | FK habits.id |
| reminder_time | TEXT | HH:MM |
| days_of_week | TEXT | comma list |
| message | TEXT | optional |
| enabled | INTEGER | 0/1 |
| created_at | TEXT | ISO-8601 |

## Indexes
- habits.user_id
- habit_schedules.habit_id
- habit_checkins.habit_id, habit_checkins.checkin_date
- tags.user_id
- habit_tags.habit_id, habit_tags.tag_id
- reminders.habit_id
