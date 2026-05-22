# Bubble

Real-time social discovery for **Kosovo** — create moments, not just browse places.

> What should I do, who can I go with, and how do I get there safely?

## MVP features (prototype)

- **Onboarding** — profile, age mode (18+ vs Student), mock verification (€3)
- **Home** — what's happening now, open Bubbles, moods, filters
- **Map** — places, distances, Google Maps directions
- **Create / join Bubbles** — open invites with safety levels & group chat
- **Smart assistant** — itineraries with cost, routes, safety notes
- **Tourist Mode** — curated routes & tips for Prishtina
- **Business profiles** — reservations (mock)
- **Safety center** — reports, public-place rules, community guidelines

All data is **mock** (Prishtina-focused). Ready to plug in APIs later.

## Run

```powershell
cd C:\Users\w11\Desktop\myapp
.\flutter\bin\flutter.bat pub get
.\flutter\bin\flutter.bat run -d windows
```

Or Chrome: `.\flutter\bin\flutter.bat run -d chrome`

## Project structure

```
lib/
  main.dart
  core/app_state.dart      # Global MVP state
  data/mock_data.dart      # Kosovo / Prishtina sample data
  models/                  # User, Bubble, Place, enums
  screens/                 # Onboarding, home, map, chat, etc.
  services/                # Distance, itinerary builder
  widgets/                 # Cards, badges, chips
```

## Core message

Bubble is **not a dating app** — it's for real-life plans in **public places**, with verification, reputation, and separate student/adult modes.
