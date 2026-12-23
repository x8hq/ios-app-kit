"""Delete the ipa files older than the one this run made. Runs after a successful build on main."""

import json
import os
import subprocess


def old_files(files, run, branch):
    """Return the ids of the ipa files older than the one of this run; files of other branches stay."""
    # The ids are not in the order of creation.
    new = max((f["created"] for f in files if f["run"] == run), default=None)
    if new is None:
        raise SystemExit("The new ipa is not there, nothing is deleted.")
    return [f["id"] for f in files if f["created"] < new and f["branch"] in (None, branch)]


def gh(*args):
    return subprocess.run(["gh", "api", *args], check=True, stdout=subprocess.PIPE, text=True).stdout


def main():
    path = f"repos/{os.environ['GITHUB_REPOSITORY']}/actions/artifacts"
    pick = ".artifacts[] | {id, created: .created_at, run: .workflow_run.id, branch: .workflow_run.head_branch} | tojson"
    lines = gh("--paginate", f"{path}?per_page=100&name={os.environ['NAME']}", "--jq", pick)
    files = [json.loads(line) for line in lines.splitlines()]
    for number in old_files(files, int(os.environ["GITHUB_RUN_ID"]), os.environ["GITHUB_REF_NAME"]):
        gh("-X", "DELETE", f"{path}/{number}")
        print("deleted ipa", number, flush=True)


if __name__ == "__main__":
    main()
