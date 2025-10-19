# Lessons

- For website image paths, always use the correct relative path (e.g., 'images/filename.png') and ensure the images directory exists
- For search results, ensure proper handling of different character encodings (UTF-8) for international queries
- Add debug information to stderr while keeping the main output clean in stdout for better pipeline integration
- When using seaborn styles in matplotlib, use 'seaborn-v0_8' instead of 'seaborn' as the style name due to recent seaborn version changes
- When using Jest, a test suite can fail even if all individual tests pass, typically due to issues in suite-level setup code or lifecycle hooks
- When using pytype on Windows, use versions prior to 2024.0.0 and keep it in requirements-dev.txt instead of requirements.txt to avoid compilation issues

# Scratchpad

# Current Task: Fix pytype installation error

Task: Fix compilation errors when installing pytype on Windows.

Steps taken:
[X] Analyzed compilation errors in pytype's cfg.cc file
[X] Removed pytype from requirements.txt since it's a development dependency
[X] Updated requirements-dev.txt to use an older version of pytype (<2024.0.0) for better Windows compatibility

The solution addresses the issue by:
1. Moving pytype to development dependencies only
2. Using a more Windows-compatible version
3. Preventing pytype from being installed during regular setup

This change allows the project dependencies to be installed without the pytype compilation errors while still maintaining type checking capabilities for development work.