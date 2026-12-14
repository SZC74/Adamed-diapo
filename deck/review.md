# Deck review: 7.8 / 10

Reviewer: subagent
Build: `48b29e9634a2adc7` · 2026-12-14T19:36:09

Strength: the main slides keep a clear QUESTION / MÉTHODE / RÉSULTAT pattern, and every public formula and constant checks out against its source, both Eurovent 4/24 equations, η = 0,5, and the choked-flow relations with Ψ ≈ 0,685, 1,89 and R = 287. Limits are stated honestly (profils illustratifs, maquette, débit extrapolé). Main weaknesses: slide 2's title (change control) isn't shown in its body, slide 7 calls a proposal a 'décision', and the results on slides 3 and 6 are bare assertions without the slide saying the figures are confidential. Two public sources could not be opened (pracuj.pl behind Cloudflare, Ward-Smith 1979 paywalled) and should get local copies.

| Gate | Count |
|---|---|
| failed source checks | 0 |
| unsourced numbers | 0 |
| images without credit/licence | 0 |
| image problems | 0 |

## Slides, lowest score first

### Slide 2: Modifier une installation GMP impose un contrôle des changements (7.2)

message 5, evidence 6, honesty 8, legibility 8, consistency 8, timing 8

- [medium] The title says 'Modifier une installation GMP impose un contrôle des changements', but nothing in the body shows or explains change control. The body only shows group size (3 milliards) and a bare '3 sujets traités'. The title's claim is only spoken (notes). **Fix:** Add a one-line box under the title: 'Contrôle des changements (EudraLex vol. 4, annexe 15, §11) : toute modification est documentée et son impact évalué avant d'être faite → chiffrer en touchant le moins possible.' Or retitle the slide to what it shows ('Adamed : plus de 3 milliards de comprimés par an ; 3 sujets d'économie d'énergie').
- [medium] The big '3 / sujets traités' doesn't name the three subjects, and the right half of the slide is empty. **Fix:** Under '3 sujets traités', list 'Mode éco des cabines de pesée · Filtres à faible perte de charge · Fuites d'air comprimé', in the order of the nav bar.
- [low] The slide cites Annex 15 (data-cite) but the visible source line names only pracodawcy.pracuj.pl. The pracuj page also could not be opened for this review (Cloudflare 403), and sources.json has no quote or local copy for the 3-milliards claim. **Fix:** Change the source line to 'Sources : Adamed Pharma, pracodawcy.pracuj.pl, consulté en octobre 2026 ; EudraLex vol. 4, annexe 15, §11'. Save a PDF/screenshot of the pracuj page to sources/ and add 'local' and 'quote' ("Każdego roku firma produkuje ponad 3 miliardy tabletek...") to sources.json.

### Slide 8: Bilan du stage (7.2)

message 5, evidence 5, honesty 9, legibility 9, consistency 7, timing 8

- [medium] 'Bilan du stage' lists three generic skills and no takeaway. This is the last slide the jury sees, and it doesn't say what the internship achieved or taught. 'Merci' is only in the notes. **Fix:** Pair each skill with its proof from the deck ('Traitement de 3 millions de lignes GTB (Python, Excel) → chiffrage du mode éco', 'Conception d'un banc d'étalonnage → lois débit = f(LeakQ), f(dB)', 'Application web → rapport de fuites repris par le site'). Add one line on what you learnt about working under GMP constraints, and a closing 'Merci de votre attention'.
- [low] 'Traitement de données volumineuses (Python)' drops the Excel mentioned on slide 3. **Fix:** Write '(Python et Excel)' to match slide 3.

### Slide 6: Application de traitement des relevés (7.3)

message 7, evidence 6, honesty 8, legibility 8, consistency 7, timing 8

- [low] The result says 'L'outil a repéré et classé les fuites', but the camera locates the leaks (slide 5 notes) and the app reads its photos. The slide also doesn't say why the flow was extrapolated. **Fix:** Write 'L'outil a chiffré et classé les fuites relevées à la caméra. Elles étaient plus faibles que la plage du banc : débit extrapolé, d'où l'achat d'un rotamètre.'
- [low] Unlike slides 3-5, this slide has no QUESTION line, and its title is a label. The 'P1' badge on the mock-up is not explained. **Fix:** Add 'QUESTION : Comment chiffrer des dizaines de relevés sans saisie manuelle ?' (or similar) to keep the pattern, and write 'P1 = priorité 1' next to the badge or remove it.
- [low] The title is a topic, not a message. **Fix:** Retitle with the claim, e.g. 'Une application chiffre chaque fuite à partir de la photo de la caméra'.

### Slide 7: Trois livrables, trois décisions pour le site (7.3)

message 7, evidence 6, honesty 6, legibility 9, consistency 8, timing 8

- [medium] The title says 'trois décisions pour le site', but card 02 says 'Essai pilote proposé', which is a proposal, and card 03 is an action in progress. The title overstates what was decided. The notes say 'Trois livrables et leur suite', which is accurate. **Fix:** Retitle 'Trois livrables et leur suite pour le site'. Or, if the filter trial was approved, change card 02 to 'Essai pilote validé'.
- [low] Card 01 says what will change ('Modification de la régulation...') but not its status, and doesn't link back to the change-control constraint from slide 2. **Fix:** Write 'Modification de la régulation des cascades de pression : décidée, en contrôle des changements' (or the actual status).
- [low] The bottom third of the slide is empty. **Fix:** Move the cards down to the vertical centre, or add one line under them linking each deliverable to its slide (Mode éco → 03, Filtres → 04, Fuites → 05-06).

### Slide 3: Réduction de débit hors utilisation des cabines de pesée (7.5)

message 8, evidence 6, honesty 7, legibility 8, consistency 8, timing 8

- [medium] The result 'Oui. Le gain justifie de modifier la régulation' has nothing visible behind it, and the slide doesn't say why. A jury can read the missing figure as missing evidence. The notes say 'Les montants restent internes au site', but only out loud. **Fix:** Add a small grey line under the RÉSULTAT bar: 'Montants confidentiels (internes au site) ; méthode détaillée en annexe R2.' This explains the gap without disclosing anything, and points to the backup slide.
- [low] '3 millions de lignes de données GTB par composant' reads as 3 million rows for each component, which may not be what is meant. **Fix:** Write either '3 millions de lignes de données GTB au total (batteries, ventilateur)' or '... pour chaque composant', whichever is true.
- [low] The schematic shows a double arrow 'cascade de pression' pointing out of the booth's open side, but the room it relates to is not labelled. The figure alt text says 'entre la cabine et la salle'. **Fix:** Add a 'salle' label right of the double arrow. Keep the double-headed arrow so the direction stays undisclosed.
- [low] The 'GTB : gestion technique du bâtiment' footnote sits under the schematic, far from the 'données GTB' step it explains. **Fix:** Move the GTB definition under the Méthode list, or expand it in place: '3 millions de lignes de données GTB (gestion technique du bâtiment)'.

### Slide 4: Filtres à faible perte de charge (7.7)

message 7, evidence 8, honesty 8, legibility 7, consistency 8, timing 8

- [medium] The label 'seuil candidat' sits on the y = 2 gridline and above its own dashed line (y = 1,8). The 'moyenne' labels sit below their lines. At real size, the candidate threshold can be read as 2. The candidate mean (1,0) also falls exactly on the y = 1 gridline, so it reads as the gridline. **Fix:** Put all four labels in the same place relative to their lines (e.g. just above, right-aligned). Move 'seuil candidat' between y = 1,8 and y = 2, away from the gridline. Thicken or recolour the candidate-mean dotted line so it doesn't merge with the y = 1 gridline.
- [low] Eurovent 4/24 states the saving only exists if the fans are speed-controlled to keep the airflow constant ('requires that the speed of the fan can be adjusted to supply a constant air volume flow rate'). The slide doesn't say this; only the notes do. **Fix:** Add to the Méthode box: 'Débit maintenu constant (ventilateurs à vitesse variable) : la perte de charge évitée est de l'électricité économisée.'
- [low] 'Seuil de changement à 3 fois la perte de charge à neuf, selon Eurovent 4/24'. The source gives x = 3 as an assumption taken from EN 13053, and the chart applies it to each filter, so the candidate is changed at 1,8 rather than 3. The slide says neither. The y-axis 'rapportée à l'état neuf' also means 'of the current filter'. **Fix:** Write 'Seuil de changement : 3 × la perte de charge à neuf de chaque filtre (hypothèse EN 13053 reprise par Eurovent 4/24)'. Relabel the y-axis 'Perte de charge / perte de charge à neuf du filtre actuel'.
- [low] The question is 'est-il rentable ?' but the result doesn't answer it directly. **Fix:** Phrase the result as the answer: 'Rentable si sa durée de vie dépasse un seuil calculé par un comparateur Excel ; un essai pilote mesurera la durée réelle.'

### Slide 5: Estimation du coût annuel d'une seule fuite (7.7)

message 8, evidence 7, honesty 7, legibility 9, consistency 7, timing 8

- [medium] The flow formula needs the upstream temperature T0 (annexe R4, and the notes say 'à partir de la pression et de la température amont'). The bench schematic shows a pressure gauge but no temperature measurement. The gauge also sits before the hose, while p0 is the pressure just upstream of the nozzle. **Fix:** Add a thermometer (or the label 'T0 : température de l'air mesurée') to the schematic. Add a small note: 'p0 = pression lue + p_atm ; perte de charge du tuyau négligée'.
- [low] 'Il se calcule facilement' is a value judgement. It doesn't say what the flow is calculated from, or that it is only valid above the critical ratio. **Fix:** Replace it with: 'Il se calcule à partir de p0 et T0 amont, si p0/p_atm > 1,89 (annexe R4).'
- [low] 'LeakQ' is not explained on the slide. The source defines it as Fluke's 1-10 severity index. **Fix:** Write 'score LeakQ (indice de 1 à 10) et dB' in the camera label.
- [low] The figure's data-cite (ward_smith_1979, fluke_ii500) covers '8 760 h', but sources.json attributes that number to site_air. **Fix:** Add site_air to the data-cite of the cost box, or put data-cite="site_air" on the '8 760 h' span.

### Slide 11: Mode éco : énergie annuelle pondérée par le temps de pesée (7.7)

message 8, evidence 6, honesty 8, legibility 8, consistency 7, timing 9

- [low] 'u : consigne ... en %', but P_batterie = u·P_max only works if u is a fraction. **Fix:** Write 'u : consigne de chaque batterie (0 à 1)' or 'P_batterie = (u/100)·P_max'.
- [low] The slide cites the 2021 audit (data-cite) but doesn't say what it provides. The legend gives the coil power model only; the fan's energy is not explained. E_plein and E_réduit should also be defined as 'if that mode ran all year', otherwise the τ weighting is ambiguous. **Fix:** Change the legend to 'E_plein, E_réduit : énergie annuelle si le régime était maintenu toute l'année', add one line on how the fan energy is obtained, and name what comes from the 2021 audit (e.g. 'facteurs énergétiques : audit 2021, interne').

### Slide 9: Références (8.0)

message 8, evidence 8, honesty 8, legibility 8, consistency 7, timing 9

- [low] Two sources used on the slides are missing from the list: Wikipedia 'Gas constant' (R = 287 J/(kg·K), annexe R4) and Eurovent 4/21 (η = 0,5, annexe R3). The site information behind 8 760 h is also missing. **Fix:** Add 'Wikipédia, Gas constant, consulté en octobre 2026' and 'Eurovent 4/21 (valeurs par défaut reprises par 4/24)'. Add 'Adamed Pharma, site de Pabianice : fonctionnement continu du réseau d'air comprimé (information du site)'.
- [low] The entries are formatted inconsistently. Fluke has no access date while the other web sources do. The Eurovent entry drops the document's own designation '4/24 – 2023'. The slides never point to the reference numbers. **Fix:** Add 'consulté en octobre 2026' to the Fluke entry. Write 'Eurovent 4/24 – 2023, ... First Edition (Update 1), 30 mai 2024'. Optionally add [n] markers on slides 2, 4, 5 and the annexes.

### Slide 13: Banc : débit d'une buse en écoulement critique (8.2)

message 9, evidence 7, honesty 8, legibility 8, consistency 8, timing 9

- [medium] C_d is the main uncertainty in the computed nozzle flow, but the slide gives neither its value nor the nozzle geometry that justifies it. Its source (Ward-Smith 1979) is paywalled and has no local copy, so it could not be checked. Expect a jury question. **Fix:** Add 'C_d = <valeur> pour une buse cylindrique à arête vive, L/D = <valeur> (Ward-Smith 1979, fig./tab. n)'. Put a PDF or the relevant page in sources/ and add 'local' to ward_smith_1979.
- [low] p0 must be absolute, but the bench gauge on slide 5 reads gauge pressure. The cited Wikipedia page also notes that thin-plate orifices never fully choke, which is a likely question and the reason a cylindrical nozzle is used. **Fix:** Add 'p0 = p_manomètre + p_atm' and the note 'buse cylindrique (une plaque mince ne s'amorce jamais complètement)'.

### Slide 1: Évaluation d'économies d'énergie sur un site pharmaceutique sous contrainte GMP (8.3)

message 9, evidence 8, honesty 8, legibility 9, consistency 7, timing 9

- [low] The kicker reads 'STAGE M1 / ADAMED PHARMA' but the info strip says 'Formation : M2 GDP, UGA' (and the notes say 'en M2'). A jury reading both may think one is a typo. **Fix:** Make the two agree on the slide, e.g. kicker 'STAGE DE M1 / ADAMED PHARMA' and strip 'Formation : M2 GDP, UGA (stage réalisé en M1)', or use the same level in both places.
- [low] The title slide names no supervisors. French internship defences usually show the company tutor and the academic tutor. **Fix:** Add one cell 'Tuteurs : <entreprise> / <UGA>' to the info strip, or remove the 'Année' cell to make room.

### Slide 10: L'air s'écoule de la pression haute vers la basse (8.5)

message 9, evidence 8, honesty 9, legibility 8, consistency 8, timing 9

- [low] The flow arrows are thin and their heads are small at real size. In a room, the direction is the whole point of this slide. **Fix:** Make the arrows about twice as thick and the heads larger.

### Slide 12: Filtres : perte de charge moyenne selon Eurovent 4/24 (8.8)

message 9, evidence 10, honesty 9, legibility 8, consistency 8, timing 9

- [low] The legend sets 'Δp0, Δpfinal' in italic math type while q_V, t, η and W use the text font. 'final' is italic in the legend but upright in the equation. **Fix:** Set all legend symbols in the same font as the rest, with upright 'final' as in the equation.

## Automatic checks

- [warning] slide -: timing: speaker-note times add up to 6.1 min for a 7-min talk

## Not verified (source unreachable)

- Slide 2: Le groupe Adamed produit plus de 3 milliards de comprimés par an (soit plus de 8 millions par jour) (adamed_pracuj)
- Slide 5: coût annuel = débit × 8 760 h (réseau sous pression) (site_air)
- Slide 5: énergie spécifique (audit 2021) (audit2021)
- Slide 13: C_d : coefficient de décharge, sans dimension (Ward-Smith 1979) (ward_smith_1979)
