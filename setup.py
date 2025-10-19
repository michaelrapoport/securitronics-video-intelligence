from setuptools import setup, find_packages

setup(
    name="agenticam",
    version="0.1.0",
    packages=find_packages(),
    install_requires=[
        'PyQt6>=6.8.0',
        'pytest>=8.3.4',
        'pytest-qt>=4.4.0',
        'numpy>=1.24.0',
        'opencv-python>=4.8.0',
    ],
    python_requires='>=3.8',
)
