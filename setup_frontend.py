"""Setup frontend project structure."""
import os
import shutil
from pathlib import Path

def setup_frontend():
    """Set up the frontend project structure."""
    frontend_dir = Path('src/frontend')
    
    # Backup existing files
    backup_dir = frontend_dir / 'backup'
    backup_dir.mkdir(parents=True, exist_ok=True)
    
    for item in frontend_dir.glob('*'):
        if item.name != 'backup':
            if item.is_file():
                shutil.copy2(item, backup_dir)
            elif item.is_dir():
                shutil.copytree(item, backup_dir / item.name, dirs_exist_ok=True)
    
    # Clean frontend directory
    for item in frontend_dir.glob('*'):
        if item.name != 'backup':
            if item.is_file():
                item.unlink()
            elif item.is_dir():
                shutil.rmtree(item)
    
    print("Frontend directory cleaned and files backed up")

if __name__ == "__main__":
    setup_frontend()
