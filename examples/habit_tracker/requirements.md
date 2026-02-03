# Habit Tracker Database Requirements

## Overview
The habit tracker helps users define habits, schedule when they should perform them, and log progress through daily check-ins. The database must support multiple users and provide flexible scheduling, reminders, and reporting data for streaks and completion rates.

## Goals
- Store user profiles and preferences.
- Allow users to create habits with goals and status (active, paused, archived).
- Support schedules like daily, weekly, monthly, or custom intervals.
- Capture habit check-ins with optional notes and mood.
- Tag habits for organization.
- Store reminders to prompt users.

## Users
- Users can create and manage multiple habits.
- Users can update time zones and notification preferences.

## Habits
- Each habit belongs to one user.
- Habits have a name, optional description, goal unit (times, minutes, pages, etc.), and target value.
- Habits can be paused or archived without deleting their history.

## Scheduling
- Each habit can have one schedule.
- Schedules support:
  - Daily with a repeating interval (e.g., every 1 day).
  - Weekly with selected weekdays.
  - Monthly with selected month days.
  - Custom interval in days.

## Check-ins
- Users log check-ins for each habit with a date, value, and optional notes.
- A habit can have multiple check-ins per day if needed.
- Check-ins drive progress metrics and streaks.

## Tags
- Users can define tags with optional colors.
- Habits can have multiple tags.

## Reminders
- Habits can have zero or more reminders.
- Reminders store a time, optional message, and enabled flag.

## Reporting Needs
- Retrieve habit completion history by date.
- Calculate streaks based on consecutive check-ins.
- Summarize completion counts per week/month.
