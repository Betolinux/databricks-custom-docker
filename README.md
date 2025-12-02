# Custom Databricks Docker Image

This repository contains a custom Docker image for Databricks clusters with test utilities to verify the installation.

## 📋 Prerequisites

- Docker installed on your local machine
- Databricks workspace with Container Services enabled
- Docker Hub or Azure Container Registry (ACR) account
- Databricks cluster with Runtime 11.0 or higher

## 🏗️ Project Structure

```
Docker_Images/
├── Dockerfile                      # Main Docker image definition
├── requirements.txt                # Python dependencies
├── startup.sh                      # Startup script for the container
├── custom_databricks_utils/        # Custom Python package
│   ├── __init__.py
│   ├── test_utils.py              # Test utilities
│   └── setup.py                   # Package setup
├── .gitignore
├── .dockerignore
└── README.md
```

## 🚀 Quick Start

### 1. Build the Docker Image Locally

```bash
cd /Users/alberto.umana/Desktop/Cursor/Docker_Images

# Build the image
docker build -t databricks-custom-image:1.0.0 .

# Test locally
docker run -it databricks-custom-image:1.0.0 python -c "from custom_databricks_utils import hello_databricks; hello_databricks()"
```

### 2. Push to Docker Hub

```bash
# Login to Docker Hub
docker login

# Tag your image
docker tag databricks-custom-image:1.0.0 YOUR_DOCKERHUB_USERNAME/databricks-custom-image:1.0.0

# Push to Docker Hub
docker push YOUR_DOCKERHUB_USERNAME/databricks-custom-image:1.0.0
```

### 3. Configure Databricks Cluster

1. Go to your Databricks workspace
2. Navigate to **Compute** → **Create Cluster** (or edit existing)
3. In the **Advanced Options** → **Docker** tab
4. Select **Use your own Docker container**
5. Enter your image URL: `YOUR_DOCKERHUB_USERNAME/databricks-custom-image:1.0.0`
6. Start the cluster

### 4. Test on Databricks

Create a new notebook and run:

```python
# Test 1: Import and verify installation
from custom_databricks_utils import verify_installation

result = verify_installation()
print(result)

# Test 2: Hello message
from custom_databricks_utils import hello_databricks

hello_databricks()

# Test 3: Get cluster info
from custom_databricks_utils import get_cluster_info

cluster_info = get_cluster_info()
for key, value in cluster_info.items():
    print(f"{key}: {value}")

# Test 4: Custom function
from custom_databricks_utils import test_custom_function

data = {"test": "data", "value": 123}
result = test_custom_function(data)
print(result)
```

## 🔧 Customization

### Add Custom Python Packages

Edit `requirements.txt` to add more packages:

```txt
your-custom-package>=1.0.0
another-package>=2.0.0
```

### Add Custom Code

1. Add your Python modules to `custom_databricks_utils/`
2. Update `custom_databricks_utils/__init__.py` to export them
3. Rebuild the Docker image

### Environment Variables

Set custom environment variables in the `Dockerfile`:

```dockerfile
ENV YOUR_CUSTOM_VAR="value"
ENV ANOTHER_VAR="another_value"
```

## 📊 What's Included

- **Base Image**: Databricks standard runtime
- **Custom Python Package**: `custom_databricks_utils` with test utilities
- **Additional Libraries**: pandas, numpy, pyarrow, matplotlib, seaborn
- **Environment Variables**: Tracking installation status and version
- **Startup Script**: Custom initialization logic

## 🧪 Testing

### Local Testing

```bash
# Run tests locally
docker run -it databricks-custom-image:1.0.0 /bin/bash

# Inside the container
python -c "from custom_databricks_utils import verify_installation; print(verify_installation())"
```

### Databricks Testing

Run the test code in the Quick Start section (step 4) in a Databricks notebook.

## 🔐 GitHub Setup

### 1. Initialize Git Repository

```bash
cd /Users/alberto.umana/Desktop/Cursor/Docker_Images

git init
git add .
git commit -m "Initial commit: Custom Databricks Docker image"
```

### 2. Create GitHub Repository

1. Go to https://github.com/Betolinux
2. Click **New repository**
3. Name it: `databricks-custom-docker`
4. Don't initialize with README (you already have one)
5. Create repository

### 3. Push to GitHub

```bash
# Add remote
git remote add origin https://github.com/Betolinux/databricks-custom-docker.git

# Push code
git branch -M main
git push -u origin main
```

## 🔄 CI/CD with GitHub Actions (Optional)

Create `.github/workflows/docker-build.yml`:

```yaml
name: Build and Push Docker Image

on:
  push:
    branches: [ main ]
    tags: [ 'v*' ]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      
      - name: Login to Docker Hub
        uses: docker/login-action@v2
        with:
          username: ${{ secrets.DOCKERHUB_USERNAME }}
          password: ${{ secrets.DOCKERHUB_TOKEN }}
      
      - name: Build and push
        uses: docker/build-push-action@v4
        with:
          context: .
          push: true
          tags: |
            yourusername/databricks-custom-image:latest
            yourusername/databricks-custom-image:${{ github.sha }}
```

## 📚 Additional Resources

- [Databricks Container Services Documentation](https://docs.databricks.com/clusters/custom-containers.html)
- [Docker Best Practices](https://docs.docker.com/develop/dev-best-practices/)
- [Databricks Runtime Releases](https://docs.databricks.com/release-notes/runtime/releases.html)

## 🤝 Contributing

Feel free to submit issues or pull requests to improve this Docker image.

## 📝 License

MIT License - feel free to use and modify as needed.

## 👤 Author

Alberto Umana - [GitHub](https://github.com/Betolinux)

---

**Note**: Make sure to replace `YOUR_DOCKERHUB_USERNAME` with your actual Docker Hub username throughout this README and in your commands.

