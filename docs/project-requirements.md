# FocusynTime - Features Document

> **Tagline:** "I quits me fiddl'n when I use FocusynTime and projects get done on time."

## Overview

FocusynTime is a multi-user time management application designed for full stack web developers to track daily tasks, manage project work, and improve time estimation accuracy. Built with Next.js and TailwindCSS.

## Tech Stack

- **Framework:** SvelteKit @latest version 2.50.1
- **Styling:** TailwindCSS v4
- **Component Library:** Shadcn Svelte
- **Database:** Cloud Firestore (Firebase)
- **RealTime:** RealTime Database
- **Authentication:** Firebase Auth (Email/Password, OAuth)

### Route Structure

- `/` → Auth page
- `/dashboard` → Daily Planning
- `/dashboard/projects` → Project list
- `/dashboard/project/tasks` → Project task management
- `/dashboard/focus` → Focus mode / Pomodoro
- `/dashboard/review` → End-of-day review

## Core Features (MVP)

1. **Authentication:** Secure session handling via Firebase.
2. **Project Management:** Full CRUD operations for personal projects.
3. **Task Management:** Parent/subtask hierarchy with priority and status.
4. **Time Tracking:** Active timer (start/stop) with buffer warnings.
5. **Daily Planning:** Hourly calendar view with drag-and-drop.
6. **Projects Calander:** Projects Calendar with project most important tasks by date.
7. **Project Calander:** Project Calendar with all task by date.
8. **Focus Mode:** Distraction-free interface with Pomodoro timer.
9. **End-of-Day Review:** Summary of completion and task rollover.

## Data Models

- **User:** Profile and preferences.
- **Project:** Metadata and relational links to tasks.
- **Task:** Duration, status, priority, and parent/child relationships.
- **Time Entry:** Specific logs for active work sessions.
