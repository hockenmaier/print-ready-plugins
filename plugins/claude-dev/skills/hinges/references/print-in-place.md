# Captive conical pins

Adapted from the supplied `design-print-in-place-hinges` skill.

## Design

1. Start with both pieces in their open print pose, each with a bed-contact face at Z=0. Use the closed pose to check fit and appearance. Export the open pose for slicing.
2. Interleave the knuckles and carry a pin on one moving piece through the receiver on the other. For a horizontal axis, use opposed pins with 45-degree conical tapers and matching teardrop sockets. Keep the receiver continuous around each captured pin and leave access to inspect the gap.
3. For a tuned 0.4 mm nozzle and 0.20 mm PLA layers, start at **0.40 to 0.45 mm radial clearance per side** and **0.50 to 0.60 mm axial clearance per joint**. Diameter clearance is twice radial clearance. Add clearance to the circular envelope of the moving pin. Evaluate the conical pin envelope at the same axial coordinate as the socket. Preserve engagement after accounting for axial play. Print a short coupon in the intended orientation if fit is critical or calibration is unknown.
4. Put the low points of the moving pieces on the bed or support them with sloped ribs from their own part. Use self-supporting socket roofs and pin tapers. Keep separation gaps away from first-layer expansion or add relief where a gap reaches the bed. For a lid that closes through 180 degrees, set the axis height to `(box_rim_z + open_lid_inner_z) / 2`, then verify that the rotated lid face lands on the rim.
5. Keep the hinge single-color. Use a separately printed decoration or a small number of Z-height color changes if multicolor is requested.

## Verify

- Confirm that the plate export contains separate watertight moving shells, each with bed contact at Z=0.
- Sweep the lid from open to closed. Check both endpoints and intermediate angles for zero volumetric overlap. Verify engagement at both pins, lid seating and room for the contents at closure.
- Slice with the intended profile. Check the first layer and every hinge layer for an open gap, continuous paths from each part into its own hinge features, and a printable socket roof. Confirm support and filament changes from the toolpaths. Report physical fit as untested until a part or coupon has been printed.

## References

- OpenSCAD library with integral-pin knuckle hinges. [OpenSCAD hinge library](https://github.com/morganp/OpenSCAD_hinge/blob/main/hinge_library.scad)
- Open-flat box using conical print-in-place pins. [MyLaserTools hinged box](https://www.mylasertools.com/community-designs/LGwBDSKMNI7m)
- FDM clearance and calibration guidance. [Prusa modeling guide](https://help.prusa3d.com/article/modeling-with-3d-printing-in-mind_164135)
