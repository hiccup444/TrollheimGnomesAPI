"""Give Lua's Windows file functions relative paths inside a temporary workspace."""
from contextlib import contextmanager
import os
from pathlib import Path
import tempfile


@contextmanager
def mod_workspace():
    original = Path.cwd()
    with tempfile.TemporaryDirectory() as directory:
        os.chdir(directory)
        try:
            yield Path("Mods")
        finally:
            os.chdir(original)
