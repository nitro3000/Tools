# Tools — 3D Printable Workshop Holders & Brackets

Minimalist, fast-printing, support-free 3D printable mounts for workshop tools.

## Makita 18V LXT Tool Holder / Wall & Ceiling Bracket

An ultra-lightweight slide-on holder for **Makita 18V LXT** cordless tools with only the essential rail geometry (no brass terminal slots or complex latch mechanisms). Designed for both **wall** and **ceiling / under-shelf** mounting.

### Preview

| Front (Wall Mount) | Isometric View | Ready-to-Print Orientation |
| :---: | :---: | :---: |
| ![Front view](images/preview_front.png) | ![Isometric view](images/preview_iso.png) | ![Print orientation](images/preview_print_orientation.png) |

### Files

- [`makita_18v_tool_holder_3screw.3mf`](makita_18v_tool_holder_3screw.3mf) — **3MF** (millimeters, ready to print upright, 0% supports) — 3 countersunk screw holes in a triangle pattern + debossed **"Makita 18V"** signature
- [`makita_18v_tool_holder_3screw.stl`](makita_18v_tool_holder_3screw.stl) — **STL** (same 3-hole triangle model)
- [`makita_18v_tool_holder_2screw.3mf`](makita_18v_tool_holder_2screw.3mf) — **3MF** (millimeters, ready to print upright, 0% supports) — 2 inline countersunk screw holes + debossed **"Makita 18V"** signature
- [`makita_18v_tool_holder_2screw.stl`](makita_18v_tool_holder_2screw.stl) — **STL** (same 2-hole inline model)
- [`makita_18v_tool_holder.scad`](makita_18v_tool_holder.scad) — Parametric OpenSCAD source for tuning rail clearance, screw size, hole layout (`"triangle"`, `"inline"`, `"2screw"`), or text

### Specs

- **Dimensions:** `62.0 × 50.0 × 16.5 mm` (width × slide length × height)
- **Volume:** `23.91 cm³` (~29.6 g PLA / ~30.4 g PETG at 100% solid) — **84% lighter (~6× less filament)** than `Makita Tool Holder.stl` (`146.83 cm³` / ~182.1 g)
- **BL1850B reverse-engineered rail fit** (inverted from the female cavity of `Makita Battery Holder Minimal V3.0.STL`):
  - Outer lip-to-lip width: `60.60 mm` (inside `61.70 mm` cavity, `~0.55 mm/side` clearance)
  - Stem neck outer width: `53.80 mm` (inside `54.80 mm` opening, `~0.50 mm/side` clearance)
  - Vertical slot gap under lip: `6.00 mm` (clears `5.55 mm` tool rail lip)
  - Retention lip thickness: `5.50 mm` (fits inside `9.40 mm` groove height)
- **Zero structural overhangs:** Constant-profile upright extrusion (`0.00 mm²` structural overhang above `Z = 0`; only shallow `0.5 mm` recessed text strokes)
- **Flat print base:** Full-height rear end-stop gives a wide, stable **`62.0 × 16.5 mm`** flat first-layer footprint on the build plate
- **Screw holes:** 3 countersunk holes in a triangle pattern, sized for `#8` / `4.0 mm` flat-head wood or drywall screws (`Ø4.4 mm` shaft, `Ø9.0 mm` 90° cone groove, `0.5 mm` extra recess) with **45° teardrop roofs** so screw heads sit completely hidden below the deck
- **Signature:** Debossed `"Makita 18V"` (`0.5 mm` deep, `4.5 mm` bold, centered cleanly between the triangle holes)

### Recommended Print Settings

- **Supports:** None (`0%`) — pre-oriented upright on the `3.0 mm` rear stop face
- **Material:** **PETG** recommended (PLA+ works for light indoor use)
- **Walls / Perimeters:** `4–5`
- **Infill:** `25–30%` gyroid (or `100%` solid)
- **Layer Height:** `0.20–0.28 mm`
