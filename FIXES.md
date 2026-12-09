# Clinica — usability fixes

Fixes for the findings from the five synthetic usability runs: F = run 1, R = run 2, T = run 3, V = run 4 (with axe A1–A6), W = run 5. There is no V15 or V20. Each change cites its finding IDs in a code comment. A finding reported in more than one run has one row, listing every ID. Line numbers are for the current tree.

Status key: **Fixed**, **Partial** (what's missing is named), **Deferred** (with the reason), **Not a code defect** (with the reason).

## Master table

| Finding IDs | File:line | What changed | Status |
|---|---|---|---|
| F01 · R01 | src/desk.jsx:155, src/doctor.jsx:39, :493 | `k-rep` sets `S.drRep` as well as `S.kRep`. `d-choice` no longer copies text into the comment: the suggestion is computed at render time from the report on screen (`drSuggest`), so another patient's comment can't land in it, on phone or desktop. | Fixed |
| F23 · W06 · T10 | src/doctor.jsx:28, :37, :42, :114, :194, :492, src/desk.jsx:155 | A report opens undecided with an empty comment, and Release stays disabled until a decision is picked. The suggested text is only a "Suggested: …" placeholder ("Leave it blank to send the suggested text"). A visit note starts empty, with the prepared note as a placeholder. Each lab value shows its reference range ("Range 12.0–15.5 g/dL"), and the Normal/High/Low flag is worked out from the value. The ranges are fictional but plausible. | Fixed |
| T15 | src/doctor.jsx:364, :495, :500 | Changing the decision after writing your own comment opens "Keep your comment?" with "Keep my comment" and "Use the suggested text". | Fixed |
| W05 | src/doctor.jsx:355, :398, src/desk.jsx:198 | Both release sheets name the patient and ID and quote the exact comment she'll see. The follow-up sheet says she'll be asked to book a follow-up. "Will be told to expect a call" is gone. | Fixed |
| T03 | src/booking.jsx:197, src/health.jsx:524 | Home's "Lab report ready" sets `S.report` to the newest released report (HbA1c) before opening Health, as the notification already did. | Fixed |
| F04 · R02 · T01 · V01 | src/doctor.jsx:99, :194, :439, :468 | A visit starts with no medicines, and nothing is pre-filled from the booking reason. Each medicine card has Edit (the same form, filled in) and Remove. Phone and desktop share these pieces. | Fixed |
| R24 | src/doctor.jsx:178, :202, :449 | Add medicine has a required "Dose each time" field, so a card reads "1 tablet, twice a day", and the quantity travels with it. "In 2 weeks" shows its date while you choose ("In 2 weeks · Fri, Sep 11"). | Fixed |
| F03 · R03 · T02 · V02 | src/doctor.jsx:206, :469, src/desk.jsx:148 | The draft lives in `drKept` from `d-start`, so every way out of the phone visit keeps it. A restored draft shows "Draft kept — your note, medicines and follow-up are as you left them." | Fixed |
| T21 | src/staff.jsx:502, :798 | Coming back to a half-filled walk-in form shows the same "Draft kept" cue. | Fixed |
| F05 · R08 · T12 · V17 | src/doctor.jsx:367, :478, src/desk.jsx:154, :199 | Complete visit opens a review sheet built on the release-sheet pattern. It shows the note, each medicine with dose, duration and quantity, the follow-up as a real date, and a "Same medicine twice" warning. "Back to editing" loses nothing. Same on desktop. | Fixed |
| F24 · R20 · T11 · W07 · V09 | src/core.jsx:96, src/app.jsx:742, src/doctor.jsx:53, :211, :402, :507, src/desk.jsx:77 | One shared `toast()` live region. Release shows "CBC blood test released to Anisha Sharma." with Undo for 5 s, and Undo fully reverts it. Reports (phone and desktop) lists "Released today" with who released it and when. | Fixed |
| T25 | src/doctor.jsx:147, :150, :155, :161, :285, :451, src/desk.jsx:56, :79 | "View Anisha's history" is on the report. The tag reads "Seen by you". Every entry opens. History also lists "Lab results" (CBC Aug 28, HbA1c Aug 24, Thyroid Jul 3; Kabita's lipid panel). A result waiting on the doctor opens for review; any other opens read-only with its values (when the lab sent them), who reviewed it and what the patient was told, on phone and desktop. No test repeats in the data, so there is no trend line (marked `ponytail:` at :155). | Fixed |
| R30 | src/doctor.jsx:86, src/desk.jsx:22 | The Reports nav item shows the pending count (and " waiting" for screen readers), on phone and desktop. | Fixed |
| V21 | src/doctor.jsx:237, :476 | "You're with … now." is a link that opens that visit, with its kept draft. | Fixed |
| F02 · R04 · T04 · V03 | src/ask.jsx:42, src/care.jsx:144, :145 | `visitCard` shows the booked doctor's initials and name. Care groups visits by their real date, so only a visit today sits under "Today". | Fixed |
| F09 · R13 · T05 · V06 · W01 · W02 | src/booking.jsx:68, :77, :248, :342, :481, src/care.jsx:116, :161, :232, :233, :254, :307, :387, src/more.jsx:217 | The fee says "to pay with Khalti" until the wallet confirms, and "You have not been charged" on any failure. A booking carries `pay`, and the visit shows Paid · receipt ref, Not paid · Pay now, or Pay at reception (Confirmed, Home, appointment detail). A cancelled hand-off can be retried. Profile › Payments lists receipts. The doctor page no longer says "paid at reception". Reschedule is offered (see R23 · T14). R13: today's visit has Cancel visit until check-in, with the follow-up's confirm sheet; a wallet-paid fee "goes back to your eSewa wallet" (mocked), then a toast, and she leaves the doctor's queue. | Fixed |
| W14 | src/booking.jsx:116, :341, :473 | A retry that finds the booking says "You're booked once — Trying again didn't make a second booking." The reason box says "Saved" only when it has text, and the reason survives the failure. | Fixed |
| R10 | src/booking.jsx:306, :466, src/core.jsx:76 | Nothing is preselected: Confirm reads "Choose how to pay" and stays disabled until a choice is made. A line above it lifts it off the spot where Book was. Confirm ignores taps for 400 ms after a screen change. | Fixed |
| F25 · R26 | src/health.jsx:83, :432 | Digits tapped during the PIN screen change are buffered and replayed. A hidden live line says "n of 4 digits entered". | Fixed |
| V14 | src/booking.jsx:472, src/care.jsx:232, src/core.jsx:35 | The appointment detail has "Your booking": the reason given ("None given" if empty) and the payment card. | Fixed |
| R23 · T14 | src/care.jsx:228 | Today's appointment offers Reschedule beside Get directions. | Fixed |
| W11 | src/health.jsx:310, :525, src/booking.jsx:88, :300 | Book follow-up pre-fills the reason from the report, tags the booking as a follow-up, and warns when a visit with the same doctor is already booked. | Fixed |
| W10 | src/care.jsx:20, src/doctor.jsx:399 | In-app lab notifications name the test and the reviewing doctor, and the two are no longer identical. | Fixed |
| F22 · R22 · T22 | src/app.jsx:20, :515, src/care.jsx:308, :318, :366, :447, src/more.jsx:25, src/booking.jsx:136, src/health.jsx:46, :352, :399 | The demo family belongs to 9841234412 only. Any other number goes from the SMS code straight to Create profile. Switch person and "Who is this visit for?" list only that number's people. T22: on a shared number, a person with a Health PIN has Home's appointments and medicines locked too ("Locked on this shared phone"), opened by the same PIN screen. Each person can turn it off in Health lock ("Also lock appointments and medicines"). Switching person with their PIN opens their Home unlocked. | Fixed |
| W16 | src/health.jsx:399, :409 | Unlocking after leaving the app returns to the screen that was open, with its back stack. | Fixed |
| W15 | src/care.jsx:256, :290 | Profile's Notifications row reflects the user's choice ("Off. You chose Not now"). | Fixed |
| R25 · V16 | src/app.jsx:235, :241, :395, src/styles.css:275 | The date wheels run Year · Month · Day, and the year has focus when the picker opens. Sex options are one per row, 48 px tall. There's an optional Pronouns group with "Prefer not to say". The typed field stays DD / MM / YYYY, Nepal's convention (decision, Phase 6). | Fixed (decision) |
| V18 | src/booking.jsx:238 | The doctor page's dead "more" icon is removed. | Fixed |
| F15 · R12 | src/core.jsx:104, src/app.jsx:68, :218, src/booking.jsx:12, :47, src/health.jsx:61, src/care.jsx:44, src/meds.jsx:98 | `tr()` and its Nepali strings moved to core.jsx. The shared helpers (heading, btn, support, listItem, empty, bar, label, tag, row, tab bar, lbl, notice, setting, sheets, form labels) pass text through it, so Home, the tab bar, Care, Health, Medicines, Profile, sign-in, Create profile and the Health lock follow the language, as well as booking. Only the patient app translates. Names, dates, times, amounts, long clinical text (notes, report wording) and the legal pages stay English. | Fixed |
| F14 · R11 | src/app.jsx:19, src/health.jsx:382, :466, :473 | Caregiver path: Ramesh's profile is "Managed by Anisha Sharma", and Anisha's own Clinica PIN switches to him and unlocks his Health. The lock screen already says what's behind it ("your visits and prescriptions"). | Fixed (decision) |
| F20 | src/data.js:6, src/booking.jsx:25, src/ask.jsx:25, :329, :357, src/care.jsx:29, :37, :404, src/more.jsx:111, src/meds.jsx:121, src/desk.jsx:9 | Weekday labels are generated from real dates around the demo day, Fri Aug 28, 2026. | Fixed |
| T28 | src/staff.jsx:47, src/health.jsx:25 | Prasant's request is dated Aug 27, and the HbA1c report is dated Aug 24, both before the demo day. Full doctor names replace "Dr. Shrestha" (see R29). | Fixed |
| F07 · R05 · T06 · V07 | src/data.js:52, :73, src/staff.jsx:94, :307, src/doctor.jsx:16 | Every count comes from one arrivals list that covers all five departments. The dashboard, Departments and Reception agree. V07's per-department waiting is in the F13 row. | Fixed |
| R07 · T08 | src/data.js:42, src/staff.jsx:130, :155 | A department's doctors are whoever on the roster has that specialty, so a doctor added in admin joins her department at once. A doctor not in today reads "Not in today · works Sun–Thu · next in Sun, Aug 30", worked out from her working days and TODAY (doctor page and department page). | Fixed |
| W20 | src/data.js:22, :34, src/booking.jsx:27, src/staff.jsx:26, src/health.jsx:35 | One `DOCTORS` record per doctor. Dr. Sunita Rai is Paediatrics everywhere. | Fixed |
| R29 | src/staff.jsx:351, :353 | The header reads "5 departments · 7 OPDs", counted from the data. The cards use full names ("Dr. Maya Shrestha on leave"). | Fixed |
| F10 · R09 · T19 · V08 | src/data.js:82, src/staff.jsx:469 | Every booking for today is in arrivals from the start. Search matches name, phone digits, CH- ID, doctor and department. | Fixed (decision: reverses Figma R06/R07) |
| F11 | src/data.js:87, src/staff.jsx:281, :735, :861 | Rows show age and "phone ending 8821". Check in opens a confirm sheet naming the patient, age, sex, ID, last 4 digits and doctor. | Fixed |
| F21 | src/staff.jsx:281 | Each arrival row gives doctor · department · OPD. It's a list, so the department is a field, not a column. | Fixed |
| W12 · R15 | src/data.js:44, src/staff.jsx:495, :712, :873 | A typed department or symptom lists that department's doctors on duty to choose from. Nothing is picked silently, and unknown text isn't accepted ("Choose one of the … doctors below"). | Fixed |
| T09 · V10 | src/staff.jsx:483, :710, :890 | A matched walk-in says "Matched to CH-1187". The booking's reason, "Told the desk today" and a "Note for doctor" are all kept. | Fixed |
| F12 · R14 · T20 | src/staff.jsx:504, :768, :773 | Age and Sex are required, a new walk-in gets a CH- number, and saving shows a toast and highlights the new row. | Fixed |
| F26 | src/staff.jsx:522, :351, :287, :796, :963, src/styles.css:915, src/app.jsx:228, src/doctor.jsx:251 | Polish batch: Enter submits the walk-in form; "7 OPDs" is explained ("5 departments · 7 OPDs"); the "You're with…" banner opens the visit. Tapping the empty date-of-birth field opens the picker (a typed date stays editable). A new staff member is highlighted in the directory (`--surface-info`, as a new walk-in) and scrolled into view. | Fixed |
| F18 · R19 · T13 | src/staff.jsx:101, :557, :571, :581, :926, :941 | Add staff has a start date (required), grade and council number. Required and optional fields are marked. The hire shows Pending until the start date, and every record has Edit. New staff join Attendance from their start date. T13: "Export for payroll" on Staff downloads a CSV (name, employee ID, job title, department, start date, grade, and August's working, present, leave and absent days). | Fixed |
| F16 · R18 · T16 · V11 · W08 | src/staff.jsx:644, :655, :763, :922, :933, :423 | The request shows the reason. A prominent, accurate coverage warning is worked out from the staff list. Approve and Deny each confirm, Deny takes an optional reason that is sent to the employee, and a toast offers Undo for 5 s. The approver and time are recorded. The page says who can decide. W08: after the Undo window a decided request has Reopen, which returns it to Pending and writes to the audit log (Settings › Role and leave changes). | Fixed |
| W19 | src/staff.jsx:612 | Leave rows read "Nurse · Cardiology · Annual leave". | Fixed |
| F17 · R17 · T17 · V12 | src/staff.jsx:55, :114, :666, :685 | Attendance is worked out day by day from the requests. There's one "Absent" label, every leave day links to its request, and requests say "8 calendar days · 7 working days". Attendance counts working days in the month shown only, and Recent days stops at the demo day. Phase 6: the working week is Sun–Fri, like the OPDs (August 2026 has 24 working days so far; Prasant's Sat–Mon is "3 calendar days · 2 working days"). | Fixed |
| V13 | src/staff.jsx:603, :635 | The dashboard's leave rows have status chips. There's one Sort control, and the period stays visible while searching. | Fixed |
| F06 · R06 · T24 | src/staff.jsx:106, :344, :754, :844 | Fallbacks are gone: a blank field shows "Not set · Add". Specialty and OPD are pick-lists. Saving without an OPD or working days asks first. | Fixed |
| W09 | src/staff.jsx:401, :540, :549 | The Staff column is "Job title", and the record shows "Access: …" with a Change link. Role changes are logged. | Fixed |
| F08 · F19 · R16 · T18 | src/staff.jsx:19, :31, :401, :439, :748, :838 | New Nurse access role, given to the nurses and the lab technician. Assign role states the one-role rule, and a switch lists what access will be lost. Every role change goes to an audit log (Settings › Role changes). | Fixed |
| W04 | src/staff.jsx:67, :107, :439 | An "Also approves leave" add-on with an optional end date. Whoever has it gets Leave requests and keeps their own pages. | Fixed |
| F13 · R21 · T07 | src/staff.jsx:139, :316, :364 | The dashboard has "Waiting by department". A closed department is flagged with the reason, the cover and the reopening time. | Fixed |
| T27 | src/staff.jsx:140, :308 | "Waiting on doctor review" is now "Reports awaiting review". The closure reason and reopening time are in the F13 row. | Fixed |
| T23 | src/data.js:44, src/staff.jsx:23, :64, :92, :222, :326, :372, :385, src/app.jsx:767 | Plain-language subtitles ("Cardiology · heart"). A read-only Trustee access level (sign-in `CH-TRS-01`, under Top Level Management) sees Dashboard and Departments only, with Add department, the cover control and the links into editable records hidden. Trustees are kept off the staff list and Assign roles. | Fixed |
| T26 | src/app.jsx:374–420, :433 | Phase 8: a complete, plain-language sample policy now replaces the draft (what's collected and why, who sees it incl. family profiles on a shared number, the Health PIN, SMS, wallet payments, retention, the patient's rights incl. deletion via Close account, contact, changes), in English and Nepali. It is marked at the top "Sample policy for this prototype, not legal advice; to be reviewed by the hospital's legal team before release". Real legal review (both languages) is still needed before release. | Sample in place; needs legal review |
| W03 · W17 | src/app.jsx:678, :705, src/core.jsx:96 | When the screen, app or sheet changes, focus moves to the new screen's h1 (`tabindex="-1"`). Closing a sheet returns focus to its trigger. Every success state goes through the one toast live region, and duplicate `role="status"` notices are removed. The SMS code's 6th digit lands on the next heading. | Fixed |
| W13 | src/booking.jsx:55, src/app.jsx:65, :67, src/doctor.jsx:80, src/desk.jsx:30, src/staff.jsx:231, src/ask.jsx:54, src/meds.jsx:66 | Titled app bars render an h1. Untitled screens and desktop detail pages get their own h1. Every one of the 332 Figma frames has exactly one h1 (MT09 is a push-notification stand-in). | Fixed |
| V05 | src/app.jsx:700 | While an `aria-modal` dialog is open, everything behind it is `inert` (the scrim, home indicator and toast stay live). | Fixed |
| A2 · R28 · V19 | src/staff.jsx:264, :275 | `sTable` uses table › rowgroup › row › columnheader/cell roles. Each row's name is a real link. | Fixed |
| R27 · W18 | src/staff.jsx:226, :230, :265, src/booking.jsx:227, src/app.jsx:237, :772, src/styles.css:68 | `aria-sort` on sorted columns, live result counts, unique back-link names, a skip link, avatar initials hidden, Sex read once. Day and time picks were already `role="radio"` with `aria-checked` (the right pattern, so no `aria-pressed`). Tabs already had `aria-current`. The code auto-submit is covered by W17. | Fixed |
| A1 | src/styles.css:5 | `--text-tertiary` is #646a72. | Fixed |
| A3 | src/staff.jsx:270 | `items.length > 0 &&`, so aria-checked is never "0". | Fixed |
| A4 | src/app.jsx:329 | Onboarding step dots have `role="img"`. | Fixed |
| A5 | src/app.jsx:692 | A `.body` that actually scrolls gets `tabindex="0"`, `role="region"` and the screen's heading as its name. | Fixed |
| A6 | src/app.jsx:698, :779 | `main.stage` is a div. It takes `role="main"` only when the app has no `<main>` of its own. | Fixed |
| V04 | src/styles.css:814, :1033, src/app.jsx:718 | The `scale(var(--k))` frame is gone. The desktop apps fill the width up to 1440 px and fit the window's height (600–900 px). Below 1024 CSS px, the side nav becomes a wrapping top bar, columns stack, the page grows to its content, and data tables scroll sideways in their own container. Sheets and the toast are pinned to the viewport. At 720×450 (200% zoom), 13 desktop screens have no page-level horizontal scroll, median text is 14 CSS px, and nothing is transformed. | Fixed |

Also fixed, outside the catalogue:
- **"OPDs running" restored, Phase 6** (src/staff.jsx:388). Phase 0 left it inside a `//` comment on the department page, so the row never showed.
- **Phase 3 regression, fixed in Phase 5a** (src/health.jsx:45). Phase 3 left the default `visit`, `rx` and `rxNone` inside a trailing comment, so H04 Visit detail threw. They're restored, and all 332 Figma frames render without errors.
- **"Closed today" chip contrast** (WCAG 1.4.11, run 4) (src/styles.css:515, src/staff.jsx:320, :355). The chip has a 1 px `--border-strong` edge at 3.09:1.

### Phase 7 (Figma sync bugs)
- **NM03 weekday** (src/more.jsx:82). The lock screen said "Thursday, 28 August"; it now formats `TODAY` (data.js), so it reads "Friday, 28 August". No other hard-coded weekday + date pairs on lock screens or notifications (captions' "Tue, Sep 1", "Thu, Sep 3", "Sun, Aug 30" and "Sun, Sep 13" are correct).
- **Pay at reception icon** (src/booking.jsx:65, src/styles.css:963). `lt-fee.svg` is white, so the unselected tile showed white on white. It now sits in a `pay-mark` with the lead tiles' `--surface-icon-neutral-bold`, like the wallets' marks (B04, B04b, SB02, OD12…).
- **SY7 behind the prompt** (src/more.jsx:259). The preset's booking had no pay record, so the card said "Pay at reception". It is now an unpaid eSewa booking: "Not paid · NPR 800 with eSewa".
- **Nepali gaps** (src/core.jsx:184–197, src/booking.jsx:32–35, :73, :135, :168–169, :244, :272, :358–361, :472, :83, :386, :392, src/health.jsx:126–131, :267, :281, :315, :334, :354, src/care.jsx:143, :360, src/app.jsx:189, src/ask.jsx:34–38). New `ne()` in core.jsx (the same patient-only test `tr()` uses) for lines whose Nepali word order differs: "आज 4:30 PM मा बुक गर्नुहोस्" and B06's heading and first line. `when()` gives "आज, 4:30 PM"/"भोलि, …". Raw labels now go through `tr()`: Call the clinic, Show to pharmacist, Download report, Forgot your PIN?, Use PIN instead, Done, the payment card's title and "when you check in", Home's visit-day card titles, the walk-in card, and the fingerprint sheet. New Nepali for Tomorrow, Where, Your visit, B06, the fee line, the three Health lock bodies, H14's body and the sheet. `clinicCall` became a function so it reads the current language. Ask's action buttons and chips (`obtn`, `ocall`, `chipRow`) pass through `tr()`. Clinical text, Ask's answers and the legal pages stay English, as decided.
- **Medicine names on the lock screen** (src/more.jsx:61, :100, src/meds.jsx:166). Following W10: the in-app centre (MT07) may name the medicine; the lock screen now has a medicine alert that doesn't ("Time for your medicine · Open Clinica to log it.", opening Metformin through the Health lock). MT07's caption says so instead of "kept as designed, flagged".
- **Pager on one-page tables** (src/staff.jsx:267, src/styles.css). No table pages its rows, so "Previous / 1 / Next" only ever had one page. The pager and its CSS are removed from all five staff tables (R09 and the four others that shared `sPager`).
- **Review panel** (src/care.jsx:480). SB03 showed B05's ID and caption because `NUM.confirmed` always returned B05; a booking for someone else now maps to SB03, so its own caption shows. D02 was already in FLOW (src/doctor.jsx:571). Every one of the 351 FLOW frames now maps back to its own ID. The all-frames list `ns.json` was stale (332 IDs, built by a source scan that skipped double-quoted titles and escaped apostrophes, e.g. 09, 12, D02, R01, T04a2–a4, T04b2, T04c2–c6); it is regenerated from FLOW (351).

## Run 6 findings

Run 6 (Y = run 6) found five S1 problems and 21 lower ones. Phase 9 fixed the S1s and Y10; Phase 10 fixes the rest.

| Finding IDs | File:line | What changed | Status |
|---|---|---|---|
| Y01 | src/care.jsx:108–119, :157, :473, src/app.jsx:630, :613, src/doctor.jsx:578–582, src/health.jsx:143, :264, src/booking.jsx:458–466 | Each person on a shared phone has their own record. `OWN` lists what's per person (visits, follow-up, the visit-day state, cancellations, calendar flags, notifications, payments, medicines, labs, the empty flags, PIN and fingerprint); `usePerson()` saves the current person's bundle in `S.people` and loads the other's. Switching person and the sign-in chooser both go through it. Ramesh starts with his own record: nothing booked, no reports, one medicine he tracks (Amlodipine 5 mg), PIN 1961; his Health shows "Nothing here yet" with his Medicines row. A visit Anisha books for him goes into his record. The care team's apps always follow Anisha's record (whoever is using the patient app), so the 4:30 link holds. `pinOf` reads each person's own PIN, so the Home lock (`homeLocked`) works per person. A new profile no longer inherits the demo medicines. | Fixed |
| Y02 | src/booking.jsx:50–57, :112, :153–167, :297–299, :458–466, :505–506, :525, :556–560, src/care.jsx:236–259, :488–499, :529, src/doctor.jsx:66, src/styles.css:418 | A profile can hold several upcoming visits: `S.appt` stays the one the care team's apps follow, and `S.more` holds the rest. A booking joins them; it takes `S.appt`'s place only when that one is gone (none, cancelled, missed). Home shows the soonest; Care lists all of them under Today / Coming up, each opening its own appointment page with its own reschedule and cancel (`S.vOpen`). On the doctor page a slot she holds reads "Your visit" and is disabled (`isTaken` includes it). Booking another visit with the same doctor that day opens a sheet first ("You already have a visit with Dr. Sharma that day": Keep just the one / Book a second visit); the W11 follow-up notice checks every visit, not just `S.appt`. Dr. Sharma's queue shows Anisha only for her visit with Dr. Sharma today. B03/B04/B04b show her before the 4:30 was booked. | Fixed |
| Y03 | src/doctor.jsx:208–213, :226, :494–503 | "For how long" adds 14 days, 1 month, 3 months and Ongoing. An End date has to agree with the length: if it doesn't, Save stops with "7 days from today ends Sep 4, not Nov 28. Change one so they agree." (and Ongoing with an End date asks too). An End date with no length sets it ("For 1 month, until Sep 28"). The review sheet shows the saved, true duration. | Fixed |
| Y04 | src/doctor.jsx:68, :272–274, :423–426, :517–530, src/desk.jsx:155 | Start visit no longer completes anyone. If someone else is With doctor, a sheet asks first: "Finish Nabin Tamang's visit first" (opens his visit) or "Keep it open and start Anisha's". Phone and desktop share it. The queue names every visit still open ("You're with …" for each). Completing still only happens through the review sheet. | Fixed |
| Y05 | src/app.jsx:684–711, src/staff.jsx:85, :788 | See the Reload decision below: a real reload restores the whole demo state, not only drafts. | Fixed |
| Y06 | src/doctor.jsx:275, :421, :449, :594 | Every row under Released today has **Take back**. It asks first ("Take this report back?": the patient stops seeing the comment, the report goes back to Pending to correct), then runs the same restore as Undo and leaves a "Taken back by Dr. Priya Sharma at …" row, tagged Taken back. The release sheet now says "You can take it back later from Released today." | Fixed |
| Y07 | src/staff.jsx:72, :668, :961 | Reopen keeps the decision in the request's own History section: "Denied by Anjali Basnet, today, 4:52 PM" with what was sent, then "Reopened by …" and "Prasant was told the request is being looked at again." The toast says he has been told. The audit entry is unchanged. | Fixed |
| Y08 | src/styles.css:1019 | While a sheet or dialog is open, the toast moves to the top of the screen, so it never covers a sheet's buttons (CSS `:has([aria-modal])`). | Fixed |
| Y09 | src/care.jsx:416, :419, src/health.jsx:434 | With no Health PIN yet, Health lock offers **Set a PIN** (not Change PIN), which uses the first-PIN wording, and "Also lock appointments and medicines" is off and disabled with "Set a PIN first. Until then, anyone with this phone sees them on Home." Saving says "PIN set." | Fixed |
| Y10 | src/care.jsx:198–212, :267, :344 | On a phone more than one person uses, the appointment pages (visit day and follow-up) show "Booking for · Anisha Sharma", and both cancel sheets name her: "Cancel Anisha's visit today at 4:30 PM?" (Nepali too). | Fixed |
| Y11 | src/core.jsx:100, src/app.jsx:825, src/staff.jsx:965 | A toast waits while it's hovered or has keyboard focus (WCAG 2.2.1). When the control that was used disappears (Undo, Reopen), focus goes to the screen's heading instead of the page body; Reopen puts it on Approve. | Fixed |
| Y12 | src/doctor.jsx:252–257, :593 | A blank note stays blank ("No note." in the review). The suggestion is the placeholder plus a **Use suggested note** button that fills the box for editing. | Fixed |
| Y13 | src/app.jsx:798, src/doctor.jsx:223–228 | Root cause of the stuck picker: with the desktop Add medicine sheet open, the date picker opened as a second dialog and the inert logic picked the *first* dialog, so the picker itself went inert. It now picks the topmost. The date fields show "DD / MM / YYYY" as the placeholder, and a typed "Nov 28, 2026" is kept as typed and becomes 28 / 11 / 2026 on leaving the field, so the picker opens on it. | Fixed |
| Y14 | src/staff.jsx:529–533, :922 | A closed department's cover is a button ("Send to Dr. Ramesh Shrestha instead") that fills in the doctor. Typing shows what matched ("Dr. … · Department · on duty"), or "Nothing matches “…”. Try a doctor's name, a department or a symptom." | Fixed |
| Y15 | src/care.jsx:427–442, :504, src/more.jsx:246 | Each payment opens a **Receipt** (new frame P12b): amount and wallet, reference, paid on, what it was for, patient, City Hospital's address, a line for reception, and Share receipt (the phone's share prompt). In Nepali too. | Fixed |
| Y16 | src/staff.jsx:957 | The export toast says what's in the file: "… 14 staff, including 1 not started yet (start date in the file); 2 with leave days in August." It stays 8 seconds. | Fixed |
| Y17 | src/health.jsx:90–98, :387–389 | HbA1c reports show "The lab's reference range" (below 5.7% normal; 5.7–6.4% above normal; below 7% the usual aim with diabetes), and a follow-up report adds "Until you see your doctor": keep taking medicines as usual, call reception or 102. See decisions. | Fixed |
| Y18 | src/staff.jsx:250, :350, :380, :393, src/styles.css:1061 | A trustee sees a "Read-only" line on every page, "trustees see counts only" on the Staff card, doctor rows without a hover, and counts instead of names for staff on leave (Departments cards and a department's doctor list). See decisions. | Fixed |
| Y19 | src/staff.jsx:21, :37, :178 | A new **Lab** access role (upload results for doctors to review; no queues, check-ins, prescriptions or releasing). Nirmala Lama and the Lab technician job title map to it, not Nurse. | Fixed |
| Y20 | src/staff.jsx:728–736, src/styles.css:1063 | The calendar is one tab stop: arrow keys move a day or a week, Home/End the ends. Each day is named in full ("Friday, August 28: Present"). Present, On leave and Absent have different marks (dot, bar, ring) as well as colours, in the key too. | Fixed |
| Y21 | src/booking.jsx:80, :504, src/health.jsx:132 | Section labels (`label`, `lbl`) are `<h2>`s. "See Sun, Aug 30" moves focus to that day's first free time. | Fixed |
| Y22 | src/booking.jsx:228 | Home's "Lab report ready" names the report it opens: "HbA1c blood test · Open Health to see it". | Fixed |
| Y23 | src/desk.jsx:48, :62, :69, :156, src/doctor.jsx:315 | The desktop visit editor has "View Anisha's history and labs", whose Back returns to the open visit. A Not arrived patient says why on phone and desktop: "… hasn't checked in yet. Reception checks patients in; then you can start the visit here." | Fixed |
| Y24 | src/staff.jsx:661, :716 | A no-cover warning lists who could cover (same job, other departments, not on leave then), and stays on the record after approval as "Approved without cover: …". | Fixed |
| Y25 | src/doctor.jsx:48–51, :187 | Under the comment, "What Anisha will see" previews her card (the test, the comment, and the follow-up request when flagged). The developer-style hint is gone. History tags read Released / Follow-up asked, as the Released list does. | Fixed |
| Y26 | src/app.jsx:57, src/care.jsx:367, :376, :387, src/doctor.jsx:187, :258, src/booking.jsx:230, src/more.jsx:272, src/staff.jsx:80, :234, :888 | The masked number is read as "number ending in 412". "Add a medicine" when there are none. Only the latest HbA1c shows the trend; the earlier one shows its own value. Staff sign-in says "Staff ID". A role changed from a profile stays under Staff and saves back to the profile. The wallet sheet's cancel says "Pay later" (पछि तिर्छु), not रद्द. "Change PIN" only once a PIN exists (Y09). Home's Dermatology follow-up says "not booked yet", so it isn't read as the booked one in Care. A refresh restoring the open form is covered by Y05. The Absent column cut off at 900 px: fixed in the responsive pass (below). | Fixed |

## Run 7 findings

Run 7 (Z) prepared the demo: 10 sessions (S61–S70), each a demo story. No blockers; these are what would look wrong or stall in front of stakeholders.

| ID | Sessions | Finding | Status |
|---|---|---|---|
| Z01 | S64, S65 | Demo dead end: Anisha is Not arrived in both doctor apps, and only Reception checks in | Fixed: Not arrived offers **Check in at Reception**, which opens her check-in on the Reception tab (src/doctor.jsx, src/desk.jsx) |
| Z02 | S65 | Switching patients made an open visit look lost (Start visit again) | Fixed: an open visit reads **Continue visit**, with "Visit in progress. Your note and medicines are kept."; Start visit on desktop focuses the note, not Complete |
| Z03 | S65 | A take-back record vanished when the corrected report was released | Fixed: re-release keeps take-back rows |
| Z04 | S65 | Released rows didn't say what the patient sees | Fixed: "They see: “…”" on each released row |
| Z05 | S65 | "Goes back to Pending" where the list says Needs review | Fixed: Needs review |
| Z06 | S67 | No way to record that cover was arranged; record said "Approved without cover" | Fixed: the approve sheet asks "Who covers?" (free staff, or Nobody yet); the approved record shows "Cover: Maya Tuladhar (General medicine)" |
| Z07 | S67 | Approved record still said "Arrange cover before approving" | Fixed: "Nobody is covering yet…" |
| Z08 | S62 | Ramesh's Home locked again straight after he booked | Fixed: `toHome` re-locks only when leaving Health (src/app.jsx) |
| Z09 | S62 | Anisha's held slot showed as free under Ramesh | Fixed: slots held by anyone on the phone are Taken (`othersHold`, src/booking.jsx) |
| Z10 | S69 | After switching to Anisha with her PIN, Health asked her to create one | Fixed: the PIN that switched to her becomes hers if she had none (src/care.jsx, src/health.jsx) |
| Z11 | S69 | Ramesh's empty Health said "Nothing here yet" beside his medicine | Fixed: "No visits or reports yet" when he tracks a medicine |
| Z12 | S61, S63, S62 | Onboarding showed Dr. Sameer Acharya, who isn't on the hospital's list | Fixed: Dr. Priya Sharma (and "Dr. Sharma is running late", "Prescription from Dr. Sharma") |
| Z13 | S61 | Receipt reachable only from Profile | Fixed: a paid visit has **View receipt** |
| Z14 | S63 | Cancel banner gave the date, not the time | Fixed: "Your Aug 28, 4:30 PM visit is cancelled" |
| Z15 | S62 | The second-visit warning didn't say whose visit, or that a second can be for someone else | Fixed: "Anisha's visit: Today, 4:30 PM… If it's for someone else, you choose who on the next screen." |
| Z16 | S66 | Closed-department error pointed to doctors that don't exist | Fixed: "Cardiology is closed today. Send to the cover doctor below, or type another doctor." |
| Z17 | S66 | Chest pain was queued with no urgency | Fixed: red-flag symptoms (chest pain, breathing, fainting, heavy bleeding, stroke, seizure) show "… can be an emergency. Tell the duty nurse now…". Clinical wording to confirm |
| Z18 | S64 | Quantity not worked out for long courses | Fixed: the Quantity placeholder suggests "About 184 tablets for this dose" |
| Z19 | S64 | "Add another medicine" title with no medicines | Fixed: "Add a medicine" (phone screen and desktop sheet) |
| Z20 | S64 | Suggested note didn't fit a three-day fever | Fixed: "Come back if the fever is not better in 2 days." (patient side too, and Nepali) |
| Z21 | S65 | No HbA1c range on the doctor's lab view | Fixed: the lab's reference range under the result |
| Z22 | S67 | Escape didn't close the calendar popover, which hid the next week | Fixed: Escape closes it; it opens above the day |
| Z23 | S67, S68 | Three-letter initials SbR, PsK | Fixed: SR, PK |
| Z24 | S67 | Maya Tuladhar's ID CH-STF-0231 echoed the doctor's login | Fixed: CH-STF-0236 |
| Z25 | S68 | Department header "2 doctors" listed one | Fixed: "2 doctors · 1 on leave" |
| Z26 | S68 | Profile didn't say what an access role covers | Fixed: the role's description under Access |
| Z27 | S70 | Masked number read with bullets on booking screens | Fixed: "number ending in 412" |
| Z28 | S70 | Own current slot read as "taken" when rescheduling | Fixed: "your current time" |
| Z29 | S70 | "Visit moved" didn't name the old time | Fixed: the slot and the stale calendar entry include the time |
| Z30 | S70 | Clear search shown with nothing typed | Fixed |
| Z31 | S61, S63, S62, S70 | First Confirm booking tap did nothing | Not a code defect: the lab driver replays steps ~120 ms apart, inside the 400 ms double-tap guard (R10). With real timing one tap books (checked) |
| Z32 | S62 | PIN looked lost after Back | Not a code defect: with real timing the PIN is kept and Back goes Health lock → Profile (checked); the driver's fast replay |
| Z33 | S70 | Old status message heard on later screens | Not a code defect: toasts last 5 s; the driver's replay keeps them on screen |
| Z34 | S61, S64 | Phone shows 9:41 while staff apps are at 4:52 PM; today's 11:00 AM bookable | Deferred: the patient demo is a morning booking and the staff demo an afternoon; aligning the clocks would break the main booking story (B03 books 4:30 today) |
| Z35 | S69 | Small grey text, no text-size setting, AD dates | Partial: Profile → Large text scales the patient app's type 1.3×, as in Figma's "— large text" frames, and stacks Home's shortcuts. Dates stay AD; BS is on Date of birth |
| Z36 | S70 | Payments empty for the demo patient | Fixed: she starts with her Aug 12 visit paid with eSewa (ESEWA-47906), dated that day on its receipt; new receipts still start at 48213; a new patient has none (P12c) |

## Responsive pass

After run 7 (user request: the prototype only; Figma stays at the designed 375 px phone and 1440 px desktop sizes). Every frame was swept at 1280, 1024, 900, 768, 600 and 390 px for page-level sideways scroll, content past the window edge and clipped text, then checked by eye (src/styles.css, end of file; src/desk.jsx).
- Role tabs wrap instead of running off the edge (≤860 px).
- Data tables share the width below 1024 px and scroll sideways inside themselves only below 600 px, so the Attendance "Absent" column (Y26) shows at 900 px.
- Filter menus opened from a header's right side open leftwards; on phones every filter menu (and the date-range calendar) opens in place, full width.
- On phones, two-up form fields (walk-in, add staff) stack, dashboard stats go two per row, doctor rows wrap, the attendance calendar's days share the width, and search fields are full width.
- Doctor Dashboard on a narrow screen shows the list or the open patient/report, not one stacked far below the other; the report gets "Back to reports" (the patient view already has its close).
- check.cjs: no frame scrolls the page sideways at 900 or 390 px, and the phone Doctor Dashboard shows the open patient.

## Design review (after the case study)

User feedback on the screens:
- **Home:** the greeting is the app bar's title ("Good morning, Anisha") in place of the Clinica wordmark, so the body starts with the visit (src/booking.jsx, home; src/styles.css `.greet-bar`).
- **Review booking:** a full-page summary under "Your visit"; the line squeezed above Confirm is gone (the disabled button still says "Choose how to pay"). **Confirmed** gives the confirmation message, then the booking summary: the visit, who it's for, the reason, and the payment.
- **Nothing pre-decided for the doctor:** a report opens with no decision chosen and an empty comment ("Write what Anisha should know"); the suggestion is a "Use suggested text" button, and Release waits for a decision and a comment. The visit note's placeholder is neutral (Use suggested note stays). Follow-up starts unchosen, and Complete asks for a choice ("Choose a follow-up, or No follow-up."). The starting frames D04, K11b, D06, D06c, K20, K20c open that way.
- **Payment outcome on Confirmed:** the Paid / Not paid / Pay at reception card sits right under "You're booked…", above the booking summary, so a payment's success (with View receipt) or a pending payment (with Pay now) is never below the fold.
- Same sweep elsewhere: HR's "Who covers?" no longer starts on "Nobody yet". Defaults that show current state (a person's role, today's date) stay.

## Field test 1 (real person, 2026-12-09)

T1: an IT professional, comfort with phone apps 4/5, name withheld. Free-form feedback across five roles; no per-task scores. Results are also in the Field Test Guide (Claude Doc).

| ID | Where | Finding | What changed | Status |
|---|---|---|---|---|
| FT01 | src/booking.jsx review | The Confirmation row under the wallets isn't needed. | Removed from Review booking (still on the hospital page and Compare). | Fixed |
| FT02 | src/booking.jsx confirm, src/more.jsx sys | The wallet prompt opened over "Appointment booked" before anything was booked. | The prompt opens over Review. Pay → books and marks paid; Pay later → books Not paid; dismissing books nothing (`S.prePay`). A retry that finds the booking made still hands off after Confirmed. | Fixed |
| FT03 | src/app.jsx Shell, src/styles.css `.tips-fab` | Test data and tips were at the bottom of Edge cases. | A floating "Test data and tips" pill with an info icon at the top right (bottom right under 900 px). | Fixed |
| FT04 | src/doctor.jsx `d-hist`, src/desk.jsx kReportDetail | "View Anisha's/Kabita's history" from Reports jumped to the Queue. | History opens in the Reports detail pane (`S.kRepHist`), with Back to report. | Fixed |
| FT05 | src/doctor.jsx drComment | "Use suggested text" was an outline button. | `.btn.tertiary` text button. | Fixed |
| FT06 | src/doctor.jsx `repCard`, drOutList, desk.jsx Reports | Report cards looked unorganised. | Avatar + name/ID left, status right, details under, for pending and released cards on phone and desktop. | Fixed |
| FT07 | src/care.jsx signoutSheet | Sign-out confirm should be red. | Destructive in every role (reverses the earlier "reversible, so Brand" call). | Fixed |
| FT08 | src/staff.jsx sarr | Completed patients mixed in. | Ordered with doctor, waiting, not arrived, completed (`ARR_ORDER`). | Fixed |
| FT09 | src/staff.jsx arrRow, visitRows | No expected vs actual check-in. | Each arrival row: "Expected 3:15 PM · Checked in 3:05 PM"; Patients table columns Expected check-in and Checked in. Past and pre-seeded times are fixed sample values (`checkinOf`, ponytail note). | Fixed |
| FT10 | src/staff.jsx spats `ptCell` | Patient ID and name in separate columns. | One Patient column: avatar beside name over ID. | Fixed |
| FT11 | src/staff.jsx sdash | Dashboard was today only. | Date filter (Aug 1–28): patients, doctors on duty, not arrived, staff on duty, staff on leave, and each doctor's "N of M patients checked in". Earlier days use seeded sample figures; Saturdays closed. | Fixed |
| FT12 | src/staff.jsx sreq, stleave | Leave note and confirmation too wordy. | Note removed; the sheet asks "Approve 3 days of leave for Prasant?" with Who covers? only when needed. | Fixed |
| FT13 | src/staff.jsx shcal (HR13) | No day-by-day view in HR. | HR › Calendar: leave (approved/pending), absences, start dates and Saturday closures per day; picking a day lists them with links to requests. | Fixed |

## Field test 2 (real person, 2026-12-10)

T2: job and phone comfort not recorded. Results are also in the Field Test Guide.

| ID | Where | Finding | What changed | Status |
|---|---|---|---|---|
| FT14 | src/booking.jsx doctor, `cmp` | Add/Remove from compare seemed to do nothing. | A "Compare doctors" section explains it and counts the list; each tap toasts; Compare N doctors appears at 2+. | Fixed |
| FT15 | src/doctor.jsx drComment, visit note | Mobile "Use suggested text" still looked like an outline button. | Tertiary text button (and "Use suggested note"). | Fixed |
| FT16 | src/doctor.jsx `DR_TAG`, `drShown` | The doctor's queue said "With doctor"; order mixed. | "With you"; ordered with you, waiting, not arrived, completed (`DR_ORDER`), phone and desktop. Reception keeps "With doctor". | Fixed |
| FT17 | src/staff.jsx sreq History, `.st-hist` | Leave history cramped. | One padded row per entry with an icon. | Fixed |
| FT18 | src/staff.jsx `st-editdoc`, `st-edit` | "Add" phone opened the form without the email the profile showed. | Seed staff and doctors prefill their hospital email (`seedEmail`). | Fixed |
| FT19 | src/staff.jsx sdoc | A doctor couldn't be edited from Doctors. | Edit button on the doctor's profile (not for read-only roles). | Fixed |
| FT20 | src/staff.jsx sdept, sadddept, `S.stDeptEd` | Departments couldn't be edited. | Edit on a department: name, rooms, add doctors. Renaming keeps its doctors (matched on old and new name). Moving a doctor out = adding them elsewhere. | Fixed |

## Decisions taken

From the spec:
- **Booked patients in arrivals.** Every booking for today shows in Reception's arrivals from the start. This reverses Figma R06/R07, whose captions were rewritten. R07 now shows the "Matched to CH-1187" path.
- **Health PIN caregiver path.** A family record can be "Managed by" another person on the same number. That person's own Clinica PIN switches to the profile and unlocks its Health, with no second PIN.
- **Reload** (src/app.jsx:684–711, Phase 5b; widened in Phase 9, Run 6 Y05). A real reload restores the tab's whole demo state from sessionStorage: all of `S` (every app's data and where each app was: bookings, payments, check-ins, registered walk-ins, leave decisions, role changes with the audit log, released reports, drafts, each person's record on a shared phone) plus the module-level `staffTab`. Dates (a new hire's start, a leave add-on's end) come back as dates, the visit being written is relinked to its kept draft (and shows "Draft kept"), and Dr. Sharma's walk-ins are added back to her queue's patient list (module data, `drJoin`). Left out, because they'd misbehave after a reload: open sheets, menus and the date picker, toasts, a PIN being typed (the PIN screen goes back to where it was asked for), passwords, Ask's conversation and every unlock — Health is locked again, and a records screen opens on the lock, returning to it once unlocked. Only a real reload restores; a plain navigation starts the demo fresh, and blocked storage is ignored. Real persistence is still out of scope.
- **Wallets stay mocked.** "Pay with X" on the mocked sheet marks the fee Paid with a made-up receipt reference (KHALTI-48213…). Cancel leaves it Not paid.

Data (Phase 0):
- Specialties and OPDs follow the staff app.
- Saturday is the closed day. Aug 28, 2026 is a Friday, so the slots and edge-case states that pointed at Saturdays moved by one day (Dr. Joshi's next slot is Sun, Aug 30; C03/C04/K05/SC03 are on Sun, Sep 13).
- Doctors work Sun–Fri. Dr. Suman KC works Sun–Thu, which is why he is off today.

Doctor apps (Phase 2):
- Follow-up still defaults to "No follow-up". The review sheet shows it before anything is saved.
- "Released by" is the signed-in doctor, at the demo's moving clock.
- Figma frames D04, D04b, K11b and the history frames keep the prepared medicines, so those states stay reviewable. Start visit itself begins empty. The D06/K20 frames still preset a decision.

Patient app (Phase 3):
- Pay at reception is a tile you choose, like a wallet, not a silent default. The B04 frame shows it chosen.
- Home shows the fee only for wallet bookings. Confirmed and the appointment detail show all three states.
- The double-tap guard is the shared `go()` timestamp, used only by Confirm booking.
- Lab notifications in the app name the test and the doctor. The lock screen, the most public surface, still names neither.
- The demo family (Anisha, Ramesh) belongs to 9841234412 only.

Reception, HR, Admin (Phase 4):
- Cardiology's cover while it's closed is Dr. Ramesh Shrestha, General medicine, OPD 1 (`COVER` in data.js). It reopens on the next day a department doctor works.
- Every patient has a masked phone with real last-4 digits (`PHONE_END`).
- Leave requests were added for Aug 17–21 (Maya), Aug 19 (Dr. Ramesh Shrestha) and Aug 7 (Dr. Sunita Rai), so every leave day has a request. Earlier approvals are recorded as Anjali Basnet's.
- HR working days were Mon–Fri (changed in Phase 6, below).
- Age and Sex are required for walk-ins. Phone stays optional.
- Searching arrivals covers doctors, so "sunita" also returns Dr. Sunita Rai's patients.
- The nurse view reuses today's arrivals, filtered to the nurse's department.

Accessibility and the shell (Phase 5):
- A role-tab click leaves focus on the tab. The skip link gets into the app, and in-app navigation moves focus to the new heading.
- Booking confirmed is announced both by the toast and by focusing "Appointment booked".
- A5, A6 and V05 are applied in the shell's layout effect, so new screens get them automatically.
- V04: the desktop breakpoint is 1024 CSS px. Above it the layout matches Figma, with the frame up to 1440 px wide and 600–900 px tall. Below it, the top bar and stacked columns don't have a Figma design.

Phase 6 (the product questions, answered with defaults):
- **Sunday.** HR attendance counts Sun–Fri, matching the OPDs (Nepal's working week); only Saturday is off. August 2026 has 24 working days up to the demo day, and Prasant's Sat–Mon leave is "3 calendar days · 2 working days".
- **Cover for a closed department.** The department's admin page shows who covers it, with a select to change it (doctors on duty in other departments). `COVER` in data.js stays the default.
- **Nurses checking patients in.** Kept as is: the Nurse role can check patients in for their department.
- **Family privacy (T22).** On a shared number, a person with a Health PIN has Home's appointments and medicines locked too by default, opened with the same PIN. Each person can turn it off in Health lock.
- **Trustee view (T23).** A read-only Trustee access level in the staff app (Dashboard and Departments, nothing that changes data). Trustees aren't staff, so they're not in the directory, Attendance or Assign roles.
- **Payroll (T13).** HR's Staff page has "Export for payroll", a CSV made in the browser (no dependency).
- **Cancelling today's visit (R13).** The patient can cancel in the app until checked in. A wallet-paid fee goes back to the wallet (mocked).
- **Reopening leave (W08).** A decided request has Reopen once the Undo window has gone; it returns to Pending and is logged.
- **Nepali (F15 · R12).** The patient app's chrome is translated through one `tr()` in core.jsx. Long clinical text (doctors' notes, report wording) and the legal pages (privacy policy, terms) stay English until there's reviewed translation. The care team's apps stay English. *(Reversed in Phase 8, below.)*
- **Date of birth (R25 · V16).** The typed field stays DD / MM / YYYY, Nepal's convention. Tapping the empty field opens the picker (F26).
- **Doctor history (T25).** No lab test repeats in the demo data, so there's no trend yet. *(Phase 8 adds one, below.)*

Phase 8 (Nepali everywhere, lab trend, sample privacy policy):
- **The whole patient app in Nepali.** This reverses Phase 6: clinical text written for patients (report explanations, medicine instructions, what the doctor told the patient in the demo data) and the legal pages are translated too. Every patient frame renders in Nepali with no English left except a short, justified list (below). Toasts, notifications, Ask's answers, empty states, errors, sheets and aria-labels/placeholders/alt text follow the language. The staff apps stay English.
- **How.** `NE` is exported from core.jsx (src/core.jsx:110), and each module adds its own lines next to its screens with `Object.assign(NE, {…})` (src/app.jsx:15, :400, src/booking.jsx:14, src/care.jsx:17, src/health.jsx:17, src/ask.jsx:21, src/meds.jsx:14, src/more.jsx:18). Sentences with names, times or numbers use `ne()`. A string that is only a date or time goes through `tr()` and gets Nepali month, weekday and time-of-day words with Latin digits ("शुक्र, सेप्टेम्बर 11, बिहान 10:30"); `nd()` does the same inside a sentence (src/core.jsx:202–212). Translation happens at render or toast time; data values and logic keys stay English.
- **What stays as written.** People's names (with "Dr."), IDs, NPR amounts, Latin digits (the old Devanagari digits in NE became Latin), medicine names, brands (Clinica, eSewa, Khalti, Fonepay, Maps, Files) and acronyms (PIN, SMS, OPD, CBC, HbA1c, PDF, NMC). Anything someone typed stays as typed: the patient's reason and saved question, a search word, a doctor's own note. The language picker shows "English" and "Choose your language" in English by design, and the downloaded PDF stays English (its built-in font has no Devanagari). City Hospital and Maharajgunj, Kathmandu are written in Devanagari (सिटी हस्पिटल, महाराजगञ्ज, काठमाडौं), as the existing NE already did. Afternoon times read "दिउँसो" until 4:59 PM and "बेलुका" from 5 PM.
- **Lab trend (T25).** Anisha has a second HbA1c, 6.1% on Jun 20, 2026 (her walk-in with Dr. Anita Joshi, reviewed Jun 22), before the 7.2% on Aug 24 (src/health.jsx:84–92); Metformin's "since 2 months" fits it. `labSeries`/`labTrend` (src/doctor.jsx:78–93) show previous → latest with dates, the direction in words and an arrow, and a decorative 120×32 SVG line (`aria-hidden`), so nothing relies on the line or colour. The patient's report detail shows it (src/health.jsx:377, new frame H09b), and so do the doctor's and desk's history lab list and lab view (src/doctor.jsx, `drVisitList`, `drLabView`). The Health reports list now has a June 2026 group, and Health's summary counts 3 ready reports. The `ponytail:` note is gone.
- **Sample privacy policy (T26).** See the master table. Terms of use stay "Draft wording", now in Nepali too.

Phase 9 (run 6 S1 fixes):
- Someone whose Health is empty but who tracks medicines (Ramesh) gets them from Health behind his Home lock, not around it (src/health.jsx, the empty Health screen).
- **One record per person (Y01).** On a shared number, each profile has its own visits, medicines, reports, payments and notifications. Ramesh's demo record is deliberately small: nothing booked, no reports released to the app, one blood-pressure medicine he tracks himself. The doctor's and staff apps always show Anisha's record; the patient app gets back whoever was using it.
- **Several visits (Y02).** A profile can have any number of upcoming visits. Only `S.appt` (Anisha's 4:30 with Dr. Sharma) is linked to the doctor's queue; other visits are with doctors or days the demo's queue doesn't cover. A same-doctor, same-day booking asks, rather than blocks, because two visits a day can be legitimate. Any booked visit can be cancelled in the app until check-in, not only today's.
- **Durations (Y03).** Lengths are 3, 5, 7, 14 days, 1 month, 3 months or Ongoing. A length and an End date must agree within a day (three for 3 months); a mismatch blocks Save. An End date alone sets the length.
- **Starting a visit (Y04).** Starting never completes anyone. With someone still With doctor, the doctor chooses to finish that visit first or keep it open; several visits can be open at once.
- **Reload (Y05).** The whole demo state survives a real reload; see Reload above for what's left out.

Phase 10 (the rest of run 6):
- **Other visits in the doctor's queue.** Dr. Sharma's queue (phone, desktop, Reception, the dashboard) also shows any other visit with her today booked in the patient app: a second one of Anisha's, or one for Ramesh (src/doctor.jsx:72–84). They're worked out from the patient records each time, so a cancel or a reload needs nothing extra, and they start as Not arrived. Only the 4:30 visit's note and status flow back to the patient app.
- **HbA1c guidance (Y17).** The range is the lab's printed reference range, not the app's interpretation, and the meanwhile line is generic safety advice. The hospital's clinicians should confirm both wordings.
- **Trustee and staff on leave (Y18).** Trustees see how many staff are on leave, not who; names stay in HR.
- **Lab access (Y19).** A new access role rather than reusing Nurse. It has no screens of its own in the prototype.
- **Take back (Y06).** Retracting is the same restore as Undo, available all day from Released today, and it's logged there. The patient isn't sent a notice that a report was taken back.
- **New frames.** B03c (second visit that day), D03i (someone still with you), D05c and D05d (released today, take back), HR06b (reopened leave), P05b (Health lock, no PIN yet) join H09b and P12b, so Figma can show every new state: 359 frames.
- **Narrow desktop (Y26's 900 px header).** Fixed later in the responsive pass.

## Needs product input

- **Privacy policy (T26).** Legal review of the sample policy, in both languages.
- **Nepali review.** A native speaker should read the translations once, especially the pronoun options (उनी with a qualifier), "Due" → गर्नुपर्ने, and the afternoon/evening cut-off.
- **Clinical wording (Y17).** The HbA1c reference range and the "Until you see your doctor" line.

## check.cjs changes

- **Phase 0:** weekday labels and Reception counts follow the real dates and the single arrivals list (13 → 20 patients).
- **Phase 1:** release flows pick a decision first, and the follow-up button is "Release with follow-up request". 11 new assertions.
- **Phase 2:** D04 asserts an empty draft with a placeholder suggestion, and Complete visit goes through the review sheet. About 30 new assertions (medicines, draft cue, ranges, history, toast + Undo, badge).
- **Phase 3:** bookings choose a payment and wait 450 ms on Review (R10). 38 new assertions; 399 → 437 "ok".
- **Phase 4:** arrivals 20 → 21; check-in, approve and Add doctor confirm in sheets. 30 new assertions; 437 → 467.
- **Phase 5a:** 13 new assertions (skip link, one main, focus to the h1, table roles, aria-sort, inert, toast); 467 → 480.
- **Phase 5b:** no change, still 480 "ok", exit 0. V04 and the reload decision are checked by scratchpad scripts (`v04/reflow.cjs`, `v04/reload.cjs`).
- **Phase 6:** 480 → 512 "ok", exit 0. New assertions cover T25 (labs in history, read-only and review paths, desktop), R13 (cancel today, wallet refund, toast, queue, none after check-in), T22 (locked Home, same PIN, per-person toggle), F15 · R12 (Nepali on Home, tab bar, Care, Health lock, Medicines, Profile, Create profile, sign-in), T08, cover select, F26 (date picker, highlighted staff row), T13 (CSV download), W08 (Reopen + audit log) and T23 (trustee). Changed by the decisions: the first-run flow switches back to English after choosing Nepali; Profile switches back to English after P03; `#dob` is focused rather than clicked before typing (a click now opens the picker); "← Home" now lands on the locked row and unlocks with the PIN; HR04 expects "3 calendar days · 2 working days" (was 1) and HR08 "24 working days so far (Sun–Fri)" (was 20).
- **Phase 7:** 16 new assertions (lock-screen weekday and medicine alert, pay tile icon, SY7, R09 pager, SB03 and D02 in the panel, Nepali on B06, B03, B05, B10, H01, H06, H07, H09, H15, H17, B07); 512 → 528 "ok", exit 0, `page errors: []`.
- **Phase 8:** 528 → 547 "ok", exit 0, `page errors: []`. 19 new assertions: Nepali spot checks (Confirmed, B10, appointment detail and dates, a Care sentence, running late, the resend timer, the update screen, the notification centre, an Ask answer with the doctor's words and the medicine instructions, a report explanation, the trend and the privacy policy), the earlier HbA1c in the reports list, the trend on the patient report (H09b too) and on the desk's history list and lab view, the policy's sample banner and all ten sections, the staff apps staying English with Nepali chosen, and every patient frame rendering in Nepali without throwing. Changed: Phase 7's Nepali checks expect "आज, दिउँसो 4:30" and "आज दिउँसो 4:30 मा बुक गर्नुहोस्" (times are Nepali now), and P03 clicks Back by its Nepali label (पछाडि).
- **Phase 9:** 547 → 583 "ok", exit 0, `page errors: []`, on both the dev server and `vite preview` (CI). New assertions: Y01 (Ramesh's Home, Care, Health and Medicines are his own; his Home locks and opens with his PIN, and Health doesn't open his medicines around the lock; switching back restores Anisha's; a visit booked for him lands on his Home), Y02 (her 4:30 reads "Your visit" and is disabled; a same-day second visit asks first, Keep just the one stays put; two visits kept, the soonest on Home, both in Care, the new one opens its own page and cancels on its own), Y03 (the longer lengths, a length/End date mismatch and Ongoing + End date blocked, 3 months saved and shown in the review sheet, an End date alone sets the length), Y04 (the start-visit sheet on phone and desktop, Nabin not completed, Finish first opens his visit), Y05 (`page.reload()` keeps a role change and its audit entry, a check-in and a walk-in, keeps the PIN, locks Health again, replays no toast), Y10 (the page and the cancel sheets name her). Changed by the decisions: the first booking books 5:00 then 5:30 instead of 4:30 then 5:00 (4:30 is hers), and Home shows the soonest visit, not the new one; "Cancel your visit…" is now "Cancel Anisha's visit…" (C05, R13); the doctor-phone and desktop queue counts drop by one (Nabin is no longer auto-completed: 6 → 5, 7 → 6, desktop 7 → 6); Anisha's Home after booking for Ramesh shows "Nothing booked yet" (B04 is now before her 4:30) and his Home shows the visit; W11 confirms the same-day sheet; F14's caregiver-PIN check moved from Ramesh's Health (now empty) to his locked Home.
- **Phase 10:** 584 → 618 "ok", exit 0, `page errors: []`. New assertions for Y06 (take back after Undo, recorded), Y07 (denial kept in History, employee told, focus on Approve), Y08 (toast above the wallet sheet), Y09 (no PIN: Set a PIN, lock disabled), Y11 (toast waits while focused), Y12 (blank note stays blank, Use suggested note), Y13 (typed month name, picker over the desktop sheet takes clicks), Y14 (cover button, match feedback, no match), Y15 (receipt), Y16 (export summary), Y17 (range and meanwhile), Y18 (read-only line, no names on leave), Y19 (Lab role), Y20 (one tab stop, arrows, full day names), Y21 (h2 section labels), Y22 (Home names the report), Y23 (history from the open visit, Not arrived says why), Y24 (who could cover; kept after approval), Y25 (preview, Follow-up asked in history), Y26 (Pay later, Staff ID, role change from a profile, earlier HbA1c value), and a second same-day visit in Dr. Sharma's queue. Changed: no-PIN Health lock now says Set a PIN (was Change PIN), "Admin ID" → "Staff ID", the add-medicine button is found by its action (it reads "Add a medicine" when there are none), the masked number check allows the screen-reader text, and the Not arrived hint avoids the words "Start visit". `toast` is exposed on `window` for the check.
- **Run 7:** 618 → 632 "ok", exit 0, `page errors: []`. New assertions for Z01, Z03, Z04, Z06, Z08, Z09, Z10, Z12, Z13, Z15, Z16, Z17, Z18, Z22. Changed: Ramesh's empty Health reads "No visits or reports yet"; the desktop draft check uses Continue visit; the cancel banner includes the time; Maya Tuladhar's ID is CH-STF-0236.
- **Responsive pass:** 632 → 635 "ok": every frame at 900 and 390 px without sideways page scroll, and the phone Doctor Dashboard list/detail.
- **Design review:** 635 → 639 "ok". Changed: releases click Use suggested text; completing a visit picks a follow-up; R10 checks the disabled button only.
