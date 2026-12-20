"""Stop a release when the tag, pyproject.toml and the MATLAB plugin disagree.

Usage: python .github/check_version.py v1.2
The three versions must be the same: the tag (without its "v"), `version` in
pyproject.toml and the version string returned by eegplugin_<name>.m.
"""

import pathlib
import re
import sys
import tomllib


def main(tag: str) -> int:
    wanted = tag.removeprefix("v")
    project = tomllib.loads(pathlib.Path("pyproject.toml").read_text("utf-8"))["project"]
    versions = {"tag": wanted, "pyproject.toml": project["version"]}
    for m_file in sorted(pathlib.Path(".").glob("eegplugin_*.m")):
        found = re.search(r"^\s*vers\s*=\s*'[^']*?(\d+(?:\.\d+)*)'", m_file.read_text("utf-8", errors="replace"), re.M)
        versions[m_file.name] = found.group(1) if found else "not found"
    if len(versions) < 3:
        print("No eegplugin_<name>.m file at the root of the repository.")
        return 1
    for where, version in versions.items():
        print(f"{where}: {version}")
    if len(set(versions.values())) != 1:
        print("The versions differ: nothing is published. Set the same version everywhere, then tag again.")
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1]))
