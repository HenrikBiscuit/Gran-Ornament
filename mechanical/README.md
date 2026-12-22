# Mechanical

The 3D-printed tree. The top and the base clip around three slots: a photo panel at the front, the board in the middle and a photo panel at the back.

## Print files

| File | What it is | Size (mm) |
|---|---|---|
| [`stl/TreeTop.stl`](stl/TreeTop.stl) | Green tree top | 93.5 × 76.4 × 31.6 |
| [`stl/BottomPrint.stl`](stl/BottomPrint.stl) | Base with the trunk | 76.7 × 30.4 × 31.6 |
| [`stl/LithophaneFrame.stl`](stl/LithophaneFrame.stl) | Border ring for a photo panel, one per side | 70 × 92 × 1.6 |

## Making a photo panel

A panel is a lithophane merged with the border ring. Only the ring goes into the slot, so the photo can be thicker than the slot is wide.

1. Make a lithophane of **63.30 × 85.78 mm**, 0.7 to 2.6 mm thick, with [`lithophane_silhouette_63.30x85.78mm.png`](lithophane/lithophane_silhouette_63.30x85.78mm.png) as its shape. Use the whole silhouette image: cropping it changes the size.
2. Load the lithophane and `LithophaneFrame.stl` in the slicer, both flat on the bed, with the lithophane's flat side down.
3. Rotate the lithophane 180° around Z, so both tips point the same way.
4. Give both the same X, and place the lithophane's centre **1.11 mm lower in Y** than the ring's. They should overlap by 0.2 mm all the way round.
5. Print them as one piece and slide the panel in with the flat side facing out.

**Don't scale the lithophane up to close a gap.** Anything wider than 63.30 × 85.78 hits the walls behind the slot, first of all in the base. The overlap comes from the ring instead.

The ring has about 0.1 mm of clearance per side. If it binds, scale the whole panel to 99.5 % in X and Y.

> The ring with the 0.2 mm overlap has been checked against both printed parts in CAD, but not printed yet. Print one as a test first.

## Sources

| Path | What it is |
|---|---|
| `src/Assembly.FCStd` | FreeCAD assembly with the board and enclosure |
| `src/BottomPrint.step`, `src/LithophaneFrame.step` | Base and border ring |
| `solidcraft/` | Tree top: SolidCraft source, STEP and a colour preview |
| `lithophane/` | Panel outline drawings, the silhouette, and the script that makes it (`make_silhouette.py`, needs Pillow) |

## Licence

[CC BY-NC-SA 4.0](../LICENSE-CC-BY-NC-SA), the same as the hardware. Print one for yourself or as a gift; selling needs permission. See the [main README](../README.md#licence).
