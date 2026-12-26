"""Regenerate every Hutatsu launcher/brand icon from the official torii mark.

Official mark (owner-picked): vermilion torii gate forming an H, white play
triangle in the middle, on cream. Run: python3 tool/gen_torii_icons.py
"""
from PIL import Image, ImageDraw
import os, glob

R = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CREAM = (247, 239, 224, 255)
VERM = (227, 66, 52, 255)
INK = (20, 16, 18, 255)
WHITE = (255, 255, 255, 255)


def draw(size, bg=CREAM, fg=VERM, play=WHITE, pad=0.14, transparent=False):
    S = 2048
    im = Image.new("RGBA", (S, S), (0, 0, 0, 0) if transparent else bg)
    d = ImageDraw.Draw(im)
    m = S * pad
    w = S - 2 * m
    pts = []
    for i in range(41):  # curved top beam (kasagi)
        x = m + w * i / 40
        t = (i / 40 - 0.5) * 2
        pts.append((x, m + w * 0.02 + w * 0.055 * t * t))
    for i in range(40, -1, -1):
        x = m + w * i / 40
        t = (i / 40 - 0.5) * 2
        pts.append((x, m + w * 0.16 + w * 0.02 * t * t))
    d.polygon(pts, fill=fg)
    pw = w * 0.13
    for cx in (m + w * 0.20, m + w * 0.80):  # pillars (hashira) -> the H
        d.rectangle([cx - pw / 2, m + w * 0.14, cx + pw / 2, m + w * 0.98], fill=fg)
    d.rectangle([m + w * 0.20, m + w * 0.30, m + w * 0.80, m + w * 0.40], fill=fg)
    cx, cy, r = m + w * 0.5, m + w * 0.62, w * 0.13  # white play
    d.polygon([(cx - r * 0.75, cy - r), (cx - r * 0.75, cy + r), (cx + r * 1.05, cy)], fill=play)
    return im.resize((size, size), Image.LANCZOS)


def save(im, path):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    im.save(path)


save(draw(1024), f"{R}/assets/brand/hutatsu-mark-1024.png")
save(draw(512), f"{R}/assets/brand/hutatsu-mark-512.png")
save(draw(1024, bg=INK, play=CREAM), f"{R}/assets/brand/hutatsu-mark-1024-black.png")
save(draw(1024), f"{R}/assets/brand/hutatsu-logo-for-light.png")
save(draw(1024, bg=INK, play=CREAM), f"{R}/assets/brand/hutatsu-logo-for-dark.png")
save(draw(512), f"{R}/assets/icon/app_icon.png")
save(draw(512, transparent=True), f"{R}/assets/icon/logo_mark.png")
save(draw(512), f"{R}/assets/icon/preview_torii.png")
save(draw(512), f"{R}/assets/icon/preview_crescent.png")
save(draw(512, bg=INK, play=CREAM), f"{R}/assets/icon/preview_default.png")
save(draw(512, bg=VERM, fg=CREAM, play=VERM), f"{R}/assets/icon/preview_classic.png")

for name, scale in {"mdpi": 1, "hdpi": 1.5, "xhdpi": 2, "xxhdpi": 3, "xxxhdpi": 4}.items():
    for base in (f"{R}/android/app/src/main/res", f"{R}/assets/brand/icons/android"):
        d = f"{base}/mipmap-{name}"
        save(draw(int(48 * scale)), f"{d}/ic_launcher.png")
        save(draw(int(48 * scale)), f"{d}/ic_launcher_torii.png")
        save(draw(int(48 * scale)), f"{d}/ic_launcher_crescent.png")
        save(draw(int(48 * scale), bg=INK, play=CREAM), f"{d}/ic_launcher_classic.png")
        for fg in ("ic_launcher_fg", "ic_launcher_torii_fg",
                   "ic_launcher_crescent_fg", "ic_launcher_classic_fg"):
            save(draw(int(108 * scale), transparent=True, pad=0.22), f"{d}/{fg}.png")

for pattern in (f"{R}/ios/Runner/Assets.xcassets/AppIcon.appiconset/*.png",
                f"{R}/assets/brand/icons/ios/AppIcon.appiconset/*.png",
                f"{R}/tvos/Runner/Assets.xcassets/**/*.png"):
    for p in glob.glob(pattern, recursive=True):
        with Image.open(p) as old:
            w, h = old.size
        if w == h and w >= 20:
            draw(w).save(p)
print("torii icons regenerated")
