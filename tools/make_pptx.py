import sys, re, glob, os, subprocess, tempfile, html
from pptx import Presentation
from pptx.util import Emu
deck, pdf, out = sys.argv[1], sys.argv[2], sys.argv[3]
h = open(deck, encoding='utf-8').read()
secs = re.findall(r'<section class="slide[\s\S]*?</section>', h)
notes = []
for s in secs:
    m = re.search(r'<template class="notes"[^>]*>([\s\S]*?)</template>', s)
    notes.append(html.unescape(re.sub(r'<[^>]+>', '', m.group(1))).strip() if m else '')
tmp = tempfile.mkdtemp()
subprocess.run(['pdftoppm', '-png', '-scale-to-x', '3840', '-scale-to-y', '2160', pdf, os.path.join(tmp, 'p')], check=True)
pngs = sorted(glob.glob(os.path.join(tmp, 'p-*.png')))
assert len(pngs) == len(secs), (len(pngs), len(secs))
prs = Presentation(); prs.slide_width = Emu(12192000); prs.slide_height = Emu(6858000)
for img, n in zip(pngs, notes):
    sl = prs.slides.add_slide(prs.slide_layouts[6])
    sl.shapes.add_picture(img, 0, 0, prs.slide_width, prs.slide_height)
    if n: sl.notes_slide.notes_text_frame.text = n
prs.save(out); print(out, len(pngs), 'slides,', sum(1 for n in notes if n), 'with notes')
