# Publishing Workout Log on the App Store – your steps

Everything happens in a web browser on Windows. You never need a Mac or an iPhone.
Rough cost: **$99/year** Apple Developer Program. Codemagic's free monthly build minutes are enough.
Rough time: 1 evening of clicking + waiting for Apple (enrollment 1–2 days, review usually 1–2 days).

Where the app's texts live: [`AppStore/listing.md`](listing.md) (copy and paste from there).

---

## Part A – Free, do this first (no Apple account needed)

### A1. Connect Codemagic
1. Go to **codemagic.io** → *Sign up* → **Continue with GitHub**.
2. *Add application* → GitHub → pick **yan7645/WorkoutLog** → project type **iOS App (codemagic.yaml)** → Finish.

### A2. Check the app compiles
1. In Codemagic open WorkoutLog → **Start new build** → branch **main** → workflow **"1 · Check it compiles (free)"** → Start.
2. Green = good. Red = copy the red error lines into the project chat and I'll fix them.

### A3. Test run + screenshots
1. **Start new build** → workflow **"3 · Test run + App Store screenshots (free)"**.
2. Green means the app opened on a virtual iPhone 16/17 Pro Max without crashing, on 6 different screens.
3. Open the build → **Artifacts** → download the `.png` files. These are your App Store screenshots.
   Send me a message if you want anything on them changed.

### A4. Turn on the website (privacy policy + support page)
1. On GitHub open **yan7645/WorkoutLog → Settings → Pages**.
2. *Source*: **Deploy from a branch** → Branch **main**, folder **/docs** → Save.
3. After a minute these pages work:
   - https://yan7645.github.io/WorkoutLog/privacy.html
   - https://yan7645.github.io/WorkoutLog/support.html

---

## Part B – Apple account (paid)

### B1. Apple Account with two-factor authentication
Apple requires two-factor authentication. Without an iPhone you can use your **phone number (SMS)**:
go to **account.apple.com**, sign in or create an account, and turn on two-factor with your phone number.

### B2. Join the Apple Developer Program
1. Go to **developer.apple.com/programs/enroll** → *Start your enrollment*.
2. Choose **Individual / Sole Proprietor**. Use your **real legal name** (it is shown as the seller on the App Store) and a credit card in your own name.
3. Pay $99. Approval usually takes 1–2 days; you'll get an email.

### B3. Paid apps agreement, tax and bank (required to sell)
1. Go to **appstoreconnect.apple.com → Business** (or *Agreements, Tax, and Banking*).
2. Accept the **Paid Apps** agreement.
3. **Bank account:** add the account where Apple should pay you.
4. **Tax forms:** fill the **U.S. tax form (W-8BEN)** – as a non-US individual you claim your country's tax treaty if it has one. Add any local tax info it asks for.
5. Status must say **Active** before the app can be sold. (This can take a day or two.)

### B4. Create the app record
1. App Store Connect → **Apps → + → New App**.
2. Platform **iOS**, Name **Workout Log**, language English, **Bundle ID**: if `com.yan7645.workoutlog` is not in the list, first register it at
   **developer.apple.com → Certificates, IDs & Profiles → Identifiers → +** → App IDs → App → Description `Workout Log`, Explicit bundle ID `com.yan7645.workoutlog` → Register. Then come back.
3. SKU `workoutlog1`, User Access *Full Access* → Create.
4. If the name is taken, use `Workout Log: Gym Tracker` (and tell me, I'll update the name inside the app).

### B5. Let Codemagic upload for you
1. App Store Connect → **Users and Access → Integrations → App Store Connect API** → *Request access* if asked → **+** → name `Codemagic`, access **App Manager** → Generate.
2. **Download** the `.p8` file (only possible once – keep it safe). Note the **Issuer ID** and **Key ID**.
3. Codemagic → **Team settings → Team integrations → Developer Portal → Manage keys → Add key** → name it exactly **`Codemagic API key`**, paste Issuer ID and Key ID, upload the `.p8` → Save.
4. Codemagic → **Team settings → codemagic.yaml settings → Code signing identities**:
   - *iOS certificates* → **Generate certificate** → type **Apple Distribution** → save (download the backup it offers).
   - *iOS provisioning profiles* → **Fetch profiles** → if none appears, create one at developer.apple.com → *Profiles → +* → **App Store Connect** → your app ID → the certificate Codemagic just made → name `Workout Log App Store` → Generate, then Fetch again → select it → save.

### B6. Build and upload
1. Codemagic → **Start new build** → workflow **"2 · TestFlight release"**.
2. When it's green, the build appears in App Store Connect → your app → **TestFlight** after 5–30 minutes of Apple processing.
3. Optional but recommended: TestFlight → *Internal Testing* → add a friend with an iPhone (they need to be added as a user in your team) or *External Testing* with a public link, and ask them to try it for a day.

---

## Part C – Fill the listing and submit

1. App Store Connect → your app → **App Information**, **Pricing and Availability**, **App Privacy**: fill in from [`listing.md`](listing.md). Price: **USD 4.99**.
2. **iOS App 1.0** page: promotional text, description, keywords, support URL, marketing URL, copyright → from `listing.md`.
3. **Screenshots**: drag the 5 PNGs from step A3 into the **6.9" Display** slot.
4. **Build**: click **+** and choose the build from B6.
5. **App Review Information**: sign-in not required; paste the review notes from `listing.md`; add your contact details.
6. **Last check before you press Submit** (common rejection reasons, checked against Apple's App Review Guidelines):
   - Open https://yan7645.github.io/WorkoutLog/privacy.html and https://yan7645.github.io/WorkoutLog/support.html in a browser. Both must open (not "404"), and the support page must show a real email, not `SUPPORT_EMAIL`. Guideline 2.1 rejects broken links and placeholder text; 5.1.1(i) requires a working privacy policy link both in the app (Settings) and in App Store Connect.
   - Sign-in required: **No**. The app has no accounts, so no demo account (2.1) and no account deletion (5.1.1(v)) are needed.
   - Nothing else to do for 4.2 (the app is fully native, not a website) or 1.6 (no server, no database online, no keys in the code).
7. **Add for Review → Submit**. Usually reviewed within 1–2 days. You'll get an email.
8. If Apple rejects it, paste their full message into the project chat and I'll fix it.

---

## Before you submit – one thing I still need from you
The support page shows `SUPPORT_EMAIL` as a placeholder. Tell me the email you want customers to write to (a new free Gmail like `workoutlog.help@gmail.com` is fine) and I'll fill it in.
