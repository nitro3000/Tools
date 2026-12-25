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

- **Dimensions:** `62.0 × 52.0 × 13.0 mm` (width × slide length × height)
- **Volume:** `21.60 cm³` (~26.8 g PLA / ~27.4 g PETG at 100% solid) — **66% lighter** than the reference `NEW 3.0 Makita Tool Holder Bracket.STL` (`63.59 cm³` / ~78.8 g)
- **Exact Makita 18V rail fit** (measured from `NEW 3.0 Makita Tool Holder Bracket.STL`):
  - Outer lip-to-lip width: `60.70 mm`
  - Stem neck outer width: `53.80 mm` (`3.45 mm` lip overhang per side)
  - Vertical slot gap: `4.00 mm` (reference: `3.96 mm`)
  - Lip thickness: `4.00 mm`
- **Screw holes:** Sized for `#8` / `4.0 mm` flat-head wood or drywall screws (`Ø4.4 mm` shaft, `Ø9.0 mm` 90° cone groove, `0.5 mm` extra recess) with **45° teardrop roofs** so screw heads sit completely hidden below the deck
- **Signature:** Debossed `"Makita 18V"` (`0.7 mm` deep, centered on the open wall-facing deck)

### Recommended Print Settings

- **Supports:** None (`0%`) — pre-oriented upright on the `3.0 mm` rear stop face
- **Material:** **PETG** recommended (PLA+ works for light indoor use)
- **Walls / Perimeters:** `4–5`
- **Infill:** `25–30%` gyroid (or `100%` solid)
- **Layer Height:** `0.20–0.28 mm`
