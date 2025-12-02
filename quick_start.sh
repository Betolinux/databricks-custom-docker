#!/bin/bash

# Quick Start Script for Databricks Custom Docker Image
# This script helps you build, test, and push your custom Docker image

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
IMAGE_NAME="databricks-custom-image"
IMAGE_VERSION="1.0.0"

echo -e "${BLUE}╔════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║  Databricks Custom Docker Image - Quick Start         ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════════╝${NC}"
echo ""

# Function to print status messages
print_status() {
    echo -e "${GREEN}✓${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

print_info() {
    echo -e "${YELLOW}ℹ${NC} $1"
}

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    print_error "Docker is not installed. Please install Docker first."
    exit 1
fi

print_status "Docker is installed"

# Check if Docker daemon is running
if ! docker ps &> /dev/null; then
    print_error "Docker daemon is not running. Please start Docker."
    exit 1
fi

print_status "Docker daemon is running"
echo ""

# Menu
echo "What would you like to do?"
echo "1) Build Docker image locally"
echo "2) Test Docker image locally"
echo "3) Push to Docker Hub"
echo "4) Initialize Git repository"
echo "5) Full workflow (Build → Test → Git → Docker Hub)"
echo "0) Exit"
echo ""
read -p "Enter your choice (0-5): " choice

case $choice in
    1)
        echo -e "\n${BLUE}Building Docker image...${NC}"
        docker build -t ${IMAGE_NAME}:${IMAGE_VERSION} .
        docker tag ${IMAGE_NAME}:${IMAGE_VERSION} ${IMAGE_NAME}:latest
        print_status "Docker image built successfully: ${IMAGE_NAME}:${IMAGE_VERSION}"
        ;;
    
    2)
        echo -e "\n${BLUE}Testing Docker image...${NC}"
        echo ""
        echo "Test 1: Hello Databricks"
        docker run -it ${IMAGE_NAME}:latest python -c "from custom_databricks_utils import hello_databricks; hello_databricks()"
        echo ""
        echo "Test 2: Verify Installation"
        docker run -it ${IMAGE_NAME}:latest python -c "from custom_databricks_utils import verify_installation; import json; print(json.dumps(verify_installation(), indent=2))"
        echo ""
        print_status "All tests completed"
        ;;
    
    3)
        echo -e "\n${BLUE}Pushing to Docker Hub...${NC}"
        read -p "Enter your Docker Hub username: " dockerhub_username
        
        # Check if logged in
        if ! docker info | grep -q "Username: ${dockerhub_username}"; then
            print_info "Logging in to Docker Hub..."
            docker login
        fi
        
        # Tag image
        docker tag ${IMAGE_NAME}:${IMAGE_VERSION} ${dockerhub_username}/${IMAGE_NAME}:${IMAGE_VERSION}
        docker tag ${IMAGE_NAME}:${IMAGE_VERSION} ${dockerhub_username}/${IMAGE_NAME}:latest
        
        # Push image
        docker push ${dockerhub_username}/${IMAGE_NAME}:${IMAGE_VERSION}
        docker push ${dockerhub_username}/${IMAGE_NAME}:latest
        
        print_status "Image pushed successfully to Docker Hub"
        echo ""
        print_info "Your image URL: ${dockerhub_username}/${IMAGE_NAME}:latest"
        print_info "Use this URL in your Databricks cluster configuration"
        ;;
    
    4)
        echo -e "\n${BLUE}Initializing Git repository...${NC}"
        
        if [ -d .git ]; then
            print_info "Git repository already initialized"
        else
            git init
            print_status "Git repository initialized"
        fi
        
        git add .
        git commit -m "Initial commit: Custom Databricks Docker image" || true
        
        read -p "Enter your GitHub username [Betolinux]: " github_username
        github_username=${github_username:-Betolinux}
        
        read -p "Enter repository name [databricks-custom-docker]: " repo_name
        repo_name=${repo_name:-databricks-custom-docker}
        
        git branch -M main
        git remote add origin https://github.com/${github_username}/${repo_name}.git || true
        
        print_status "Git configured"
        echo ""
        print_info "Create the repository on GitHub first, then run:"
        echo "    git push -u origin main"
        ;;
    
    5)
        echo -e "\n${BLUE}Running full workflow...${NC}\n"
        
        # Build
        echo -e "${BLUE}Step 1/4: Building Docker image...${NC}"
        docker build -t ${IMAGE_NAME}:${IMAGE_VERSION} .
        docker tag ${IMAGE_NAME}:${IMAGE_VERSION} ${IMAGE_NAME}:latest
        print_status "Docker image built"
        echo ""
        
        # Test
        echo -e "${BLUE}Step 2/4: Testing Docker image...${NC}"
        docker run -it ${IMAGE_NAME}:latest python -c "from custom_databricks_utils import verify_installation; print('✅ Tests passed!')" 
        print_status "Tests passed"
        echo ""
        
        # Git
        echo -e "${BLUE}Step 3/4: Setting up Git...${NC}"
        if [ ! -d .git ]; then
            git init
        fi
        git add .
        git commit -m "Custom Databricks Docker image v${IMAGE_VERSION}" || true
        print_status "Git configured"
        echo ""
        
        # Docker Hub
        echo -e "${BLUE}Step 4/4: Pushing to Docker Hub...${NC}"
        read -p "Enter your Docker Hub username: " dockerhub_username
        
        docker login
        docker tag ${IMAGE_NAME}:${IMAGE_VERSION} ${dockerhub_username}/${IMAGE_NAME}:${IMAGE_VERSION}
        docker tag ${IMAGE_NAME}:${IMAGE_VERSION} ${dockerhub_username}/${IMAGE_NAME}:latest
        docker push ${dockerhub_username}/${IMAGE_NAME}:${IMAGE_VERSION}
        docker push ${dockerhub_username}/${IMAGE_NAME}:latest
        
        print_status "All steps completed successfully!"
        echo ""
        echo -e "${GREEN}╔════════════════════════════════════════════════════════╗${NC}"
        echo -e "${GREEN}║  Your Docker image is ready to use in Databricks!     ║${NC}"
        echo -e "${GREEN}╚════════════════════════════════════════════════════════╝${NC}"
        echo ""
        print_info "Image URL: ${dockerhub_username}/${IMAGE_NAME}:latest"
        print_info "Use this URL in your Databricks cluster Docker configuration"
        ;;
    
    0)
        echo "Exiting..."
        exit 0
        ;;
    
    *)
        print_error "Invalid choice"
        exit 1
        ;;
esac

echo ""
echo -e "${GREEN}Done!${NC}"

