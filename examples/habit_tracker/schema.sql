PRAGMA foreign_keys = ON;

CREATE TABLE users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    timezone TEXT NOT NULL DEFAULT 'UTC',
    created_at TEXT NOT NULL
);

CREATE TABLE habits (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    name TEXT NOT NULL,
    description TEXT,
    goal_unit TEXT,
    target_value INTEGER,
    status TEXT NOT NULL DEFAULT 'active',
    start_date TEXT NOT NULL,
    archived_at TEXT,
    created_at TEXT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE habit_schedules (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    habit_id INTEGER NOT NULL,
    schedule_type TEXT NOT NULL,
    interval_count INTEGER NOT NULL DEFAULT 1,
    weekdays TEXT,
    month_days TEXT,
    created_at TEXT NOT NULL,
    FOREIGN KEY (habit_id) REFERENCES habits(id)
);

CREATE TABLE habit_checkins (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    habit_id INTEGER NOT NULL,
    checkin_date TEXT NOT NULL,
    value INTEGER,
    notes TEXT,
    mood TEXT,
    created_at TEXT NOT NULL,
    FOREIGN KEY (habit_id) REFERENCES habits(id)
);

CREATE TABLE tags (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    name TEXT NOT NULL,
    color TEXT,
    created_at TEXT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE habit_tags (
    habit_id INTEGER NOT NULL,
    tag_id INTEGER NOT NULL,
    PRIMARY KEY (habit_id, tag_id),
    FOREIGN KEY (habit_id) REFERENCES habits(id),
    FOREIGN KEY (tag_id) REFERENCES tags(id)
);

CREATE TABLE reminders (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    habit_id INTEGER NOT NULL,
    reminder_time TEXT NOT NULL,
    days_of_week TEXT,
    message TEXT,
    enabled INTEGER NOT NULL DEFAULT 1,
    created_at TEXT NOT NULL,
    FOREIGN KEY (habit_id) REFERENCES habits(id)
);

CREATE INDEX idx_habits_user_id ON habits(user_id);
CREATE INDEX idx_habit_schedules_habit_id ON habit_schedules(habit_id);
CREATE INDEX idx_habit_checkins_habit_id ON habit_checkins(habit_id);
CREATE INDEX idx_habit_checkins_date ON habit_checkins(checkin_date);
CREATE INDEX idx_tags_user_id ON tags(user_id);
CREATE INDEX idx_habit_tags_habit_id ON habit_tags(habit_id);
CREATE INDEX idx_habit_tags_tag_id ON habit_tags(tag_id);
CREATE INDEX idx_reminders_habit_id ON reminders(habit_id);
