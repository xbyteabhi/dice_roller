# 📜 Dice Roller - History Page

## Overview

The History page stores and displays all previous dice rolls made by the user.

Its goal is to let users quickly review previous rolls, identify patterns, and provide a better overall user experience.

---

# Version

Current Version: v1.0

---

# Objectives

- Display all previous dice rolls.
- Show the rolled number.
- Display the corresponding dice image.
- Show the date and time of each roll.
- Handle an empty history gracefully.
- Allow users to clear the entire history.

---

# UI Layout

```
┌────────────────────────────────────┐
│ ← Roll History                     │
├────────────────────────────────────┤
│                                    │
│  ┌──────────────────────────────┐  │
│  │ 🎲 Dice Image         Roll 6 │  │
│  │ Today • 3:45 PM              │  │
│  └──────────────────────────────┘  │
│                                    │
│  ┌──────────────────────────────┐  │
│  │ 🎲 Dice Image         Roll 2 │  │
│  │ Today • 3:40 PM              │  │
│  └──────────────────────────────┘  │
│                                    │
│            Clear History           │
└────────────────────────────────────┘
```

---

# Empty State

When no rolls are available, display:

```
        🎲

    No Rolls Yet

Start rolling the dice.
Your history will appear here.

    [ Roll Dice ]
```
---

# Clear History

Instead of immediately deleting everything:
```
🗑 Clear History

Show a confirmation dialog.

Delete history?

This action cannot be undone.

Cancel      Delete
```
This teaches you dialogs.

---

# History Item Design

Each item could be a rounded card.
```
┌────────────────────────────┐
│ 🎲        Roll #18      6  │
│                            │
│ Today • 3:45 PM            │
└────────────────────────────┘
```
Or even
```
┌────────────────────────────┐
│ [Dice Image]               │
│                            │
│ Rolled a 6                 │
│ Today • 3:45 PM            │
└────────────────────────────┘
```
---
# Architecture

I'd organize it like this:
```
lib/

screens/
    home_screen.dart
    history_screen.dart
    about_screen.dart

models/
    roll_history.dart

widgets/
    history_card.dart
    empty_history.dart

services/
    history_service.dart

```

---

# History Item

Each history card contains:

- Dice image
- Rolled number
- Date
- Time

Example:

```
┌─────────────────────────────┐
│ 🎲        Rolled 5          │
│ Today • 3:45 PM            │
└─────────────────────────────┘
```

---

# Features

## v1.0

- AppBar
- Scrollable history list
- Dice image
- Roll value
- Date & time
- Empty state
- Clear History button

---

## Future Improvements

- Search history
- Filter by dice value
- Sort by newest/oldest
- Statistics
- Export history
- Share history
- Favorite rolls

---

# Data Model

Each history entry should contain:

```dart
class RollHistory {
  final int value;
  final DateTime rolledAt;

  RollHistory({
    required this.value,
    required this.rolledAt,
  });
}
```

---

# Storage

### Initial

Temporary in-memory List.

---

### Later

Persist locally using SharedPreferences (or another local storage solution if the data model grows).

---

# Navigation

Bottom Navigation

```
Roll  |  History  |  About
```

Selecting **History** opens this page.

---

# Delete History

Selecting **Clear History** should show a confirmation dialog.

```
Delete History?

This action cannot be undone.

[Cancel]      [Delete]
```

---

# Folder Structure

```
lib/

models/
    roll_history.dart

screens/
    history_screen.dart

widgets/
    history_card.dart
    empty_history.dart

services/
    history_service.dart
```

---

# Development Checklist

## UI

- [ ] Create History Screen
- [ ] Create History Card widget
- [ ] Create Empty History widget
- [ ] Create Clear History button

## Logic

- [ ] Create RollHistory model
- [ ] Store rolls in memory
- [ ] Display list
- [ ] Delete history
- [ ] Show confirmation dialog

## Future

- [ ] Save locally
- [ ] Statistics
- [ ] Search
- [ ] Filters