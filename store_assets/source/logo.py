"""The Pocket Pie mark: a P whose bowl is a pie chart with one slice out.

Writes the logo SVGs. build.py turns them into every PNG size.
"""
import math

INK, INDIGO, PINK = "#111113", "#6366F1", "#EC4899"
CX, CY, RO, RI = 500, 414, 232, 104  # bowl centre, outer and inner radius
BAR, FOOT, POP = RO - RI, 760, 20  # stem width, stem end, slice offset

DEFS = f"""<defs>
<linearGradient id="slice" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#A5B4FC"/><stop offset="1" stop-color="#F472B6"/></linearGradient>
<linearGradient id="slicedark" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="{INDIGO}"/><stop offset="1" stop-color="{PINK}"/></linearGradient>
<radialGradient id="glow" cx=".95" cy="0" r=".95"><stop offset="0" stop-color="{INDIGO}" stop-opacity=".8"/><stop offset="1" stop-color="{INDIGO}" stop-opacity="0"/></radialGradient>
<radialGradient id="glow2" cx="0" cy="1" r=".65"><stop offset="0" stop-color="{PINK}" stop-opacity=".3"/><stop offset="1" stop-color="{PINK}" stop-opacity="0"/></radialGradient>
</defs>"""
BG = "".join(
    f'<rect width="1024" height="1024" fill="{f}"/>'
    for f in (INK, "url(#glow)", "url(#glow2)")
)


def mark(body: str, slice_: str) -> str:
    left = CX - RO
    p = (
        f"M{CX} {CY - RO}A{RO} {RO} 0 0 0 {left} {CY}V{FOOT}"
        f"a{BAR / 2} {BAR / 2} 0 0 0 {BAR} 0"
        # Where the stem's right edge meets the bowl's outer edge.
        f"V{CY + math.sqrt(RO**2 - (RO - BAR)**2):.2f}"
        f"A{RO} {RO} 0 0 0 {CX + RO} {CY}H{CX + RI}A{RI} {RI} 0 1 1 {CX} {CY - RI}Z"
    )
    x, y = CX + POP, CY - POP
    s = (
        f"M{x} {y - RO}A{RO} {RO} 0 0 1 {x + RO} {y}H{x + RI}"
        f"A{RI} {RI} 0 0 0 {x} {y - RI}Z"
    )
    return f'<path d="{p}" fill="{body}"/><path d="{s}" fill="{slice_}"/>'


def svg(inner: str, box: str = "0 0 1024 1024", size: str = "") -> str:
    return f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="{box}"{size}>{inner}</svg>'


# The mark spans 268..752 by 162..824; this centres it on 512,512.
def centred(m: str, scale: float = 1.0) -> str:
    return f'<g transform="translate(512 512) scale({scale}) translate(-510 -493)">{m}</g>'


WHITE = mark("#fff", "url(#slice)")
DARK = mark(INK, "url(#slicedark)")
MONO = mark("#fff", "#fff")
BLACK = mark("#000", "#000")
TIGHT = "268 162 484 662"

ICON = svg(DEFS + BG + centred(WHITE))
FILES = {
    "icon.svg": ICON,
    "mark-on-dark.svg": svg(DEFS + WHITE, TIGHT),
    "mark-on-light.svg": svg(DEFS + DARK, TIGHT),
    "mark-black.svg": svg(BLACK, TIGHT),
    "mark-white.svg": svg(MONO, TIGHT),
}
# Android layers: 108dp canvas, launchers may crop outside the middle 66dp.
FOREGROUND = svg(DEFS + centred(WHITE, 0.78))
BACKGROUND = svg(DEFS + BG)
MONOCHROME = svg(centred(MONO, 0.78))
NOTIFICATION = svg(centred(MONO, 1.35))
