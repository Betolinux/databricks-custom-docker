# 🚀 Quick Setup Guide

Follow these steps to build, test, and deploy your custom Databricks Docker image.

## Step 1: Local Testing

### Build the Docker Image

```bash
cd /Users/alberto.umana/Desktop/Cursor/Docker_Images

# Build the image
docker build -t databricks-custom-image:1.0.0 .
```

### Test Locally

```bash
# Test the custom package import
docker run -it databricks-custom-image:1.0.0 python -c "from custom_databricks_utils import hello_databricks; hello_databricks()"

# Test verification function
docker run -it databricks-custom-image:1.0.0 python -c "from custom_databricks_utils import verify_installation; import json; print(json.dumps(verify_installation(), indent=2))"

# Interactive shell (optional)
docker run -it databricks-custom-image:1.0.0 /bin/bash
```

## Step 2: Push to GitHub

### Initialize Git Repository

```bash
cd /Users/alberto.umana/Desktop/Cursor/Docker_Images

# Initialize git
git init

# Add all files
git add .

# Commit
git commit -m "Initial commit: Custom Databricks Docker image with test utilities"
```

### Create GitHub Repository

1. Go to: https://github.com/new
2. Repository name: `databricks-custom-docker`
3. Description: `Custom Docker image for Databricks clusters with test utilities`
4. Choose: Public or Private
5. **DO NOT** initialize with README (you already have one)
6. Click "Create repository"

### Push to GitHub

```bash
# Add remote (replace with your actual GitHub username if different)
git remote add origin https://github.com/Betolinux/databricks-custom-docker.git

# Rename branch to main
git branch -M main

# Push to GitHub
git push -u origin main
```

## Step 3: Push to Docker Hub

### Login to Docker Hub

```bash
# Login (you'll be prompted for username and password)
docker login

# Or use token
docker login -u YOUR_USERNAME -p YOUR_TOKEN
```

### Tag and Push Image

```bash
# Tag your image (replace YOUR_USERNAME with your Docker Hub username)
docker tag databricks-custom-image:1.0.0 YOUR_USERNAME/databricks-custom-image:1.0.0
docker tag databricks-custom-image:1.0.0 YOUR_USERNAME/databricks-custom-image:latest

# Push to Docker Hub
docker push YOUR_USERNAME/databricks-custom-image:1.0.0
docker push YOUR_USERNAME/databricks-custom-image:latest
```

## Step 4: Configure GitHub Actions (Optional but Recommended)

### Set up GitHub Secrets

1. Go to your repository: `https://github.com/Betolinux/databricks-custom-docker`
2. Click **Settings** → **Secrets and variables** → **Actions**
3. Click **New repository secret**
4. Add two secrets:
   - Name: `DOCKERHUB_USERNAME`, Value: `your_dockerhub_username`
   - Name: `DOCKERHUB_TOKEN`, Value: `your_dockerhub_token` (create at https://hub.docker.com/settings/security)

Now every push to main will automatically build and push your Docker image!

## Step 5: Deploy to Databricks

### Create/Configure Cluster

1. **Login to Databricks Workspace**
2. **Navigate to Compute** → Click "Create Compute" or edit existing cluster
3. **Cluster Configuration:**
   - Cluster name: `custom-docker-test-cluster`
   - Runtime version: 13.3 LTS or higher
   - Node type: Standard_DS3_v2 (or your preferred type)

4. **Docker Configuration:**
   - Click **Advanced options**
   - Select **Docker** tab
   - Choose **Use your own Docker container**
   - Docker Image URL: `YOUR_USERNAME/databricks-custom-image:latest`
   - (Optional) Add Docker authentication if using private registry

5. **Click Create Cluster**

### Test on Databricks

1. **Create a New Notebook** in your workspace
2. **Attach to your custom Docker cluster**
3. **Run this test code:**

```python
# Cell 1: Import and test
from custom_databricks_utils import hello_databricks, verify_installation

# Display welcome message
hello_databricks()

# Verify installation
result = verify_installation()
print("\n📊 Installation Details:")
for key, value in result.items():
    print(f"  {key}: {value}")
```

```python
# Cell 2: Get cluster information
from custom_databricks_utils import get_cluster_info

cluster_info = get_cluster_info()
print("🖥️ Cluster Information:")
for key, value in cluster_info.items():
    print(f"  {key}: {value}")
```

```python
# Cell 3: Test custom function
from custom_databricks_utils import test_custom_function

sample_data = {
    "message": "Testing custom Docker image",
    "timestamp": "2024-12-02",
    "values": [1, 2, 3, 4, 5]
}

result = test_custom_function(sample_data)
print("\n🧪 Custom Function Test:")
for key, value in result.items():
    print(f"  {key}: {value}")
```

## Step 6: Customize for Your Needs

### Add More Python Packages

Edit `requirements.txt`:

```txt
# Add your packages here
your-package>=1.0.0
another-package>=2.0.0
```

### Add Custom Code

1. Create new Python files in `custom_databricks_utils/`
2. Update `custom_databricks_utils/__init__.py` to export your functions
3. Rebuild and push the image

Example - add `custom_databricks_utils/data_processor.py`:

```python
def process_dataframe(df):
    """Your custom data processing logic"""
    # Your code here
    return df
```

Then update `__init__.py`:

```python
from .data_processor import process_dataframe

__all__ = [..., 'process_dataframe']
```

### Rebuild and Deploy

```bash
# Build new version
docker build -t databricks-custom-image:1.1.0 .
docker tag databricks-custom-image:1.1.0 YOUR_USERNAME/databricks-custom-image:1.1.0
docker tag databricks-custom-image:1.1.0 YOUR_USERNAME/databricks-custom-image:latest

# Push to Docker Hub
docker push YOUR_USERNAME/databricks-custom-image:1.1.0
docker push YOUR_USERNAME/databricks-custom-image:latest

# Restart Databricks cluster to pull new image
```

## Troubleshooting

### Issue: Docker Build Fails

```bash
# Check Docker is running
docker ps

# Check Dockerfile syntax
docker build --no-cache -t databricks-custom-image:1.0.0 .
```

### Issue: Cannot Import Package in Databricks

1. Verify cluster is using your Docker image (check cluster configuration)
2. Restart the cluster
3. Check cluster logs for errors
4. Verify image was pushed successfully to Docker Hub

### Issue: Permission Denied on GitHub Push

```bash
# Check remote URL
git remote -v

# If using HTTPS, you may need to use Personal Access Token
# Generate at: https://github.com/settings/tokens
```

### Issue: Docker Hub Push Fails

```bash
# Ensure you're logged in
docker login

# Check image name format
docker images | grep databricks-custom-image

# Image name should be: YOUR_USERNAME/databricks-custom-image:tag
```

## 📚 Next Steps

1. ✅ Build and test locally
2. ✅ Push to GitHub
3. ✅ Push to Docker Hub
4. ✅ Deploy to Databricks cluster
5. ✅ Run test notebook
6. 🔧 Customize for your use case
7. 🚀 Use in production!

## 🔗 Useful Links

- **Docker Hub**: https://hub.docker.com
- **Databricks Documentation**: https://docs.databricks.com/clusters/custom-containers.html
- **Your GitHub Repo**: https://github.com/Betolinux/databricks-custom-docker
- **GitHub Actions Docs**: https://docs.github.com/en/actions

## 💡 Tips

- Use version tags for production (`1.0.0`, `1.1.0`) instead of `latest`
- Test locally before pushing to Docker Hub
- Use GitHub Actions for automated builds
- Keep your Docker images lean (remove unnecessary packages)
- Document any custom functionality you add

---

**Happy Databricks-ing! 🎉**

