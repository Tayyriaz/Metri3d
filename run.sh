#!/bin/bash

# Check if image path is provided
if [ $# -eq 0 ]; then
    echo "❌ Usage: ./run.sh <image_path>"
    echo "📝 Example: ./run.sh test_images/my_image.jpg"
    echo ""
    echo "📁 Available test images:"
    ls -la test_images/ 2>/dev/null || echo "No test_images directory found"
    exit 1
fi

IMAGE_PATH=$1

# Check if image exists
if [ ! -f "$IMAGE_PATH" ]; then
    echo "❌ Image not found: $IMAGE_PATH"
    echo "📁 Available images:"
    ls -la test_images/ 2>/dev/null || echo "No test_images directory found"
    exit 1
fi

echo "🚀 Running Metric3Dv2 on: $IMAGE_PATH"

# Create test directory and copy image
mkdir -p test_images
cp "$IMAGE_PATH" test_images/

# Get image filename
IMAGE_NAME=$(basename "$IMAGE_PATH")

echo "📊 Processing image: $IMAGE_NAME"
echo "⏳ This may take a few minutes..."

# Run inference in Docker container
docker run --rm --gpus all \
    -v "$(pwd)/test_images:/app/test_images" \
    -v "$(pwd)/results:/app/show_dirs" \
    -v "$(pwd)/weight:/app/weight" \
    metric3d:v2 \
    python3 mono/tools/test_scale_cano.py \
    'mono/configs/HourglassDecoder/vit.raft5.small.py' \
    --load-from ./weight/metric_depth_vit_small_800k.pth \
    --test_data_path ./test_images \
    --launcher None

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Inference completed successfully!"
    echo ""
    echo "📁 Results saved in: results/"
    echo "🎯 Generated files:"
    
    # Find the latest results directory
    LATEST_DIR=$(find results -name "vit.raft5.small" -type d 2>/dev/null | head -1)
    if [ -n "$LATEST_DIR" ]; then
        LATEST_RUN=$(ls -t "$LATEST_DIR" 2>/dev/null | head -1)
        if [ -n "$LATEST_RUN" ]; then
            echo "   📊 Depth & Normal maps: results/vit.raft5.small/$LATEST_RUN/vis/"
            echo "   🗺️  3D Point clouds: results/vit.raft5.small/$LATEST_RUN/pcd/"
            echo ""
            echo "🔍 View results:"
            echo "   ls -la results/vit.raft5.small/$LATEST_RUN/vis/"
            echo "   ls -la results/vit.raft5.small/$LATEST_RUN/pcd/"
        fi
    fi
else
    echo "❌ Inference failed!"
    exit 1
fi
