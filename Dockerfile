FROM nvidia/cuda:11.8.0-devel-ubuntu22.04

# Set environment variables
ENV DEBIAN_FRONTEND=noninteractive
ENV PYTHONUNBUFFERED=1
ENV CUDA_HOME=/usr/local/cuda
ENV PATH=${CUDA_HOME}/bin:${PATH}
ENV LD_LIBRARY_PATH=${CUDA_HOME}/lib64:${LD_LIBRARY_PATH}

# Install system dependencies
RUN apt-get update && apt-get install -y \
    python3 \
    python3-pip \
    python3-dev \
    git \
    wget \
    curl \
    libgl1-mesa-glx \
    libglib2.0-0 \
    libsm6 \
    libxext6 \
    libxrender-dev \
    libgomp1 \
    libgcc-s1 \
    && rm -rf /var/lib/apt/lists/*

# Create app directory
WORKDIR /app

# Copy requirements first for better caching
COPY requirements_v2.txt .

# Install Python dependencies
RUN pip3 install --no-cache-dir --upgrade pip setuptools wheel && \
    pip3 install --no-cache-dir torch torchvision --index-url https://download.pytorch.org/whl/cu118 && \
    pip3 install --no-cache-dir -r requirements_v2.txt

# Copy the entire project
COPY . .

# Create directories for weights and results
RUN mkdir -p weight show_dirs

# Download pretrained weights
RUN wget -O weight/metric_depth_vit_small_800k.pth "https://drive.google.com/uc?id=1YfmvXwpWmhLg3jSxnhT7LvY0yawlXcr_&confirm=t" || \
    curl -L -o weight/metric_depth_vit_small_800k.pth "https://drive.google.com/uc?id=1YfmvXwpWmhLg3jSxnhT7LvY0yawlXcr_&confirm=t"

# Create test directory
RUN mkdir -p test_images

# Set permissions
RUN chmod +x *.sh

# Default command
CMD ["/bin/bash"]
