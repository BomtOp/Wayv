# Wayv demo runbook

The on-stage procedure, step by step: who holds what, what to tap and say,
and what everyone should see. The whole demo takes about 4 minutes.

## Who holds what

| Device | Who | Signed in as | Shows |
| --- | --- | --- | --- |
| Phone A (main, on the projector) | Rohit | **Rohit Naidu** (rider) | Matching, ride, voice, backup |
| Phone B (optional) | Teammate | **Asha Menon** (driver) | The driver's view of the same car |
| Judges' phones and laptops | Judges | No sign-in | The judge view, from the QR code |

Priya Raman is a seeded co-rider. She rides in the same car, so no phone is
needed for her. Kabir Shah is the backup driver who takes over.

## 15 minutes before

1. Connect Phone A to the venue Wi-Fi **and** keep a phone hotspot ready.
2. Open https://wayvitis.serverpod.space on any device. It should load the
   app. If it shows an error, switch to the hotspot and try again.
3. Reset the demo so it starts with no rides (see [Reset](#reset-before-the-pitch)).
4. Keep the phone's volume up, and close other apps that use the microphone.
5. Do one practice run of steps 1–4 below, then reset again.

## On stage

| # | Do this | Say (example) | Everyone should see |
| --- | --- | --- | --- |
| 1 | Phone A: on sign-in, keep **Rohit Naidu** selected → **Send code** → type the code shown on screen (482100) → **Verify** → **Verify** (campus email) → **Continue** | "Rohit is a student at Northfield. He verifies with his college email, so he only rides with verified people." | "Welcome to Northfield" |
| 2 | Commute screen → **Find my ride** | "He sets his commute once. Wayv scans every driver on his route." | "Match found in N ms", Asha 94% |
| 3 | **See all matches** → tap **Asha Menon** (the top card) | "Every match explains itself: route overlap, detour, time fit, walking." | "Why this match" with the score breakdown |
| 4 | **Confirm ride** | "One tap, and the fare is split fairly to the rupee." | Ride screen, stage "Confirmed" |
| 5 | Scroll to **Demo controls** → **Show judges QR**. Hold it up. | "Scan this. You're now watching the same ride live." | Judges: the ride with Asha, Rohit and Priya, and a red **Driver cancels** button |
| 6 | Phone A: **Talk to Wayv** → hold the mic → say *"मुझे 10 मिनट देर हो जाएगी"* (or *"I'm running late by 10 minutes"*) → let go | "He can just talk to it, in Hindi, Telugu or English. Gnani transcribes it on our server." | "Heard in Hindi", then "Told everyone in the car you are about 10 min late" |
| 7 | Ask **one** judge to press **Driver cancels** | "Now the worst case: the driver cancels at the last minute." | Phone A jumps to **Saved!**, "Asha Menon cancelled", a **Live** pill, and Kabir as the new driver. The judge view switches to Kabir's car with Rohit and Priya. |
| 8 | Close on the simulation table in the README | "Across 1,000 simulated mornings, Wayv re-homed 57–83% of riders hit by a cancel, depending on how many drivers are around." | — |

### Rules that keep the demo clean

- **Always pick Asha (the top match).** The list also shows Ananya and Diya.
  They exist only on the phone, not on the server, so picking them gives a
  ride that the judges' QR code can't show.
- **Show the QR only after you have confirmed the ride.** The QR points to
  the ride you are in.
- **One judge presses Driver cancels.** If several press it at once, it is
  still safe: everyone gets the same single backup. Pressing it again does
  nothing new.
- **Don't press "Simulate Asha cancels" on the phone as well as the judge
  button.** Either one works, and the second press is ignored, but using
  both makes the story confusing.
- **Ask judges to scan a minute early.** The judge page loads the whole web
  app the first time, which took about 16 seconds on a normal connection.

## Fallbacks

| Problem | What to do |
| --- | --- |
| Venue Wi-Fi is down or slow | Switch Phone A to the hotspot. Judges can open the judge link on mobile data. |
| No internet at all | Matching, the ride and "Simulate Asha cancels" still run on the phone's own engine. The backup screen shows a **Simulated** pill instead of **Live**. Skip the QR step and say the live version is at wayvitis.serverpod.space. |
| Gnani is slow, or the room is noisy | Tap **Noisy here? Type instead** and type the same phrase, or tap an example chip. It runs the same command. |
| The voice clip is too short | Hold the mic a little longer. Under half a second it asks you to try again; it stops by itself after 8 seconds. |
| The judge view shows an old ride | Rohit opens **Profile → Show judges** again; the QR always points to his current ride. |
| Something got into a strange state | Reset (below), then start again from step 1. |

## Reset before the pitch

The reset clears every ride, its chat, its payments and its reliability
events, so the demo starts with no rides. Profiles, offers and communities
stay as they are.

- **Local server:** `curl -X POST localhost:8080/judge/resetDemo -H 'content-type: application/json' -d '{"code":""}'`
- **Live server:** the reset is switched off until a reset code is stored
  on Serverpod Cloud (`scloud password set demoResetCode`) and this version
  of the server is deployed. After that:
  `curl -X POST https://wayvitis.api.serverpod.space/judge/resetDemo -H 'content-type: application/json' -d '{"code":"<your reset code>"}'`

## Pre-pitch checklist

- [ ] Phone A charged, on Wi-Fi, hotspot ready
- [ ] https://wayvitis.serverpod.space loads
- [ ] Demo reset done after the practice run
- [ ] Microphone allowed for the browser or app on Phone A
- [ ] README open on a laptop at the simulation table
- [ ] One judge briefed to press **Driver cancels** when asked
