import os
import subprocess
import sys

OPENSCAD = r"C:\Users\dan.smith\AppData\Local\Programs\openscad-2021.01\openscad.exe"
SCAD_FILE = r"C:\Git\MediaBox\elitebook_645_g9_htpc.scad"
STL_DIR = r"C:\Git\MediaBox\stl"

os.makedirs(STL_DIR, exist_ok=True)

def render(part_name, out_path):
    print(f"Exporting {part_name} to {out_path}...")
    cmd = [
        OPENSCAD,
        "--export-format", "binstl",
        "-o", out_path,
        "-D", f'render_part="{part_name}"',
        SCAD_FILE
    ]
    proc = subprocess.run(cmd, capture_output=True, text=True)
    if proc.returncode != 0:
        print(f"Error exporting {part_name}: {proc.stderr}")
        sys.exit(proc.returncode)
    else:
        print(f"Success! Output: {proc.stdout}")
        if proc.stderr:
            print(f"Stderr: {proc.stderr}")

def preview_assembly(out_path):
    print(f"Exporting preview image to {out_path}...")
    cmd = [
        OPENSCAD,
        "--preview",
        "-o", out_path,
        "--imgsize=1600,900",
        "--viewall",
        "--autocenter",
        SCAD_FILE
    ]
    proc = subprocess.run(cmd, capture_output=True, text=True)
    if proc.returncode != 0:
        print(f"Error exporting preview: {proc.stderr}")
    else:
        print("Success preview assembly!")

def preview_front(out_path):
    print(f"Exporting front preview to {out_path}...")
    cmd = [
        OPENSCAD,
        "-o", out_path,
        "--imgsize=1600,600",
        "-D", 'render_part="base"',
        "-D", 'show_internals=false',
        "--camera=160,250,9.75,160,163,9.75",
        SCAD_FILE
    ]
    subprocess.run(cmd, capture_output=True)

def preview_lid(out_path):
    print(f"Exporting lid preview to {out_path}...")
    cmd = [
        OPENSCAD,
        "-o", out_path,
        "--imgsize=1600,1000",
        "-D", 'render_part="lid_top"',
        "--camera=160,83,300,160,83,0",
        SCAD_FILE
    ]
    subprocess.run(cmd, capture_output=True)

if __name__ == "__main__":
    render("base", os.path.join(STL_DIR, "elitebook_645_g9_base.stl"))
    render("lid", os.path.join(STL_DIR, "elitebook_645_g9_lid.stl"))
    preview_assembly(r"C:\Git\MediaBox\preview_assembly.png")
    preview_front(r"C:\Git\MediaBox\preview_front.png")
    preview_lid(r"C:\Git\MediaBox\preview_lid.png")
    print("All exports and previews completed successfully!")
