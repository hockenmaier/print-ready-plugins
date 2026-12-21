---
name: hinges
description: Design support-free FDM hinges in OpenSCAD. Choose between forgiving captive conical pins and a lower-play metal through-bolt with bridged horizontal bores.
---

# Support-free hinges

- **Captive conical pins.** Choose this print-in-place joint when hardware-free assembly and reliable release matter most and the part can tolerate some play. Use the supplied [conical-pin recipe](references/print-in-place.md).
- **Bridged through-bolt.** Choose this joint when the part needs less play or a replaceable pivot and there is room to insert a bolt. Print the leaves flat as separate pieces, then interleave the knuckles and insert one smooth-shank bolt through them. Read the [fit and assembly notes](references/through-bolt.md) and adapt the [OpenSCAD example](references/through-bolt.scad).

Check the full travel, including both endpoints and the lid's closed seating. Slice the parts in the intended orientation with supports off and inspect the hinge layers. For a close fit, print a small sample with the same bore, gaps and orientation as the final part.
