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

Version 3, after the first draft:
- the outdoor air louvre is connected straight to the unit
- the exhaust leaves through a louvre directly below the intake
- the air handling unit is detailed section by section, with a centrifugal fan in a scroll housing
- the glycol heat recovery loop is back: one coil in the air handling unit, one in a compact extract unit below it
- the booth is closed by a glass partition with a glass door

### Edit prompt (in the same Gemini chat as the first draft, keeps its style)

If one edit doesn't get everything right, do it in two passes: points 1, 2 and 5 first (the layout), then points 3 and 4 (the equipment).

```
Edit this illustration. Keep the style, colours, line weight, camera angle and the inside of the weighing booth (bench, balance, containers) exactly the same. Make these changes:
1. Outside wall: use one single wall section on the left with two louvres stacked vertically, the outdoor air intake louvre at the top and the exhaust louvre directly below it. Remove the second wall at the lower left.
2. Connect the upper louvre to the inlet end of the air handling unit with a short straight duct, so outdoor air goes straight from the louvre into the unit.
3. Route the exhaust duct from the lower left side of the booth along the floor to a compact extract unit standing next to the wall, below the air handling unit. The extract unit contains, in airflow order, a filter section, a heat recovery coil and an extract fan, and discharges into the lower louvre. Connect the heat recovery coil of the extract unit to the heat recovery coil of the air handling unit with a closed loop of two pipes running vertically between the two units, with a small circulation pump on one pipe.
4. Make the air handling unit more detailed and technically correct. Its sections, in airflow order from the intake: a motorised inlet damper with parallel blades and an actuator, a panel prefilter, a bag filter with deep pockets, the heat recovery coil, a heating coil, a cooling coil with a condensate drain pan underneath and a drain pipe with a trap, then a centrifugal fan in a scroll housing driven by an electric motor through a belt drive. The scroll outlet discharges through the end panel into the teal supply duct through a short flexible connector. Each coil has two water pipes leaving the casing, with a control valve on the heating and cooling coil pipes. The casing has hinged access doors with handles on the filter, coil and fan sections, and stands on a base frame.
5. Close the front of the weighing booth with a full-height clear glass partition with a glass door, drawn as thin outlines with a very light tint so the bench and the balance stay fully visible. Remove the loose floor rail in front of the booth.
No text, numbers, labels, arrows, airflow lines, smoke or logos. Keep plain empty background to the right of the booth.
```

### Full prompt (to regenerate from scratch)

```
A clean flat isometric technical illustration of a pharmaceutical weighing booth supplied by a once-through air handling unit with a glycol run-around heat recovery loop, drawn as a cutaway so the inside of the equipment is visible. Layout on a wide canvas, read from left to right.
On the far left, one section of outside wall with two louvres stacked vertically: the outdoor air intake louvre at the top, the exhaust louvre directly below it.
The upper louvre connects through a short straight duct to the inlet end of a rectangular modular air handling unit standing on a base frame in the upper left. The unit's side panel is cut away to show its sections, in airflow order: a motorised inlet damper with parallel blades and an actuator, a panel prefilter, a bag filter with deep pockets, a heat recovery coil, a heating coil, a cooling coil with a condensate drain pan underneath and a drain pipe with a trap, then a centrifugal fan in a scroll housing driven by an electric motor through a belt drive. Each coil has two water pipes leaving the casing, with a control valve on the heating and cooling coil pipes. The casing has hinged access doors with handles on the filter, coil and fan sections.
The fan's scroll outlet discharges through the end panel, through a short flexible connector, into a rectangular supply duct that runs to the right, then turns down and connects to the top of the booth.
In the lower middle, the weighing booth: a stainless steel enclosure with a perforated ceiling diffuser panel, its front closed by a full-height clear glass partition with a glass door, drawn as thin outlines with a very light tint so the inside stays fully visible. Inside, a stainless steel bench with a laboratory analytical balance and two or three small containers.
From the lower left side of the booth, an exhaust duct runs left along the floor to a compact extract unit standing next to the wall, below the air handling unit. The extract unit contains, in airflow order, a filter section, a heat recovery coil and an extract fan, and discharges into the lower louvre. The two heat recovery coils are connected by a closed loop of two pipes running vertically between the two units, with a small circulation pump on one pipe. There is no duct returning from the booth to the air handling unit: the air is used once, then exhausted.
Leave plain empty background to the right of the booth (about one fifth of the image width) and above the air handling unit. Everything stands on one simple floor line. No other walls, no furniture, no people.
Style: clean flat isometric technical illustration, like a figure in a modern engineering textbook. Thin, even dark outlines (#14202B). Flat fills, no gradients, no textures, no shadows except a very light flat floor shadow. Warm light beige background #F3F1EA filling the whole image edge to edge. Metal parts in light and mid greys (#D6D3C8, #56616B), dark details in #14202B. Use the teal #0E8A7E only on the supply duct.
Aspect ratio 16:9, 2K or 4K, with all equipment inside the central 90% of the width.
No text, letters, numbers, labels, arrows, logos, watermarks or border anywhere in the image. No airflow arrows, air streams, smoke, mist or coloured air. No pressure gauges or screens.
```

### Avoid (add as a last sentence if needed)

```
Do not include: text, letters, numbers, labels, arrows, airflow lines, smoke, mist, people, logos, brand names, pressure gauges, screens, a return duct from the booth to the air handling unit, an open-fronted booth, a fume hood sash, a glovebox, photographic rendering.
```

### Reject an output that shows
- any arrow, air stream, smoke, gap under the door or colour gradient showing which way air moves between the booth and the room (the direction of the cascade must stay confidential)
- an intake louvre not connected to the air handling unit, or an exhaust louvre anywhere but directly below the intake
- AHU sections in the wrong order, coils without pipes, a drain pan missing under the cooling coil
- a fan outlet that doesn't line up with the supply duct
- heat recovery coils that are not connected to each other by the pipe loop, or a loop with no pump
- a duct returning from the booth to the air handling unit (the booth runs on outdoor air only, with no recirculation)
- an open-fronted booth, a fume hood sash, a glovebox or an isolator
- people, logos, the Adamed name, or any text or numbers

### Tick before sending
- [ ] one wall, intake louvre on top, exhaust louvre directly below
- [ ] the intake louvre is connected to the air handling unit by a short duct
- [ ] the unit shows, in order: damper, prefilter, bag filter, heat recovery coil, heating coil, cooling coil with drain pan, centrifugal fan with motor
- [ ] the fan outlet lines up with the supply duct, and the duct connects to the top of the booth
- [ ] the booth is closed by a glass partition with a glass door, and the balance is visible through it
- [ ] the exhaust runs from the booth to the extract unit (filter, recovery coil, fan) and out through the lower louvre
- [ ] the two recovery coils are joined by a pipe loop with a pump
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
