# App Store listing – copy and paste

Everything below goes into **App Store Connect → your app**. Character limits are Apple's.

## App Information
| Field | Value |
|---|---|
| Name (30) | `Workout Log` (fallback if taken: `Workout Log: Gym Tracker`) |
| Subtitle (30) | `Simple offline gym tracker` |
| Bundle ID | `com.yan7645.workoutlog` |
| SKU | `workoutlog1` |
| Primary category | Health & Fitness |
| Secondary category | (leave empty) |
| Content rights | "Does not contain, show, or access third-party content" |
| Age rating | Answer **None / No** to every question → **4+** |

## Pricing and Availability
- **Price:** USD 4.99 (one-time). Apple converts it for other countries automatically.
- **Availability:** all countries and regions.
- No in-app purchases, no subscription.

## App Privacy
- Privacy Policy URL: `https://yan7645.github.io/WorkoutLog/privacy.html`
- "Do you or your third-party partners collect data from this app?" → **No, we do not collect data from this app.**
- Result shown on the store: **Data Not Collected**.

## Version 1.0 page
**Promotional text (170):**
```
Log every set in seconds, see what you lifted last time, and know exactly when to add weight. One purchase, no subscription, no account. Your data stays on your iPhone.
```

**Description (4000):**
```
Workout Log is a fast, simple gym tracker for people who lift. Pay once, get everything. No subscription, no account, no ads.

KNOW WHAT TO LIFT TODAY
• Every set is prefilled with what you did last time
• "Last time: 60 kg × 10, 10, 9" right under each exercise
• Progressive overload made easy: hit the top of your rep range on every set and the app tells you to add 2.5 kg (or 5 lbs). One tap applies it.

LOG IN SECONDS
• Big number pad, − / + buttons that step by your chosen weight
• Tap the circle to finish a set — haptic tap and the rest timer starts
• Add or remove sets and exercises on the fly
• Never lose a workout: if the app is closed or your phone restarts, your workout comes right back

REST TIMER THAT JUST WORKS
• Starts automatically after each set, with the rest time you set per exercise
• −15 s / +15 s / Skip
• Alerts you with sound and vibration even when your phone is locked

YOUR ROUTINES, YOUR WAY
• Push / Pull / Legs starter routines included — edit or delete them
• Shared exercise library: one exercise in many routines keeps one history
• Add a photo and a note to each exercise ("seat height 4")
• Drag to reorder routines and exercises

SEE YOUR PROGRESS
• Full workout history, grouped by month, fully editable
• Personal records 🏆 and a progress chart for every exercise
• Total sets, volume and duration for each workout

PRIVATE BY DESIGN
• Works 100% offline
• Your data stays on your iPhone — we collect nothing
• Export a backup file any time, move to a new phone, or share routines with a friend
• kg or lbs, light and dark mode

Workout Log is a tracking tool, not medical advice. Talk to a doctor before starting a new exercise program.
```

**Keywords (100):**
```
gym,lifting,weightlifting,strength,overload,sets,reps,rest timer,routine,tracker,bodybuilding,PR
```

| Field | Value |
|---|---|
| Support URL | `https://yan7645.github.io/WorkoutLog/support.html` |
| Marketing URL | `https://yan7645.github.io/WorkoutLog/` |
| Version | `1.0` |
| Copyright | `2026 <your full name>` |

**Screenshots:** upload the PNGs from the Codemagic "3 · Test run + App Store screenshots" build into the **iPhone 6.9" Display** slot, in this order: `01-workout`, `02-routines`, `03-progress`, `04-history`, `05-routine`. (Skip `00-first-launch-health-notice.png`; it's only a check.)

## App Review Information
- Sign-in required: **No**
- Contact: your name, phone and email
- **Notes:**
```
Workout Log is a fully offline workout tracker. No account or sign-in is needed and the app makes no network requests.

How to try it:
1. On first launch, read the health notice and tap "I Understand".
2. Three sample routines (Push, Pull, Legs) are already there. Open "Push" and tap "Start Workout".
3. Enter a weight and reps, then tap the circle next to a set. The rest timer starts. Lock the phone to receive the "rest is over" notification.
4. Tap "Finish" to save the workout. It appears in the History tab.
5. Settings has kg/lbs, JSON backup export/import, and links to the privacy policy and support page.

The camera and photo library are only used when the user adds an optional photo to an exercise.
```
