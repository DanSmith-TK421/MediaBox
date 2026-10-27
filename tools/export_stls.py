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

def preview(out_path):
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
        sys.exit(proc.returncode)
    else:
        print(f"Success! Output: {proc.stdout}")
        if proc.stderr:
            print(f"Stderr: {proc.stderr}")

if __name__ == "__main__":
    render("base", os.path.join(STL_DIR, "elitebook_645_g9_base.stl"))
    render("lid", os.path.join(STL_DIR, "elitebook_645_g9_lid.stl"))
    preview(r"C:\Git\MediaBox\preview_assembly.png")
    print("All exports completed successfully!")

