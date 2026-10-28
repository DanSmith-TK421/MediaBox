import os
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SCAD_FILE = str(ROOT / "elitebook_645_g9_htpc.scad")
STL_DIR = str(ROOT / "stl")


def find_openscad():
    candidates = [
        os.environ.get("OPENSCAD", ""),
        os.path.expandvars(r"%LOCALAPPDATA%\Programs\openscad-2021.01\openscad.exe"),
        os.path.expandvars(r"%USERPROFILE%\.gemini\antigravity\brain\5d751864-3c3b-4e87-9930-6476d1b26c83\scratch\OpenSCAD\openscad-2021.01\openscad.exe"),
        os.path.expandvars(r"%LOCALAPPDATA%\Programs\OpenSCAD\openscad.exe"),
        os.path.expandvars(r"%ProgramFiles%\OpenSCAD\openscad.exe"),
        os.path.expandvars(r"%ProgramFiles(x86)%\OpenSCAD\openscad.exe"),
        r"C:\Users\dan.smith\AppData\Local\Programs\openscad-2021.01\openscad.exe",
        shutil.which("openscad") or "",
    ]
    for path in candidates:
        if path and os.path.isfile(path):
            return path
    # Fallback: download portable OpenSCAD into %LOCALAPPDATA%\Programs\openscad-2021.01 (matches Open_in_OpenSCAD.bat)
    target_dir = Path(os.path.expandvars(r"%LOCALAPPDATA%\Programs\openscad-2021.01"))
    target_exe = target_dir / "openscad.exe"
    if not target_exe.is_file():
        import urllib.request
        import zipfile
        print("Downloading portable OpenSCAD 2021.01...")
        target_dir.parent.mkdir(parents=True, exist_ok=True)
        zip_path = target_dir.parent / "openscad.zip"
        urllib.request.urlretrieve("https://files.openscad.org/OpenSCAD-2021.01-x86-64.zip", zip_path)
        with zipfile.ZipFile(zip_path, "r") as zf:
            zf.extractall(target_dir.parent)
        zip_path.unlink(missing_ok=True)
    if target_exe.is_file():
        return str(target_exe)
    return "openscad"


OPENSCAD = find_openscad()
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
    proc = subprocess.run(cmd, capture_output=True, text=True, cwd=str(ROOT))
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
    proc = subprocess.run(cmd, capture_output=True, text=True, cwd=str(ROOT))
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
    subprocess.run(cmd, capture_output=True, cwd=str(ROOT))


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
    subprocess.run(cmd, capture_output=True, cwd=str(ROOT))


if __name__ == "__main__":
    render("base", os.path.join(STL_DIR, "elitebook_645_g9_base.stl"))
    render("lid", os.path.join(STL_DIR, "elitebook_645_g9_lid.stl"))
    render("test_plate_main", os.path.join(STL_DIR, "test_plate_main.stl"))
    render("test_plate_left", os.path.join(STL_DIR, "test_plate_left.stl"))
    preview_assembly(str(ROOT / "preview_assembly.png"))
    preview_front(str(ROOT / "preview_front.png"))
    preview_lid(str(ROOT / "preview_lid.png"))
    print("All exports and previews completed successfully!")
