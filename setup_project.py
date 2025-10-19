"""Setup project directory structure."""
import os
from pathlib import Path

def create_directories():
    """Create project directory structure."""
    directories = [
        'src/frontend/src/components',
        'src/shared/testing',
        'src/ai_models',
        'scripts',
        'test_reports'
    ]
    
    for directory in directories:
        Path(directory).mkdir(parents=True, exist_ok=True)
        print(f"Created directory: {directory}")

if __name__ == "__main__":
    create_directories()
