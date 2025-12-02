"""
Setup script for custom_databricks_utils package
"""

from setuptools import setup, find_packages

setup(
    name="custom_databricks_utils",
    version="1.0.0",
    description="Custom utilities for Databricks Docker image testing",
    author="Alberto Umana",
    author_email="alberto.umana@example.com",
    packages=find_packages(),
    python_requires=">=3.9",
    install_requires=[
        "pandas>=2.0.0",
        "numpy>=1.24.0",
    ],
    classifiers=[
        "Development Status :: 4 - Beta",
        "Intended Audience :: Developers",
        "Programming Language :: Python :: 3",
        "Programming Language :: Python :: 3.9",
        "Programming Language :: Python :: 3.10",
        "Programming Language :: Python :: 3.11",
    ],
)

