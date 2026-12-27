#!/usr/bin/env python3
"""Builds every Pocket Pie logo, app icon and store image.

    python3 -m venv /tmp/v && /tmp/v/bin/pip install Pillow
    CHROME=/path/to/chrome /tmp/v/bin/python store_assets/source/build.py

Screenshots use the captures in raw/ (see capture.sh). Sizes follow
Apple's screenshot specifications and Google Play's preview asset rules.
"""
import io
import json
import os
import pathlib
import subprocess
import tempfile

from PIL import Image, ImageDraw

import logo

SRC = pathlib.Path(__file__).resolve().parent
OUT = SRC.parent
ROOT = OUT.parent
RAW = SRC / "raw"
CHROME = os.environ.get(
    "CHROME", "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
)
NAME = "Pocket Pie"
TAGLINE = "Know where your money goes"

FONTS = "".join(
    f"@font-face{{font-family:Poppins;font-weight:{w};"
    f"src:url({(ROOT / 'assets/fonts' / f).as_uri()})}}"
    for w, f in ((400, "Poppins-Regular.ttf"), (500, "Poppins-Medium.ttf"), (600, "Poppins-SemiBold.ttf"))
)
INK_BG = (
    "background:radial-gradient(90% 60% at 95% 0,#6366f1bf,#6366f100),"
    "radial-gradient(80% 45% at 0 100%,#ec48994d,#ec489900),#111113;color:#fff"
)


def render(body: str, w: int, h: int, css: str = "") -> Image.Image:
    """Renders an HTML body at exactly w x h pixels."""
    with tempfile.TemporaryDirectory() as t:
        page, shot = pathlib.Path(t, "p.html"), pathlib.Path(t, "p.png")
        page.write_text(
            f"<!doctype html><meta charset=utf-8><style>{FONTS}*{{box-sizing:border-box}}"
            f"body{{margin:0;width:{w}px;height:{h}px;overflow:hidden;font-family:Poppins}}"
            f"svg{{display:block}}{css}</style>{body}"
        )
        subprocess.run(
            [CHROME, "--headless", "--hide-scrollbars", "--allow-file-access-from-files",
             "--default-background-color=00000000", "--force-device-scale-factor=1",
             "--virtual-time-budget=3000", f"--window-size={w},{h}",
             f"--screenshot={shot}", page.as_uri()],
            check=True, capture_output=True,
        )
        img = Image.open(io.BytesIO(shot.read_bytes())).convert("RGBA")
    assert img.size == (w, h), (img.size, w, h)
    return img


def save(img: Image.Image, path: pathlib.Path, alpha: bool = False) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    img.convert("RGBA" if alpha else "RGB").save(path, optimize=True)


def vector(svg: str, size: int) -> Image.Image:
    return render(svg.replace("<svg ", f'<svg width="{size}" height="{size}" ', 1), size, size)


def fit(img: Image.Image, size: int) -> Image.Image:
    return img.resize((size, size), Image.LANCZOS)


def logos() -> None:
    d = OUT / "logo"
    d.mkdir(exist_ok=True)
    for name, svg in logo.FILES.items():
        (d / name).write_text(svg + "\n")
    save(vector(logo.ICON, 1024), d / "icon-1024.png")
    for tone, mark, color in (("light", logo.DARK, logo.INK), ("dark", logo.WHITE, "#fff")):
        m = logo.svg(logo.DEFS + mark, logo.TIGHT)
        save(
            render(m.replace("<svg ", '<svg height="1024" width="748" ', 1), 748, 1024),
            d / f"mark-on-{tone}.png", alpha=True,
        )
        save(
            render(
                f'<div class=l>{m}<span>{NAME}</span></div>', 2100, 520,
                f".l{{display:flex;align-items:center;gap:72px;height:520px;padding:0 60px;color:{color};"
                "font-size:260px;font-weight:600;letter-spacing:-.03em;white-space:nowrap}"
                ".l svg{height:380px;width:278px;flex:none}",
            ),
            d / f"wordmark-on-{tone}.png", alpha=True,
        )


def app_icons() -> None:
    big = vector(logo.ICON, 1024)
    ios = ROOT / "ios/Runner/Assets.xcassets/AppIcon.appiconset"
    for i in json.loads((ios / "Contents.json").read_text())["images"]:
        px = round(float(i["size"].split("x")[0]) * int(i["scale"][0]))
        save(fit(big, px), ios / i["filename"])

    res = ROOT / "android/app/src/main/res"
    mask = Image.new("L", (1024, 1024))
    ImageDraw.Draw(mask).rounded_rectangle((0, 0, 1023, 1023), 225, fill=255)
    legacy = big.copy()
    legacy.putalpha(mask)
    layers = {
        "ic_launcher_foreground": vector(logo.FOREGROUND, 1024),
        "ic_launcher_background": vector(logo.BACKGROUND, 1024),
        "ic_launcher_monochrome": vector(logo.MONOCHROME, 1024),
    }
    note = vector(logo.NOTIFICATION, 1024)
    for dpi, k in (("mdpi", 1), ("hdpi", 1.5), ("xhdpi", 2), ("xxhdpi", 3), ("xxxhdpi", 4)):
        save(fit(legacy, int(48 * k)), res / f"mipmap-{dpi}/ic_launcher.png", alpha=True)
        for name, img in layers.items():
            save(fit(img, int(108 * k)), res / f"mipmap-{dpi}/{name}.png", alpha=True)
        save(fit(note, int(24 * k)), res / f"drawable-{dpi}/ic_notification.png", alpha=True)

    save(big, OUT / "app_store/app-icon-1024.png")
    save(fit(big, 512), OUT / "google_play/app-icon-512.png", alpha=True)


# Raw capture, headline, background.
SHOTS = (
    ("home", "See where your<br>money goes", INK_BG),
    ("add", "Add an expense<br>in seconds", "background:#eeeeff"),
    ("activity", "Every rupee,<br>easy to find", "background:#fde7f1"),
    ("sources", "Cash, bank and<br>wallet together", "background:#ddf6f2"),
    ("pin", "Works offline,<br>locked with a PIN", "background:#fdf1dc"),
    ("home_dark", "Easy on your<br>eyes at night", INK_BG),
)


def device(raw: pathlib.Path, width: float, radius: float) -> str:
    """A plain device frame, `width` px wide, around a capture."""
    b = width * 0.022
    # Captures leave out the iPhone's camera cutout.
    cutout = "<i></i>" if raw.parent.name == "iphone" else ""
    return (
        f'<div class=d style="width:{width}px;padding:{b}px;border-radius:{radius + b}px">'
        f'<img src="{raw.as_uri()}" style="width:100%;display:block;border-radius:{radius}px">{cutout}</div>'
    )


DEVICE_CSS = (
    ".d{container-type:inline-size;background:#0a0a0b;box-shadow:0 0 0 2px #3a3a42,0 16px 40px #10101833;flex:none;position:relative}"
    ".d i{position:absolute;left:50%;top:4.6cqw;width:21cqw;height:6.4cqw;"
    "transform:translateX(-50%);border-radius:9cqw;background:#000}"
)


def screenshots(kind: str, folder: str, w: int, h: int, radius: float) -> None:
    """Headline over the whole device, with the same gap above, between and
    below. `radius`: screen corner / screen width."""
    gap = w * 24 / 440  # 24 px on a 440 px wide phone
    font = min(w * 0.092, h * 0.052)
    head = 2 * 1.16 * font
    tall = h - 3 * gap - head
    for n, (name, text, bg) in enumerate(SHOTS, 1):
        raw = RAW / kind / f"{name}.png"
        rw, rh = Image.open(raw).size
        # The bezel is 2.2% of the width on each side (see device()).
        width = min(tall / (0.956 * rh / rw + 0.044), w - 2 * gap)
        img = render(
            f"<h1>{text}</h1>{device(raw, width, width * radius)}",
            w, h,
            f"body{{{bg};display:flex;flex-direction:column;align-items:center;"
            f"justify-content:center;gap:{gap}px}}h1{{margin:0;text-align:center;"
            f"font-size:{font}px;line-height:1.16;font-weight:600;letter-spacing:-.025em}}{DEVICE_CSS}",
        )
        save(img, OUT / folder / f"{n}-{name.replace('_', '-')}.png")


def feature_graphic() -> None:
    mark = logo.svg(logo.DEFS + logo.WHITE, logo.TIGHT)
    save(
        render(
            f"<div class=t>{mark}<h1>{NAME}</h1><p>{TAGLINE}</p></div>"
            f"<div class=p>{device(RAW / 'android' / 'home.png', 300, 30)}</div>",
            1024, 500,
            f"body{{{INK_BG};position:relative}}.t{{position:absolute;left:84px;top:84px}}"
            ".t svg{height:128px;width:94px}h1{margin:24px 0 0;font-size:76px;line-height:1.1;"
            "font-weight:600;letter-spacing:-.03em}p{margin:10px 0 0;font-size:29px;color:#d4d4da}"
            f".p{{position:absolute;right:96px;top:64px;transform:rotate(7deg)}}{DEVICE_CSS}",
        ),
        OUT / "google_play/feature-graphic-1024x500.png",
    )


if __name__ == "__main__":
    logos()
    app_icons()
    if (RAW / "android/home.png").exists():
        feature_graphic()
        screenshots("android", "google_play/phone-1080x1920", 1080, 1920, 0.075)
    if (RAW / "android_tablet/home.png").exists():
        screenshots("android_tablet", "google_play/tablet-1440x2560", 1440, 2560, 0.03)
    if (RAW / "iphone/home.png").exists():
        screenshots("iphone", "app_store/iphone-6.9in-1320x2868", 1320, 2868, 0.12)
        screenshots("iphone", "app_store/iphone-6.3in-1206x2622", 1206, 2622, 0.12)
    if (RAW / "ipad/home.png").exists():
        screenshots("ipad", "app_store/ipad-13in-2064x2752", 2064, 2752, 0.025)
