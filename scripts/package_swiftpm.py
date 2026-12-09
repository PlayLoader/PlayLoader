#!/usr/bin/env python3
from pathlib import Path
import sys
import tempfile
import zipfile

EXCLUDED_DIRS = {
    ".git",
    ".github",
    ".build",
    ".swiftpm",
    "DerivedData",
    "xcuserdata",
    "scripts",
}

EXCLUDED_DIR_SUFFIXES = (
    ".xcodeproj",
    ".xcworkspace",
)

EXCLUDED_FILES = {
    ".DS_Store",
    "Package.resolved",
}

EXCLUDED_EXTENSIONS = {
    ".ipa",
    ".p12",
    ".mobileprovision",
}

BUNDLE_NAME = "PlayLoader.swiftpm"


def is_excluded(rel_path: Path) -> bool:
    if rel_path.name in EXCLUDED_FILES or rel_path.suffix in EXCLUDED_EXTENSIONS:
        return True
    
    for part in rel_path.parts[:-1]:
        if part in EXCLUDED_DIRS or part.endswith(EXCLUDED_DIR_SUFFIXES):
            return True

    return False


def zip_swift_sources(src: Path, zip_path: Path, bundle_name: str = BUNDLE_NAME) -> Path:
    src = src.resolve()
    zip_path = zip_path.resolve()

    with zipfile.ZipFile(zip_path, "w", compression=zipfile.ZIP_DEFLATED) as zf:
        for path in src.rglob("*.swift"):
            rel_path = path.relative_to(src)
            if is_excluded(rel_path):
                continue
            if path.is_file():
                zf.write(path, arcname=Path(bundle_name) / rel_path)

    return zip_path


if __name__ == "__main__":
    workdir = Path.cwd()
    default_zip = Path(tempfile.gettempdir()) / f"{BUNDLE_NAME}.zip"
    target_zip = Path(sys.argv[1]) if len(sys.argv) > 1 else default_zip

    output_zip = zip_swift_sources(workdir, target_zip)
    print(output_zip)