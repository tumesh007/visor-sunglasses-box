#!/usr/bin/env python3
"""python3 verify.py visor_magnetic_sunglasses_box.scad
Needs openscad, trimesh, manifold3d, numpy, scipy, networkx"""
import sys, subprocess, tempfile, os, numpy as np, trimesh
from trimesh.transformations import rotation_matrix as R, translation_matrix as T

SCAD = sys.argv[1]
BOX_H, HINGE_Z = 44.0, 3.5
MAG_Y, MAG_XS, BORE_D = 65.0, [-56, 0, 56], 5.15
MAG_SKIN, MAG_CAV_H = 0.40, 3.20
BASE_T, VISOR, WEDGE_IN = 6.0, 4.0, 20.0
TAPER, BITE = 0.10, 1.5
tmp = tempfile.mkdtemp(); fails = []

def load(mode, **kw):
    suffix = ("_" + "_".join(f"{k}_{v}" for k, v in kw.items())) if kw else ""
    out = os.path.join(tmp, f"{mode}{suffix}.stl")
    cmd = ["openscad", "-o", out, "-D", f'export_mode="{mode}"']
    for k, v in kw.items(): cmd += ["-D", f"{k}={v}"]
    subprocess.run(cmd + [SCAD], check=True, capture_output=True)
    return trimesh.load(out)

def overlap(a, b):
    r = trimesh.boolean.intersection([a, b], engine="manifold")
    return 0.0 if r.is_empty else float(r.volume)

def shell_counts(mesh):
    """Return (outer_solid_shells, internal_void_shells) via signed volume."""
    parts = mesh.split(only_watertight=False)
    outer = sum(1 for p in parts if p.volume > 0)
    voids = sum(1 for p in parts if p.volume < 0)
    return outer, voids

def check(name, ok, info=""):
    print("PASS" if ok else "FAIL", name, info)
    if not ok: fails.append(name)

tub, frame, clip, wedge = (load(m) for m in
    ("tub_only", "frame_only", "clip_only", "wedge_only"))

for n, m, exp_voids in [("tub", tub, 3), ("frame", frame, 3), ("clip", clip, 0), ("wedge", wedge, 0)]:
    outer, voids = shell_counts(m)
    check(f"{n} single watertight body (+{exp_voids} captive voids)",
          m.is_watertight and outer == 1 and voids == exp_voids,
          f"watertight={m.is_watertight}, outer={outer}, voids={voids}")

def pose(a):
    t = tub.copy()
    t.apply_transform(T([0, 0, HINGE_Z]) @ R(np.radians(-a), [1, 0, 0])
                      @ T([0, 0, -(BOX_H + HINGE_Z)]))
    return t

bad = [a for a in (0, 1, 5, 15, 30, 45, 60, 70, 74)
       if overlap(pose(a), frame) > 0.05]
check("tub swings 0-74 deg freely", not bad, f"collides at {bad}")
stop = next((a for a in range(75, 181)
             if overlap(pose(a), frame) > 0.05), None)
check("drop stop at 75-80 deg", stop is not None and stop <= 80,
      f"first contact {stop}")

# Check captive magnet pocket walls, 0.40mm sealed skins, AND empty 5x3mm cavities
for x in MAG_XS:
    ring = trimesh.creation.annulus(BORE_D/2 + 0.1, BORE_D/2 + 0.5,
                                    MAG_CAV_H - 0.2, sections=96)
    ring.apply_translation([x, MAG_Y, BOX_H - MAG_SKIN - MAG_CAV_H / 2])
    frac = overlap(ring, tub) / ring.volume
    check(f"tub magnet cavity wall x={x}", frac > 0.99, f"{frac:.3f}")

    cap_t = trimesh.creation.cylinder(radius=BORE_D/2 - 0.1, height=MAG_SKIN - 0.1, sections=48)
    cap_t.apply_translation([x, MAG_Y, BOX_H - MAG_SKIN / 2])
    frac_t = overlap(cap_t, tub) / cap_t.volume
    check(f"tub sealed 0.40mm skin x={x}", frac_t > 0.99, f"{frac_t:.3f}")

    cap_f = trimesh.creation.cylinder(radius=BORE_D/2 - 0.1, height=MAG_SKIN - 0.1, sections=48)
    cap_f.apply_translation([x, MAG_Y, MAG_SKIN / 2])
    frac_f = overlap(cap_f, frame) / cap_f.volume
    check(f"frame sealed 0.40mm skin x={x}", frac_f > 0.99, f"{frac_f:.3f}")

    mag_t = trimesh.creation.cylinder(radius=2.5, height=3.0, sections=48)
    mag_t.apply_translation([x, MAG_Y, BOX_H - MAG_SKIN - 1.5 - 0.1])
    mag_f = trimesh.creation.cylinder(radius=2.5, height=3.0, sections=48)
    mag_f.apply_translation([x, MAG_Y, MAG_SKIN + 1.5 + 0.1])
    check(f"5x3mm magnet clears captive void x={x}",
          overlap(mag_t, tub) == 0.0 and overlap(mag_f, frame) == 0.0)

def wedge_at(a):
    w = wedge.copy()
    dz = -BITE + TAPER * (a - WEDGE_IN)
    w.apply_translation([a, BASE_T + VISOR + 0.8 + dz, 1.4])
    return w
blocked = [a for a in (45, 35, 30, 25, 20)
           if overlap(wedge_at(a), clip) > 0.05]
check("wedge travels 45 to 20", not blocked, f"blocked at {blocked}")
check("wedge end stop past 20", overlap(wedge_at(19), clip) > 0.05)

for v in (3.0, 5.0):
    outer, voids = shell_counts(load("plate_all", visor_thick=v))
    check(f"plate_all visor {v}: 6 parts (+6 voids)",
          outer == 6 and voids == 6, f"outer={outer}, voids={voids}")

rod = trimesh.creation.cylinder(radius=1.5, height=180, sections=48)
rod.apply_transform(R(np.pi/2, [0, 1, 0]))
rod.apply_translation([0, 0, HINGE_Z])
check("hinge pin path clear",
      overlap(rod, frame) + overlap(rod, pose(0)) == 0)

pin = load("pin_only")
p_outer, p_voids = shell_counts(pin)
check("pin single watertight body",
      pin.is_watertight and p_outer == 1 and p_voids == 0)
check("pin fits bed", pin.extents[0] <= 176, f"{pin.extents[0]:.1f} mm")

def pin_at(dx=0.0):
    p = pin.copy()
    p.apply_translation([-0.15 + dx, 0, HINGE_Z - 1.2])
    return p

hit = overlap(pin_at(), frame) + sum(overlap(pin_at(), pose(a))
                                     for a in range(0, 75, 5))
check("seated pin clear 0-74 deg", hit == 0, f"{hit:.2f} mm3")
check("snap tip catches", overlap(pin_at(-2.0), frame) > 0.05)

print("\nFAILED:" if fails else "\nALL PASS", ", ".join(fails))
sys.exit(1 if fails else 0)
