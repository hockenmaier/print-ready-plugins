# Through-bolt hinge with bridged bores

The [OpenSCAD example](through-bolt.scad) prints two leaves flat with the hinge axis along X. One leaf carries the outer knuckles and the other carries the center knuckle. The default `plate` export spaces them apart on the bed. Use `assembled` with `swing_angle` from 0 to 180 degrees to inspect travel, then switch back to `plate` for export.

## Bore and fit

Use one coaxial bore through all knuckles, open at both ends of the assembly. In `bridged_bore_profile()`, the sides and bottom retain the circular bolt envelope. The upper sides rise at 45 degrees to a flat roof. The slicer bridges across the width of the bore. Keep the flat roof above the bolt envelope and anchor it on both sides of each knuckle.

- Measure the smooth bearing shank and set `pin_diameter` to that measurement. Start with `radial_clearance` of 0.20 mm per side for 0.20 mm PLA layers and a 0.4 mm nozzle. With a 4.00 mm shank this gives a 4.40 mm circular envelope. Increase `radial_clearance` for a tight fit and reduce it after a loose fit test.
- Set `layer_height` to the intended print layers. The profile extends the bolt envelope up and down by half that height to account for the layer steps. `bridge_headroom` adds 0.10 mm above the compensated crown for droop, giving a nominal 1.62 mm bridge with the default dimensions. If a gauge catches only at the roof, adjust `bridge_headroom` and reslice before widening the whole bore.
- `axial_gap` is the face gap at each end of the center knuckle. The default 0.20 mm per seam gives up to 0.40 mm of travel along the bolt. Tune the gaps or add thin shims if the application needs less end play. Keep enough clearance for free rotation.

Keep the bore roof pointing up on the bed. When adapting the leaf, carry the barrel down to its own bed-connected rib and support the underside with gradual slopes. Check that the bolt has a clear insertion path and room for a washer, nut and tools outside the knuckles.

## Assembly and verification

1. Slice the plate at a fixed layer height through the bore with supports off. Verify the open bore up to the roof and check that roof bridge lines cross the bore and land on the walls on both sides.
2. Slip a gauge or the actual bolt through each leaf separately and through the aligned stack. Use a shoulder bolt or partially threaded bolt whose smooth shank spans the 21.40 mm knuckle stack in the example. Include washer thickness when selecting grip length and leave enough exposed thread for full nut engagement.
3. Use washers and a locknut to retain the bolt with a small running gap between the washers and the stack. Check that the hinge rotates freely with the hardware in place. Use the assembled model to check the full travel and bolt access on the final part. Physical fit and wear depend on the printed sample and hardware.

The default plate was sliced in Bambu Studio 2.9.1.70 with the P1S 0.4 mm nozzle, 0.20 mm Standard profile and Generic PLA. The G-code bridges all three bore roofs with supports disabled. Physical fit is untested.

## Design sources

- Nophead printed truncated-teardrop bores and tested them with plug gauges. The write-up explains layer-height compensation and the effect of bridge droop on fit. The example here implements that principle in a standalone profile. [Printed bore tests](https://hydraraptor.blogspot.com/2020/07/horiholes_36.html), [NopSCADlib teardrop source](https://github.com/nophead/NopSCADlib/blob/master/utils/core/teardrops.scad)
- The OpenSCAD hinge library's `crate_hinge` is a working example of interleaved knuckles carried by two leaves with a loose through-pin. [OpenSCAD hinge source](https://github.com/morganp/OpenSCAD_hinge/blob/main/hinge_library.scad#L2362)
- Prusa documents how unsupported first layers of a bridge are laid across a gap and why bridge length, speed and cooling affect the result. [Prusa bridging guide](https://help.prusa3d.com/article/poor-bridging_1802)
