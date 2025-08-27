#!/bin/bash

echo "🚀 Building Metric3Dv2 Docker Image..."

# Build the Docker image
docker build -t metric3d:v2 .

if [ $? -eq 0 ]; then
    echo "✅ Docker image built successfully!"
    echo "📦 Image name: metric3d:v2"
    echo ""
    echo "🎯 Next steps:"
    echo "1. Place your test images in the test_images/ directory"
    echo "2. Run: ./run.sh your_image.jpg"
    echo ""
    echo "📁 Or run interactively: docker run -it --gpus all -v \$(pwd)/test_images:/app/test_images metric3d:v2"
else
    echo "❌ Docker build failed!"
    exit 1
fi
