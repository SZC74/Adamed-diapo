# Handoff: Adamed internship defence deck

State on 14 December 2026. Read this first in a new session.

## 1. What this is

A 7-minute M1 internship defence (author: Szymon Ciolek, M2 Process Engineering, UGA; internship at Adamed Pharma, Pabianice, Poland, qualification team). Topic: estimating energy savings on a GMP pharmaceutical site while touching the installations as little as possible. Three topics: eco mode of the weighing booths, low pressure drop filters, compressed air leaks (calibration bench + app).

Two decks, same content:
- `deck/`: French, the original. Reviewed 7.8/10 (14 Dec), delivered (PDF + PPTX).
- `deck-en/`: English translation. Reviewed 7.7/10, delivered (PDF + PPTX).

Repo: `szc74/adamed-diapo`, branch `claude/laughing-dijkstra-jw52vc` (commit and push there only). Earlier context also lives in the user's claude.ai project "presentation stage adamed".

## 1b. The internship in context

Everything below comes from the user or from the deck. Numbers marked internal must never go on a slide.

### The company and the site
- Adamed Pharma is a Polish pharmaceutical group. Public figure used on slide 2: over 3 billion tablets per year (about 8.2 million per day, 3 billion / 365), source the Adamed employer profile on pracodawcy.pracuj.pl (the page blocks automated access, so reviews can't verify it).
- The internship took place at the Pabianice production and logistics centre (tablets and capsules made in cleanrooms), in the qualification team.
- GMP constraint: any change to an installation goes through change control (EudraLex vol. 4, Annex 15, §11), documented and assessed before it is made. Hence the angle of the whole internship: estimate savings while touching the installations as little as possible.
- Earlier speaker notes said the internship looked at about ten improvement leads, three of them about energy. The deck presents these three as "3 sujets traités".
- Confidentiality asked by the site: no energy amounts, savings or leak campaign figures, and nothing that shows the direction of the pressure cascade or how the site is organised (corridors and zones). That is why R1 uses a generic hospital example.

### Topic 1: eco mode of the weighing booths (slide 3, backup R2)
- The weighing booths run on outdoor air only (once-through, no recirculation). Each booth is closed off from its room by a glass partition with a glass door. Air handling unit: filters, glycol run-around heat recovery (one coil on the intake, one on the exhaust), heating coil, cooling coil, centrifugal fan. The exhaust leaves below the intake on the same wall.
- An eco mode already exists to reduce the airflow when a booth is not in use, but it is not used: the pressure cascade between the booth and the room briefly reverses when the operating mode changes. Fixing it means modifying the control of the systems that maintain the pressure cascade, a heavy change under GMP.
- Question: does the gain justify that modification?
- Method: one year of BMS (GTB) data, about 3 million rows, setpoints in % per component. Processed with Python and Excel into hourly energy per component, summed over the year (E_full, E_reduced), then a reduced-airflow scenario weighted by τ, the share of time with weighing (taken from production schedules over several months). Coil power taken as setpoint u × rated power (manufacturer data). Fan electricity included; energy assumed proportional to airflow, a prudent assumption for the fan.
- Result: yes, the gain justifies modifying the pressure cascade control. The site decided to do it. The amounts are internal.
- Q&A material: the user and Claude discussed how a reduced airflow affects the run-around recovery (both air sides are reduced together). Be ready to explain it orally.

### Topic 2: low pressure drop filters (slide 4, backup R3)
- Question: is a more expensive filter with a lower pressure drop cost-effective?
- Constraint: a filter clogs over several months and there is no continuous measurement, so a full cycle could not be observed during the internship. Airflow is kept constant by variable-speed fans, so pressure drop avoided is electricity saved.
- Method: Eurovent 4/24 average pressure drop (2 Δp0 + Δp_final) / 3 and W = qV Δp t / (1000 η). Default η = 0.5 (Eurovent 4/21); the user remembered 0.6, the source says 0.5. Replacement threshold 3 × Δp0: an assumption Eurovent takes from EN 13053, which the site also uses.
- Deliverable: an Excel comparison tool with a sensitivity analysis on service life (and on motor and fan efficiency, kept for questions). It gives the minimum service life that makes the new filter cost-effective. The gain itself was not quantified. A pilot trial is proposed to measure the real service life.
- Lesson (removed from the slides, usable orally): the existing sensors were inventoried too late, which cost one to two weeks on this topic.

### Topic 3: compressed air leaks (slides 5 and 6, backup R4)
- A leak costs money all the time, because the compressors make up for it. The site has a Fluke ii500 acoustic imager. It locates leaks and shows a LeakQ score (1 to 10), a level in dB and the distance, but no flow rate.
- With no suitable flow meter, the user built a calibration bench: compressed air network, valve, regulator, pressure gauge (upstream pressure), constant-pressure hose, calibrated nozzle in choked flow, filmed by the camera. Above the critical pressure ratio (p0/patm > 1.89) the mass flow depends only on upstream conditions: ṁ = Cd A p0 Ψ / √(R T0), Ψ ≈ 0.685 for air. T0 taken as ambient temperature (a rotameter purchase was already planned). The standard ISO 9300 was not accessible. Cd from Ward-Smith 1979.
- Output: two calibration laws, flow = f(LeakQ) and flow = g(dB). Annual cost of a leak = flow (at 1 bar, the same volume the compressors draw in) × 8,760 h (network pressurised all year, site information) × specific energy in kWh/m³ (2021 site energy audit, internal) × kWh price.
- Deliverable: a web app that reads the camera photos, extracts the score, dB and distance, estimates the flow rate and annual cost of each leak, ranks them, flags readings outside the calibrated range, and produces a report.
- Limit: field leaks were smaller than the bench range, so their flow rates were extrapolated. The site bought a rotameter to calibrate at low flow rates. A colleague continues the calibration after the internship.
- Lesson (removed from the slides, usable orally): choked flow is a simple way to get a reference gas flow rate.

### Overall
- Skills shown on slide 8: processing large datasets (Python), designing a test bench, developing a tool for the site.
- Another lesson the user wanted to keep in mind: most of the work in estimating a saving is modelling the current system.
- Talk: 7 minutes, target 6:45. The user once timed 7:30 and cut the notes. They now speak freely rather than reading the script.
- Likely jury questions: what the pressure cascade is (R1), how the eco-mode energy was computed (R2), the Eurovent method and the ×3 threshold (R3), the choked-flow formula and its validity (R4), the heat recovery, why the amounts are not shown, and "M1 internship" vs the M2 programme on the title slide.

## 2. Standing instructions from the user

- Send the HTML after every change (SendUserFile), then commit and push.
- Answer in the language the user writes in (recently English; the deck work began in French).
- Never use the em dash (U+2014) anywhere (slides, notes, files, replies).
- Ask before any content change the user did not request: they want exact control of the wording. Flag problems separately, labelled by severity (fatal / material / nitpick).
- Slides: cold, professional tone, no "je"/"I" on slides. First person is fine in speaker notes.
- Short plain sentences. Avoid ";" and chains of "," and ":".
- No non-public numbers on slides (energy amounts, savings, leak campaign figures stay internal).
- Never disclose the direction of the pressure cascade between the weighing booth and the room (no airflow arrows, no "dépression"/"surpression" for the booth).
- R1 keeps its generic hospital example (rooms and a corridor at higher pressure).
- Do not add T0 to the R4 equation slide (rejected by the user).
- No background dot grid (removed at the user's request, it looked bad in the PDF).
- Talk is 7 min, target 6:45 or less. The user said they no longer follow the scripted notes closely.

## 3. Repo layout

| Path | Content |
|---|---|
| `deck/index.html` | French deck (single file, 1920x1080 stage, notes in `<template class="notes" data-time>`) |
| `deck/index.pdf`, `deck/Soutenance_Adamed.pptx` | French deliverables |
| `deck-en/index.html`, `deck-en/index.pdf`, `deck-en/Defence_Adamed_EN.pptx` | English deck and deliverables |
| `*/deck-build.json` | figures (3 schematics), equations (4), language, talk_minutes 7, deliver.min_review_score 7 |
| `*/deck-theme.json` | colours (background #F3F1EA, ink #14202B, accent #0E8A7E, muted #56616B, grid #D6D3C8), fonts Instrument Sans 600/700 |
| `*/specs/*.json` | schematic specs: `ahu_booth` (slide 3), `leak_bench` (slide 5), `cascade` (R1) |
| `*/figures/filter_dp.inline.svg` | slide 4 chart, hand-edited, no spec: edit this file AND its inline copy in index.html together |
| `*/sources.json` | sources, claims, image credits used by deck-review |
| `deck-en/review.md` | last English review report |
| `image-prompts.md` | Nano Banana 3 prompts for the AI illustrations of slides 3 and 5 |
| `tools/setup_build.sh` | prepares a fresh container (deps, fonts, skill links) |
| `tools/make_pptx.py` | PDF to PPTX (one 4K image per slide + speaker notes) |

Gitignored, so lost in a new container: `*/assets/fonts/`, `*/.deck-build/` (build state, QA, review), `*/qa/`.

## 4. Build and delivery in a fresh container

```bash
cd /home/user/Adamed-diapo
source tools/setup_build.sh            # installs deps, rebuilds the fonts, sets DECK_SKILLS_DIR
cd deck-en                             # or deck
python3 $DECK_SKILLS_DIR/deck-build/scripts/deck_build.py .            # build + QA
python3 $DECK_SKILLS_DIR/deck-review/scripts/pack.py .                 # review pack
# then an independent general-purpose subagent: "Review the slide deck in <deck>/ following
# $DECK_SKILLS_DIR/deck-review/references/reviewer-brief.md. Work only from .deck-build/review/pack.json,
# the screenshots in .deck-build/review/slides/ and the sources it cites. Write draft.json with
# "reviewer": "subagent" and run finalize.py." (about 5 to 8 min)
python3 $DECK_SKILLS_DIR/deck-build/scripts/deck_build.py --deliver .  # fonts, offline QA, index.pdf
python3 ../tools/make_pptx.py index.html index.pdf <name>.pptx
```

Notes:
- Delivery needs a review of the current build hash (score 7 or more, no failed source check). The review lives in `.deck-build/`, so a new container needs a new review before `--deliver`.
- A plain build after a delivery rewrites the embedded fallback font subsets in index.html. If nothing else changed, `git checkout` the file to keep the delivered version.
- If deck-build says a slot "was edited after the last build", the change was intended: rerun with `--keep slot:<path>`.
- Any pending entry in `asset-requests.json` blocks `--deliver`. Create asset requests only when the image is in hand.
- QA lessons: the deck font lacks "ṁ" and "²" (use `<span class="mdot">m</span>` and `<sup>2</sup>`); R4 uses class `eq-tall`; HTML text placed over a figure fails QA (put labels in the schematic spec instead); longer English labels may need a grid-line gap widened in the filter chart.

## 5. Slide content (both decks)

1. Title. Tag "STAGE M1 / ADAMED PHARMA", site photo (credit Biuro Prasowe ALSTAL Grupa Budowlana, via Adamed Pharma), logos, title block (Author, Programme M2, Site, Year 2026).
2. Context. Title "Modifier une installation GMP impose un contrôle des changements". Left: over 3 billion tablets per year, over 8 million per day (source pracuj.pl). Right: "STAGE / 3 / sujets traités".
3. Eco mode. Title "Réduction de débit hors utilisation des cabines de pesée". Schematic AHU + booth, cascade shown as a black double arrow with no direction, BMS (GTB) definition in grey. Method in 4 steps (3 million rows of BMS data per component, Python and Excel, annual energy, reduced-airflow scenario). Result: the gain justifies modifying the pressure cascade control (the modification is decided).
4. Filters. Eurovent 4/24 average pressure drop, threshold 3x initial, Excel comparison tool, pilot trial.
5. Leak bench. Title "Estimation du coût annuel d'une seule fuite". Choked nozzle bench filmed by the acoustic camera, two calibration laws (flow = f(LeakQ), flow = f(dB)), annual cost = flow x 8,760 h x specific energy (2021 audit) x kWh price.
6. App. Mock-up of a report sheet; result: leaks ranked, field flows extrapolated, rotameter bought.
7. Deliverables. Three cards: eco mode (modification of the pressure cascade control), filter comparison tool (pilot trial proposed), bench and app (rotameter bought, calibration in progress).
8. Summary. Skills only (the "lessons learned" column was removed by the user).
9. References (7), including EudraLex Annex 15 §11.
R1 cascade principle (hospital example), R2 eco-mode energy equation, R3 Eurovent equations, R4 choked-nozzle equation with units.

## 6. Open points (not done, waiting for the user)

Review fixes proposed, not applied (would apply to both decks, then re-review and re-export):
1. Slide 6: "The tool located and ranked the leaks". The camera locates; the app ranks. Proposed: "The camera located the leaks and the app ranked them by estimated cost."
2. Slide 7: title says "three decisions" but card 02 is "Pilot trial proposed". Proposed: "Three deliverables and their follow-up".
3. Slide 4: the x3 threshold is an assumption from EN 13053 taken by Eurovent 4/24, not a Eurovent rule. Proposed: "Replacement threshold assumed at 3 times the initial pressure drop (EN 13053, used by Eurovent 4/24)."

Raised earlier, never answered:
- Title slide says "STAGE M1" while the programme says M2. Fine if it is the M1 internship presented in M2, but prepare one sentence.
- Slide 2 title (change control) is not illustrated on the slide itself.
- The 8,760 h figure is attached to the Ward-Smith/Fluke citation on slide 5; it is site information (source `site_air`).
- Unverifiable sources: pracuj.pl (403), 8,760 h and 2021 audit (internal), Ward-Smith (paywalled).

## 7. In progress: AI illustrations (Nano Banana 3)

The user is replacing two schematics with AI illustrations. Prompts, settings, reject lists and checklists are in `image-prompts.md`.

Slide 3 (`booth_ahu`, slot 1100x660, 16:9 then crop): prompt is at v3. First draft received (2000x1125 jpg) had: louvre not connected to the AHU, exhaust on another wall, AHU too simple, open booth. User decisions since:
- intake louvre on top, exhaust louvre directly below it, same wall, intake connected to the AHU by a short duct
- AHU detailed: damper, prefilter, bag filter, heat recovery coil, heating coil, cooling coil with drain pan, centrifugal fan in a scroll housing (the user wants centrifugal, not plug fan), belt drive
- glycol run-around heat recovery loop kept (user removed it from the schematic only for space): one coil in the AHU, one in a compact extract unit (filter, recovery coil, extract fan) below it, pipe loop with pump
- booth closed by a glass partition with a glass door
- extract fan is an assumption: confirm with the user
- no arrows or air streams, no gap under the door (cascade direction confidential)

Slide 5 (`bench_art`): only the bench row becomes an image, as a band of about 1680x330 at the top of the figure. The calibration chain below stays drawn. Generate at 21:9, 4K, equipment in the middle 45% of the height. A real photo of the bench would be better if the user has one and may show it.

When an image arrives (pasting it in the chat works; it is saved under the session's images folder):
1. Create the asset request (asset-requests skill, `assets.py request`), then `assets.py intake --checklist-confirmed`, in both decks.
2. Match the image background to #F3F1EA.
3. Make it a hybrid figure in technical-schematics-max: `image` element plus labels, the eco-mode marker and the cascade double arrow as real elements, in each deck's language. Slide 3 also needs a "glycol heat recovery" label.
4. Put the heat recovery back into slide 3's alt text and speaker notes (FR and EN).
5. Rebuild, check screenshots, re-review, re-deliver both decks, regenerate both PPTX.
