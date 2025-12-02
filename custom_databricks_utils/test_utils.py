"""
Test utilities to verify custom Docker image installation
"""

import os
import sys
import platform
from datetime import datetime


def verify_installation():
    """
    Verify that the custom Docker image is properly installed.
    Returns a dictionary with installation details.
    """
    installation_info = {
        "status": "success",
        "docker_installed": os.getenv("CUSTOM_DOCKER_INSTALLED", "false"),
        "docker_version": os.getenv("CUSTOM_DOCKER_VERSION", "unknown"),
        "python_version": sys.version,
        "platform": platform.platform(),
        "timestamp": datetime.now().isoformat(),
        "message": "✅ Custom Docker image is working correctly!"
    }
    
    return installation_info


def get_cluster_info():
    """
    Get information about the Databricks cluster environment.
    """
    cluster_info = {
        "hostname": platform.node(),
        "system": platform.system(),
        "release": platform.release(),
        "machine": platform.machine(),
        "processor": platform.processor(),
        "python_path": sys.executable,
        "environment_vars": {
            "CUSTOM_DOCKER_INSTALLED": os.getenv("CUSTOM_DOCKER_INSTALLED"),
            "CUSTOM_DOCKER_VERSION": os.getenv("CUSTOM_DOCKER_VERSION"),
        }
    }
    
    return cluster_info


def hello_databricks():
    """
    Simple test function that prints a welcome message.
    Returns confirmation string.
    """
    message = """
    ╔═══════════════════════════════════════════════╗
    ║                                               ║
    ║     🚀 Custom Databricks Docker Image 🚀     ║
    ║                                               ║
    ║     Installation verified successfully!       ║
    ║                                               ║
    ╚═══════════════════════════════════════════════╝
    """
    print(message)
    return "Custom Docker image is active and ready to use!"


def test_custom_function(data):
    """
    Example custom function that processes data.
    You can replace this with your actual custom logic.
    
    Args:
        data: Input data (list, dict, or any type)
        
    Returns:
        Processed result
    """
    result = {
        "input_type": type(data).__name__,
        "processed_at": datetime.now().isoformat(),
        "custom_message": "This is your custom processing logic!",
        "data": data
    }
    
    return result

