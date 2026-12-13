# Image prompts for Nano Banana 3 (slides 3 and 5)

One image per slide, used in both decks (FR and EN). The images contain no text. Labels, the eco-mode marker and the pressure-cascade double arrow are added afterwards in the deck, in each language, in the deck font.

When an image is ready, save it as:
- `deck/assets/incoming/booth_ahu.png` (slide 3)
- `deck/assets/incoming/bench_art.png` (slide 5)

Then tell me. I crop it to its slot, match the background to the slide, add the labels in both decks and rebuild.

## Settings

| | Slide 3 (booth) | Slide 5 (bench) |
|---|---|---|
| Final slot on the slide | 1100 × 660 px (5:3) | 1680 × 330 px (about 5:1), top band of the figure |
| Aspect ratio to choose | 16:9 | 21:9 (or 4:1 if offered) |
| Resolution | 2K or more | 4K (2K is too small after the crop) |
| What gets cropped | a little on the left and right | the top and bottom, so the equipment must sit in a middle band |

On slide 5, only the bench row is replaced. The calibration chain below it (flow rate at the nozzle, two calibration laws, annual cost) stays drawn as it is: it carries the information.

## Shared style (already included in both prompts)

Clean flat isometric technical illustration, like a figure in a modern engineering textbook. Thin, even dark outlines (#14202B). Flat fills, no gradients, no textures, no shadows except a very light flat floor shadow. Limited palette: warm light beige background #F3F1EA filling the whole image edge to edge, metal parts in light and mid greys (#D6D3C8, #56616B), dark details in #14202B, one teal accent #0E8A7E. No text, letters, numbers, labels, arrows, logos, watermarks or border anywhere.

---

## 1. Slide 3: weighing booth and air handling unit (`booth_ahu`)

### Full prompt

```
A clean flat isometric technical illustration of a pharmaceutical weighing booth supplied by an air handling unit, drawn as a cutaway so the inside of the equipment is visible. Layout on a wide canvas, read from left to right. In the upper left, a rectangular modular air handling unit on a low plinth, its side panel cut away to show three sections in a row: a pleated air filter, a finned heating and cooling coil, and a fan. At the far left, outdoor air enters the unit through a louvred grille in a short section of outside wall. From the right end of the unit, a rectangular supply duct runs to the right, then turns down and connects to the top of the booth. In the lower middle, the weighing booth: an open-fronted stainless steel enclosure with a perforated ceiling diffuser panel. Inside it, a stainless steel bench with a laboratory analytical balance and two or three small containers. From the lower left side of the booth, an exhaust duct runs left along the floor, through a small filter box, and leaves the building through a second louvred grille at the lower left. There is no duct returning from the booth to the air handling unit: the air is used once, then exhausted. Leave plain empty background to the right of the booth (about one fifth of the image width), above the air handling unit, and in the bottom left corner. Everything stands on one simple floor line. No other walls, no furniture, no people.
Style: clean flat isometric technical illustration, like a figure in a modern engineering textbook. Thin, even dark outlines (#14202B). Flat fills, no gradients, no textures, no shadows except a very light flat floor shadow. Warm light beige background #F3F1EA filling the whole image edge to edge. Metal parts in light and mid greys (#D6D3C8, #56616B), dark details in #14202B. Use the teal #0E8A7E only on the supply duct.
Aspect ratio 16:9, with all equipment inside the central 90% of the width.
No text, letters, numbers, labels, arrows, logos, watermarks or border anywhere in the image. No airflow arrows, air streams, smoke, mist or coloured air. No pressure gauges or screens.
```

### Short prompt

```
Flat isometric cutaway illustration: air handling unit (filter, coil, fan) upper left, outdoor air in through a wall louvre at far left, supply duct to the top of an open-front stainless steel pharmaceutical weighing booth with a balance on a bench, exhaust duct from the booth through a filter box out through a lower-left louvre, no return duct. Empty background right of the booth. Thin dark outlines, flat fills, beige background #F3F1EA, greys, teal #0E8A7E on the supply duct only. 16:9. No text, numbers, arrows, airflow, logos or people.
```

### Avoid (the Gemini app has no negative-prompt field: add this as a last sentence if needed)

```
Do not include: text, letters, numbers, labels, arrows, airflow lines, smoke, mist, people, logos, brand names, pressure gauges, screens, a return duct from the booth to the air handling unit, a fume hood sash, a glovebox, photographic rendering.
```

### Reject an output that shows
- any arrow, air stream, smoke or colour gradient showing which way air moves between the booth and the room (the direction of the cascade must stay confidential)
- a duct returning from the booth to the air handling unit (the booth runs on outdoor air only, with no recirculation)
- a booth that looks like a fume hood with a glass sash, a glovebox or an isolator
- a fan unit on top of the booth instead of the supply duct
- people, logos, the Adamed name, or any text or numbers

### Tick before sending
- [ ] outdoor air enters the air handling unit through a wall louvre
- [ ] the air handling unit shows filter, coil and fan sections
- [ ] the supply duct connects to the top of the booth
- [ ] the booth contains a bench with a balance
- [ ] the exhaust leaves the booth through a filter box and goes outside
- [ ] no return duct, no airflow arrows, no text or numbers
- [ ] empty background to the right of the booth (the cascade double arrow goes there)

---

## 2. Slide 5: leak calibration bench (`bench_art`)

### Full prompt

```
A clean flat isometric technical illustration of a compressed-air leak calibration bench, laid out as one horizontal row of equipment across a very wide canvas, read from left to right. From the left edge: a compressed air pipe coming out of a short section of wall, a quarter-turn ball valve, a pressure regulator with a round adjustment knob, a round pressure gauge with a blank dial and a single needle, then a flexible black hose that sags slightly and ends in a small cylindrical metal nozzle held horizontally in a laboratory clamp on a small stand. From the nozzle tip, a very faint, narrow, translucent teal cone shows the escaping air jet, pointing right. On the right, facing the nozzle from about one metre away, a generic handheld acoustic imaging camera on a small tripod: a rugged tablet-sized device whose front face carries a circular array of many small microphone holes around a small central camera lens. All equipment stands on one long tabletop line. The equipment must stay inside the middle 45% of the image height: keep plain empty background above and below the row, and some space between the components.
Style: clean flat isometric technical illustration, like a figure in a modern engineering textbook. Thin, even dark outlines (#14202B). Flat fills, no gradients, no textures, no shadows except a very light flat floor shadow. Warm light beige background #F3F1EA filling the whole image edge to edge. Metal parts in light and mid greys (#D6D3C8, #56616B), dark details in #14202B. Use the teal #0E8A7E only on the air jet.
Aspect ratio 21:9.
No text, letters, numbers, labels, arrows, logos, watermarks or border anywhere in the image. The gauge dial has no numbers or marks. The camera has no brand, logo or text on it.
```

### Short prompt

```
Flat isometric illustration, one horizontal row left to right: compressed air pipe from a wall, ball valve, pressure regulator, round pressure gauge with blank dial, sagging hose, small cylindrical metal nozzle in a lab clamp, faint narrow teal air jet, generic handheld acoustic imaging camera (circular microphone array on the front) on a tripod facing the nozzle. Row in the middle 45% of the height, empty background above and below. Thin dark outlines, flat fills, beige background #F3F1EA, greys, teal #0E8A7E on the jet only. 21:9. No text, numbers, arrows or logos.
```

### Avoid

```
Do not include: text, letters, numbers, labels, arrows, logos, brand names, yellow branded devices, numbers on the gauge, a spray gun, an airbrush, a garden hose nozzle, a white cloud, steam or water spray, a thermal camera, a regular photo camera, people, photographic rendering.
```

### Reject an output that shows
- the components in another order (it must be: pipe, valve, regulator, gauge, hose, nozzle, jet, camera)
- pipes or the hose not actually connected, or floating parts
- the nozzle drawn as a spray gun, an airbrush or a garden hose nozzle
- the jet drawn as a white cloud, steam or water spray (compressed air is invisible: a faint cone or nothing)
- a camera that looks like a photo camera or a thermal camera with one big lens
- anything that looks like a real brand (for example a yellow Fluke-style body), or any text or numbers

### Tick before sending
- [ ] the order is pipe, valve, regulator, gauge, hose, nozzle, jet, camera
- [ ] everything is connected
- [ ] the nozzle is a small cylinder held in a clamp
- [ ] the camera has a microphone array on the front and faces the nozzle
- [ ] the row sits in the middle band with empty background above and below
- [ ] no text, numbers, arrows or logos

---

## Fixes to ask for in the same chat (Nano Banana 3 edits one object and keeps the rest)

- `Remove all text, numbers and logos. Keep everything else exactly the same.`
- `Make the background one flat uniform colour #F3F1EA, edge to edge. Keep everything else the same.`
- `Remove the arrows and air streams. Keep everything else the same.`
- `Move the acoustic camera further to the right and leave more space between the nozzle and the camera. Keep everything else the same.`
- `Make the outlines thinner and remove the shading. Keep everything else the same.`
