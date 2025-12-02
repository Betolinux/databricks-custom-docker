# Databricks Container Services - Custom Docker Image
# Base image - Use the Databricks standard runtime base image
FROM databricksruntime/standard:latest

# Metadata
LABEL maintainer="alberto.umana@example.com"
LABEL description="Custom Databricks Docker image with test utilities"
LABEL version="1.0.0"

# Set working directory
WORKDIR /databricks/driver

# Copy custom Python package
COPY custom_databricks_utils /databricks/driver/custom_databricks_utils

# Copy requirements file
COPY requirements.txt /databricks/driver/requirements.txt

# Install custom Python packages
RUN pip install --upgrade pip && \
    pip install -r /databricks/driver/requirements.txt

# Install the custom package
RUN pip install -e /databricks/driver/custom_databricks_utils

# Set environment variables for testing
ENV CUSTOM_DOCKER_INSTALLED="true"
ENV CUSTOM_DOCKER_VERSION="1.0.0"

# Add custom startup script (optional)
COPY startup.sh /databricks/driver/startup.sh
RUN chmod +x /databricks/driver/startup.sh

# Verify installations
RUN python -c "import custom_databricks_utils; print('Custom package installed successfully!')"

# Default command
CMD ["/bin/bash"]

