# 🐳 Metric3Dv2 Docker Setup

## 🚀 Quick Start (तेज़ शुरुआत)

### 1. Build Docker Image (Docker इमेज बनाएं)
```bash
chmod +x build.sh run.sh
./build.sh
```

### 2. Test an Image (इमेज टेस्ट करें)
```bash
./run.sh path/to/your/image.jpg
```

## 📁 File Structure (फ़ाइल संरचना)

```
Metric3D/
├── Dockerfile              # Docker configuration
├── build.sh               # Build script
├── run.sh                 # Run inference script
├── docker-compose.yml     # Docker compose file
├── test_images/           # Put your test images here
├── results/               # Results will be saved here
└── weight/                # Pretrained weights
```

## 🔧 Usage (उपयोग)

### Build Image (इमेज बनाएं)
```bash
./build.sh
```

### Test Single Image (एक इमेज टेस्ट करें)
```bash
./run.sh my_image.jpg
```

### Interactive Mode (इंटरैक्टिव मोड)
```bash
docker run -it --gpus all \
  -v $(pwd)/test_images:/app/test_images \
  -v $(pwd)/results:/app/show_dirs \
  metric3d:v2
```

### Using Docker Compose (Docker Compose का उपयोग)
```bash
docker-compose up -d
docker-compose exec metric3d bash
```

## 📊 Results (परिणाम)

After running inference, results will be saved in:
- **Depth & Normal Maps**: `results/vit.raft5.small/TIMESTAMP/vis/`
- **3D Point Clouds**: `results/vit.raft5.small/TIMESTAMP/pcd/`

## 🎯 Supported Image Formats (समर्थित इमेज फ़ॉर्मेट)

- `.jpg`
- `.jpeg` 
- `.png`

## ⚠️ Requirements (आवश्यकताएं)

- Docker with NVIDIA GPU support
- NVIDIA Container Toolkit
- CUDA 12.1 compatible GPU

## 🆘 Troubleshooting (समस्या समाधान)

### GPU Not Found
```bash
nvidia-smi  # Check GPU
docker run --rm --gpus all nvidia/cuda:12.1-base-ubuntu22.04 nvidia-smi
```

### Permission Issues
```bash
sudo chmod +x *.sh
```

### Build Issues
```bash
docker system prune -a  # Clean Docker cache
./build.sh
```

## 🌟 Features (विशेषताएं)

- ✅ **Metric Depth Estimation** (मीट्रिक गहराई अनुमान)
- ✅ **Surface Normal Prediction** (सतह सामान्य भविष्यवाणी)
- ✅ **3D Point Cloud Generation** (3D पॉइंट क्लाउड जनरेशन)
- ✅ **Zero-shot Inference** (ज़ीरो-शॉट अनुमान)
- ✅ **GPU Acceleration** (GPU त्वरण)

## 📞 Support (सहायता)

If you face any issues, check:
1. Docker and NVIDIA Container Toolkit installation
2. GPU compatibility
3. Image format support
4. File permissions
