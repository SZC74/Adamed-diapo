# Deck review: 7.7 / 10

Reviewer: subagent
Build: `43855bb8585e6fa5` · 2026-12-13T20:15:55

The deck is honest and well structured: every method slide states question, method and result, the Eurovent 4/24, Annex 15 and choked-flow material matches the sources, all derived numbers on R4 recompute, and the confidential amounts are left out without pretending otherwise. Its weak points are wording that claims more than the slides show: 'three decisions' when one is a proposal, a 'calibrated' nozzle whose flow is in fact calculated, the constant-airflow condition behind the filter gain given only in the notes, and a change-control title that nothing on slide 2 supports.

| Gate | Count |
|---|---|
| failed source checks | 0 |
| unsourced numbers | 0 |
| images without credit/licence | 0 |
| image problems | 0 |

## Slides, lowest score first

### Slide 2: Modifying a GMP installation requires change control (7.2)

message 5, evidence 6, honesty 7, legibility 9, consistency 8, timing 8

- [medium] The title asserts that modifying a GMP installation requires change control, but the slide only shows company size (3 billion tablets) and '3 topics'. The Annex 15 citation is in data-cite but appears nowhere on the slide, so the title is supported only by the spoken notes. **Fix:** Add one line under the title or a third block: 'EU GMP Annex 15 §11: any planned change to equipment or premises is risk-assessed, approved and documented before it is made', with the source line 'EudraLex Vol. 4, Annex 15, §11.2-11.5 (2015)'.
- [low] The cited page pracodawcy.pracuj.pl returns HTTP 403 to automated access, so the '3 billion tablets per year' figure could not be checked against the cited source. Search snippets attribute 'over 3 billion tablets a year' to Adamed's own 2023-2024 corporate brochures. **Fix:** Save a dated PDF or screenshot of the pracuj page with the sentence in sources/ and add it as 'local' with a 'quote' in sources.json, or cite Adamed's corporate brochure instead.
- [low] '3 topics covered' does not name the topics; the audience has to infer them from the nav bar. **Fix:** Add a subline under 'topics covered': 'eco mode · filters · compressed-air leaks'.

### Slide 4: Low pressure drop filters (7.2)

message 6, evidence 7, honesty 7, legibility 7, consistency 8, timing 8

- [medium] Eurovent 4/24 says the saving exists only if fan speed is adjusted to keep airflow constant ('requires that the speed of the fan can be adjusted to supply a constant air volume flow rate'). The deck relies on this ('pressure drop avoided is electricity saved') but states it only in the notes. **Fix:** Add under Method: 'Valid because variable-speed fans keep the airflow constant (Eurovent 4/24, §1).'
- [low] 'Replacement threshold at 3 times the initial pressure drop, per Eurovent 4/24': the source presents x = 3 as an assumption taken 'after EN 13053' (Eq. 3a), and says the average 'can be estimated' with Eq. (3), while the slide says 'calculated'. **Fix:** Write 'Average pressure drop estimated with Eurovent 4/24 Eq. (3)' and 'Replacement threshold assumed at 3 × the initial pressure drop (EN 13053, as in Eurovent 4/24 Eq. 3a)'.
- [low] The title 'Low pressure drop filters' is a topic label; the slide's message (minimum service life for cost-effectiveness) is only in the Result box. **Fix:** Use an assertion title, e.g. 'A lower pressure drop filter pays off only above a minimum service life'.
- [low] The y-axis 'Pressure drop, relative to a new filter' is ambiguous because the candidate starts at 0.6. The 'current average' label sits below its own line, crowded between the candidate threshold (1.8) and the 'gain' arrow, so it can be read as belonging to the wrong line. **Fix:** Label the axis 'relative to a new current filter' and place 'current average' just above its dotted line, aligned with the other right-hand labels.

### Slide 6: Leak survey processing app (7.2)

message 7, evidence 6, honesty 7, legibility 7, consistency 8, timing 8

- [medium] 'The tool located and ranked the leaks' credits the app with locating leaks; the acoustic camera locates them and the app reads its photos. 'Their flow rate was extrapolated' does not say beyond what. **Fix:** Write 'Result: the camera located the leaks; the app ranked them by estimated cost. Field leaks were below the bench range, so flows were extrapolated, hence the purchase of a rotameter.'
- [low] In the PROCESSING chain the boxes are cramped: 'score and dB' touches its box edges and the arrows almost touch the boxes. **Fix:** Give the four boxes 12-16 px inner padding and widen the gaps for the arrows, or stack the chain in two rows.

### Slide 3: Reducing airflow when weighing booths are not in use (7.3)

message 8, evidence 5, honesty 7, legibility 8, consistency 8, timing 8

- [medium] 'Result: Yes. The gain justifies modifying the pressure cascade control' has nothing visible behind it, because the amounts are deliberately kept internal. The notes say so ('The amounts stay internal to the site') but the slide does not, so the jury may read the result as unsupported. **Fix:** Without giving any amount, add a small grey line under the Result: 'Amounts internal to the site', and, if true, who accepted the estimate (e.g. 'estimate accepted by site engineering; modification launched under change control').
- [low] The three blocks of the air handling unit (zigzag, slash, fan) and the exhaust box are unlabelled, so the audience cannot link them to the 'coils, fan' components used in R2. **Fix:** Label each block in the schematic (e.g. 'coil', 'filter', 'fan', and 'filter' on the exhaust), using the same names as R2.
- [low] 'pressure' and 'cascade' are set as two separate labels with a large gap, away from the double arrow they describe. **Fix:** Set 'pressure cascade' as one label with normal line spacing directly under the double arrow.

### Slide 5: Estimating the annual cost of a single leak (7.3)

message 8, evidence 7, honesty 6, legibility 8, consistency 7, timing 8

- [medium] 'calibrated nozzle': in English this means the nozzle's flow was calibrated against a reference, but the notes and R4 show the flow is calculated from upstream pressure and temperature with a literature Cd (Ward-Smith 1979). This is probably a translation of 'buse calibrée' (precision bore), and it overstates the bench's traceability, especially since slide 6 says a rotameter was bought to calibrate. **Fix:** Rename it to 'precision-bore nozzle (choked flow calculated)' or 'reference nozzle'. Use the same wording in the figure label.
- [low] 'Above the critical pressure, the flow depends only on upstream conditions. It is easy to calculate.' Choking depends on the pressure ratio, not on a pressure, and 'It is easy to calculate' is informal. **Fix:** Write 'When the upstream absolute pressure exceeds 1.89 × atmospheric pressure (choked flow, see R4), the flow depends only on upstream pressure and temperature.'
- [low] The 8,760 h and the specific energy come from internal site information and the 2021 audit, but the data-cite on this figure names Ward-Smith 1979 and the Fluke ii500, which contain neither. sources.claims attaches 8,760 h to site_air, which is not cited on the slide. **Fix:** Put data-cite="site_air,audit2021" on the cost box and keep ward_smith_1979 and fluke_ii500 on the bench part of the figure.

### Slide 7: Three deliverables, three decisions for the site (7.3)

message 7, evidence 7, honesty 6, legibility 9, consistency 7, timing 8

- [medium] The title says 'three decisions for the site', but card 02 reads 'Pilot trial proposed', which is a proposal. The notes say 'deliverables and their follow-up'. **Fix:** Retitle 'Three deliverables and their follow-up', or tag each card with its status ('decided', 'proposed', 'under way').

### Slide 8: Internship summary (7.5)

message 5, evidence 6, honesty 9, legibility 9, consistency 8, timing 8

- [low] The closing slide is a topic label ('Internship summary') followed by three generic skills; it leaves the jury with no takeaway about the work. **Fix:** Use an assertion title, e.g. 'Three savings made assessable without touching validated installations', and keep the skills list as a subline.
- [low] 'Processing large datasets (Python)' while slide 3 says 'Python and Excel'. **Fix:** Write 'Processing large datasets (Python, Excel)'.

### Slide 9: References (8.0)

message 8, evidence 8, honesty 8, legibility 8, consistency 7, timing 9

- [low] R4 cites Wikipedia 'Gas constant' (r_air) for R = 287 J/(kg·K), but it is missing from the list. **Fix:** Add 'Wikipedia, Gas constant, accessed October 2026.'
- [low] The Fluke URL in sources.json (…/sonic-industrial-imagers/fluke-ii500) returns 404, and the reference on the slide has no URL or access date. **Fix:** Change the URL to https://www.fluke.com/en-us/product/industrial-imaging/fluke-ii500 and add 'accessed October 2026'.

### Slide 11: Eco mode: annual energy weighted by weighing time (8.0)

message 8, evidence 7, honesty 8, legibility 9, consistency 7, timing 9

- [low] The slide carries a data-cite to the 2021 site energy audit, but nothing on it (BMS energy, production schedules, manufacturer ratings) comes from the audit, while slide 5 uses the audit without citing it. **Fix:** Remove audit2021 from this slide's data-cite (move it to slide 5), or name what R2 takes from the audit.

### Slide 13: Bench: mass flow through a choked nozzle (8.2)

message 8, evidence 8, honesty 9, legibility 8, consistency 7, timing 9

- [low] 'R = 8.314 J/(mol·K) / 0.02897 kg/mol = 287 J/(kg·K)' uses R for both the molar and the specific gas constant. **Fix:** Write 'R_air = R_u / M_air = 8.314 / 0.02897 = 287 J/(kg·K)' and use R_air in the equation.
- [low] Cd is attributed to Ward-Smith 1979 without a locator; the paper is paywalled and has no local copy, so the value used cannot be checked. **Fix:** Add the table or figure number (and the nozzle length-to-diameter ratio it applies to) as 'locator' in sources.json, and keep a local copy of that page in sources/.

### Slide 1: Assessing energy savings at a pharmaceutical site under GMP constraints (8.3)

message 8, evidence 8, honesty 9, legibility 9, consistency 7, timing 9

- [low] The kicker says 'M1 INTERNSHIP' while the Programme field says 'M2 Process Engineering, UGA' and the notes say 'an M2 student in Process Engineering for Energy'. A jury reading the slide may take this as a mismatch, and the programme name differs between the slide and the notes. **Fix:** Make the kicker and the Programme field agree, for example 'M1 INTERNSHIP' with 'Programme: Master Process Engineering for Energy, UGA', and use the same programme name in the notes.

### Slide 10: Air flows from high to low pressure (8.3)

message 8, evidence 8, honesty 9, legibility 9, consistency 7, timing 9

- [low] Pressure is written 'P atm' and 'P > P atm' without a subscript, while R4 writes p_atm with a subscript. **Fix:** Write P_atm with a subscript, using the same symbol case as R4.

### Slide 12: Filters: average pressure drop per Eurovent 4/24 (8.5)

message 8, evidence 9, honesty 9, legibility 8, consistency 8, timing 9

- [low] Eurovent 4/24 defines W as 'Yearly energy consumption [kWh]' and t as yearly operating time (default 6,000 h/a); the legend says 'W: energy (kWh)' and 't: operating time (h)'. **Fix:** Write 't: operating time per year (h/yr)' and 'W: yearly energy consumption (kWh/yr)'.
- [low] In the legend, 'Δp0, Δpfinal' is set in a different italic font from the other symbols. **Fix:** Set Δp₀ and Δp_final in the same face as q_V, t and η in the legend.

## Automatic checks

- [warning] slide -: timing: speaker-note times add up to 6.1 min for a 7-min talk

## Not verified (source unreachable)

- Slide 2: The Adamed group produces over 3 billion tablets per year (adamed_pracuj)
- Slide 2: over 8 million per day (adamed_pracuj)
- Slide 5: 8,760 h (network pressurised) (site_air)
- Slide 5: specific energy (2021 audit) (audit2021)
- Slide 13: Cd: discharge coefficient (Ward-Smith 1979) (ward_smith_1979)
