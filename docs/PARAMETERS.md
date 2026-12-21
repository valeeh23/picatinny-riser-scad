# Parameter reference

All lengths in millimetres. Axes: X = width, Y = length along the rail, Z = height; Z = 0 is the bottom face.

## Riser

- `slots` (default 12): slots on the top rail. Rail length is `slots * pitch`; the end bars are `(pitch - slot_w) / 2` wide.
- `lift` (17): bottom face to the seat of the top rail. Must exceed `rail_h + clearance + 3`.
- `wall` (2.4): material beside the channel. Body width is `rail_w_top + 2 * wall` = 26.0 by default.
- `clearance` (0.20): offset applied to the bottom channel profile only. The top rail is always nominal size so that accessories fit it.

## Retention

- `set_screws` (2): M4 pilot holes per side, spaced evenly along the length, bearing on the vertical lip of the host rail.
- `screw_pilot_d` (3.3): diameter for an M4 screw to cut its own thread in plastic. Use 4.2 for a clearance hole with a nut.

## Picatinny geometry (nominal)

- `pitch` 10.01, `slot_w` 5.23, `slot_floor` 1.0, `rail_w_top` 21.2, `rail_w_neck` 15.67, `rail_h` 3.865.
- Flanks are 45 degrees: `(rail_w_top - rail_w_neck) / 2`.
- `slot_floor` is the least standardised value here; adjust it to match your accessory if needed.

## Derived

- Overall length: `slots * pitch`
- Overall height: `lift + rail_h`
- Overall width: `rail_w_top + 2 * wall`
