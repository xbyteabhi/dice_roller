## Goal

Build a polished dice rolling app that feels satisfying to use rather than just showing a random number.

## v1.0 Features

* 🎲 Roll one die
* 🎲 Roll two dice
* 🎲 Smooth rolling animation
* 🔢 Random result generation
* 📊 Roll history
* 📈 Total rolls counter
* 🎨 Clean Material 3 UI
* 🌙 Light & Dark theme
* 📳 Haptic feedback (mobile)
* 🔊 Optional dice rolling sound

---

## UI Layout

```
┌────────────────────────┐
│      Dice Roller       │
├────────────────────────┤

      🎲     🎲
   (Animated Dice)

       Total: 8

──────────────────────────

 [ Roll Dice ]

──────────────────────────

History

8
4
11
2
7

```

---

## Skills You'll Practice

* Random number generation
* Stateful widgets
* Animations
* Custom painters (optional)
* Asset management
* Audio playback
* Haptic feedback
* Lists
* Responsive layouts

---

## Version Roadmap

### v1.0 — Basic Dice Roller

* Single & double dice
* Roll animation
* Roll history
* Reset button

---

### v1.1

* Shake phone to roll
* Dice rolling sound
* Vibration
* Better animations

---

### v1.2

* Choose number of dice (1–6)
* Different dice colors
* Themes
* Statistics

---

### v1.3

* D4
* D6
* D8
* D10
* D12
* D20
* D100

Perfect for tabletop games.

---

### v2.0

* Multiplayer mode
* Online room
* Share rolls
* Roll presets
* Probability calculator
* Achievement system

---

## Folder Structure

```
lib/
│
├── models/
│   └── dice.dart
│
├── services/
│   └── dice_service.dart
│
├── widgets/
│   ├── dice_widget.dart
│   ├── roll_button.dart
│   ├── history_list.dart
│   └── stats_card.dart
│
├── screens/
│   └── home_screen.dart
│
└── main.dart
```

## Bonus Ideas

If you want this project to stand out on GitHub, consider adding:

* 🎲 3D-looking dice with realistic shadows
* ✨ Particle/confetti effect on special rolls (like double sixes)
* 📱 Shake-to-roll using the accelerometer
* 📊 Roll distribution chart (how often each face appears)
* 🧪 Fairness test showing percentages over thousands of rolls
* 🌍 Localization support
* ♿ Accessibility support (screen readers, larger text)

This project is a nice bridge between beginner and intermediate Flutter development. Once it's finished, you'll have another polished app for your portfolio before moving on to more complex projects like Chronos or your future ReelNotes/SaveNest ideas.
