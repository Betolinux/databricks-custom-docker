# Databricks notebook source
"""
Test Notebook for Custom Docker Image
Run this notebook on your Databricks cluster to verify the custom Docker image installation.
"""

# COMMAND ----------

# MAGIC %md
# MAGIC # Custom Docker Image Verification Test
# MAGIC 
# MAGIC This notebook tests the custom Docker image installation on your Databricks cluster.

# COMMAND ----------

# Test 1: Import the custom package
print("=" * 60)
print("TEST 1: Importing custom package")
print("=" * 60)

try:
    from custom_databricks_utils import verify_installation, hello_databricks, get_cluster_info
    print("✅ Successfully imported custom_databricks_utils")
except ImportError as e:
    print(f"❌ Failed to import: {e}")

# COMMAND ----------

# Test 2: Verify installation
print("\n" + "=" * 60)
print("TEST 2: Verify Installation")
print("=" * 60)

result = verify_installation()
for key, value in result.items():
    print(f"{key}: {value}")

# COMMAND ----------

# Test 3: Display hello message
print("\n" + "=" * 60)
print("TEST 3: Hello Message")
print("=" * 60)

message = hello_databricks()
print(message)

# COMMAND ----------

# Test 4: Get cluster information
print("\n" + "=" * 60)
print("TEST 4: Cluster Information")
print("=" * 60)

cluster_info = get_cluster_info()
for key, value in cluster_info.items():
    print(f"{key}: {value}")

# COMMAND ----------

# Test 5: Test custom function with sample data
print("\n" + "=" * 60)
print("TEST 5: Custom Function Test")
print("=" * 60)

from custom_databricks_utils import test_custom_function

sample_data = {
    "user": "test_user",
    "value": 42,
    "items": ["item1", "item2", "item3"]
}

result = test_custom_function(sample_data)
print("Result:")
for key, value in result.items():
    print(f"  {key}: {value}")

# COMMAND ----------

# Test 6: Verify installed packages
print("\n" + "=" * 60)
print("TEST 6: Verify Installed Packages")
print("=" * 60)

import pandas as pd
import numpy as np
import matplotlib
import seaborn as sns

print(f"✅ pandas version: {pd.__version__}")
print(f"✅ numpy version: {np.__version__}")
print(f"✅ matplotlib version: {matplotlib.__version__}")
print(f"✅ seaborn version: {sns.__version__}")

# COMMAND ----------

# Test 7: Environment variables
print("\n" + "=" * 60)
print("TEST 7: Environment Variables")
print("=" * 60)

import os

env_vars = {
    "CUSTOM_DOCKER_INSTALLED": os.getenv("CUSTOM_DOCKER_INSTALLED", "Not Set"),
    "CUSTOM_DOCKER_VERSION": os.getenv("CUSTOM_DOCKER_VERSION", "Not Set"),
}

for key, value in env_vars.items():
    print(f"{key}: {value}")

# COMMAND ----------

# MAGIC %md
# MAGIC ## Summary
# MAGIC 
# MAGIC If all tests passed with ✅, your custom Docker image is properly installed and working on this Databricks cluster!
# MAGIC 
# MAGIC ### Next Steps:
# MAGIC 1. Add your own custom Python packages to `requirements.txt`
# MAGIC 2. Add your custom code to the `custom_databricks_utils` package
# MAGIC 3. Rebuild and redeploy the Docker image
# MAGIC 4. Test your custom functionality

# COMMAND ----------

print("\n" + "=" * 60)
print("ALL TESTS COMPLETED!")
print("=" * 60)

