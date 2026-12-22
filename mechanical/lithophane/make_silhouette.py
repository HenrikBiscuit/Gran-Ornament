"""Make a lithophane silhouette PNG from the PCB outline.

The lithophane fills the hole in the border ring (stl/LithophaneFrame.stl), and
only the ring slides into the slot. The silhouette is the PCB outline inset by
INSET. Keep it at 2.0 mm: a bigger lithophane hits the walls behind the slot.

Output format matches the earlier silhouettes: greyscale, black shape on white,
20 px/mm (508 dpi), image cropped tight to the shape.

Usage:  python make_silhouette.py [inset_mm]
"""
import sys
from pathlib import Path

from PIL import Image, ImageDraw

INSET = float(sys.argv[1]) if len(sys.argv) > 1 else 2.0  # mm per side, inward
PX_PER_MM = 20

# PCB outline (Edge.Cuts) in mm, origin at PCB bottom-left, same as lithophane_outline.dxf
PCB = [(35, 92), (70, 27), (46, 27), (46, 0), (24, 0), (24, 27), (0, 27)]


def inset(poly, d):
    """Move every edge inward by d and intersect neighbouring edges (mitre corners)."""
    n = len(poly)
    area2 = sum(poly[i][0] * poly[(i + 1) % n][1] - poly[(i + 1) % n][0] * poly[i][1] for i in range(n))
    sign = 1 if area2 > 0 else -1  # +1: counter-clockwise, inward normal is to the left
    lines = []
    for i in range(n):
        (x1, y1), (x2, y2) = poly[i], poly[(i + 1) % n]
        dx, dy = x2 - x1, y2 - y1
        length = (dx * dx + dy * dy) ** 0.5
        nx, ny = -dy / length * sign, dx / length * sign
        lines.append(((x1 + nx * d, y1 + ny * d), (dx, dy)))
    out = []
    for i in range(n):
        (p, r), (q, s) = lines[i - 1], lines[i]
        cross = r[0] * s[1] - r[1] * s[0]
        t = ((q[0] - p[0]) * s[1] - (q[1] - p[1]) * s[0]) / cross
        out.append((p[0] + t * r[0], p[1] + t * r[1]))
    return out


shape = inset(PCB, INSET)
xs, ys = [p[0] for p in shape], [p[1] for p in shape]
w_mm, h_mm = max(xs) - min(xs), max(ys) - min(ys)
w_px, h_px = round(w_mm * PX_PER_MM), round(h_mm * PX_PER_MM)

img = Image.new("L", (w_px, h_px), 255)
# image y runs downward, so flip: tip at the top of the image
pts = [((x - min(xs)) * PX_PER_MM, (max(ys) - y) * PX_PER_MM) for x, y in shape]
ImageDraw.Draw(img).polygon(pts, fill=0)

name = f"lithophane_silhouette_{w_mm:.2f}x{h_mm:.2f}mm.png"
img.save(Path(__file__).with_name(name), dpi=(PX_PER_MM * 25.4, PX_PER_MM * 25.4))
print(name)
for x, y in shape:
    print(f"  corner ({x:.3f}, {y:.3f})")
