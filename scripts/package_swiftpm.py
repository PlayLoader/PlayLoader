#!/usr/bin/env python3
from pathlib import Path
import shutil
import tempfile

BUNDLE_NAME = "PlayLoader.swiftpm.zip"


def package_swiftpm(src: Path, output_path: Path) -> Path:
    src = src.resolve()
    output_path = output_path.resolve()

    with tempfile.TemporaryDirectory() as tmp_dir:
        tmp_path = Path(tmp_dir)
        staging = tmp_path / "bundle"
        
        shutil.copytree(
            src,
            staging,
            ignore=shutil.ignore_patterns(".git", ".build", output_path.name),
        )
        
        archive = Path(shutil.make_archive(str(tmp_path / "out"), "zip", staging))
        
        output_path.parent.mkdir(parents=True, exist_ok=True)
        archive.replace(output_path)

    return output_path


if __name__ == "__main__":
    workdir = Path.cwd()
    target_out = Path(tempfile.gettempdir()) / BUNDLE_NAME

    print(package_swiftpm(workdir, target_out))