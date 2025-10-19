"""Setup frontend project in temporary directory and move files."""
import os
import shutil
from pathlib import Path

def setup_frontend():
    """Set up the frontend project in a temporary directory."""
    # Create temp directory
    temp_dir = Path('temp_frontend')
    temp_dir.mkdir(exist_ok=True)
    
    # Move backup to temp directory
    frontend_dir = Path('src/frontend')
    if (frontend_dir / 'backup').exists():
        shutil.move(str(frontend_dir / 'backup'), str(temp_dir / 'backup'))
    
    # Remove frontend directory completely
    if frontend_dir.exists():
        shutil.rmtree(frontend_dir)
    
    # Recreate empty frontend directory
    frontend_dir.mkdir(parents=True)
    
    print("Frontend directory cleaned and ready for initialization")

if __name__ == "__main__":
    setup_frontend()
