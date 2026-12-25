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

- **Dimensions:** `64.0 × 50.0 × 15.8 mm` (width × slide length × height)
- **Volume:** `24.66 cm³` (~30.6 g PLA / ~31.3 g PETG at 100% solid) — **83% lighter (~6× less filament)** than `Makita Tool Holder.stl` (`146.83 cm³` / ~182.1 g)
- **Exact Makita 18V LXT tool-holder rail fit** (measured directly from `Makita Tool Holder.stl`):
  - Outer lip-to-lip width: `59.60 mm` (`±29.80 mm`)
  - Stem neck outer width: `53.60 mm` (`±26.80 mm` → `3.00 mm` lip overhang per side)
  - Vertical slot gap under lip: `7.40 mm`
  - Retention lip thickness: `3.40 mm`
  - Working rail length: `50.0 mm` (reference working rail: `~45.7 mm`)
- **Flat print base:** Rear end-stop rises `8.0 mm` above the deck for a wide, stable **`64 × 13 mm`** flat first-layer footprint on the build plate
- **Screw holes:** 3 inline-accessible countersunk holes in a triangle pattern, sized for `#8` / `4.0 mm` flat-head wood or drywall screws (`Ø4.4 mm` shaft, `Ø9.0 mm` 90° cone groove, `0.5 mm` extra recess) with **45° teardrop roofs** so screw heads sit completely hidden below the deck
- **Signature:** Debossed `"Makita 18V"` (`0.7 mm` deep, `4.5 mm` bold, centered cleanly between the triangle holes)

### Recommended Print Settings

- **Supports:** None (`0%`) — pre-oriented upright on the `3.0 mm` rear stop face
- **Material:** **PETG** recommended (PLA+ works for light indoor use)
- **Walls / Perimeters:** `4–5`
- **Infill:** `25–30%` gyroid (or `100%` solid)
- **Layer Height:** `0.20–0.28 mm`
