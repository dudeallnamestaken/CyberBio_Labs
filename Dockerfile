# 1. TEMEL KATMAN: NVIDIA ve Ubuntu
FROM nvidia/cuda:12.1.1-cudnn8-runtime-ubuntu22.04

# 2. SİSTEM VE GRAFİK KÜTÜPHANELERİ (Hepsi Eklendi)
RUN apt-get update && apt-get install -y \
    python3 \
    python3-pip \
    wget \
    git \
    libgl1 \
    libglib2.0-0 \
    libsm6 \
    libxext6 \
    libxrender-dev \
    libxcb-cursor0 \
    libxcb-xinerama0 \
    libxkbcommon-x11-0 \
    libx11-xcb1 \
    libxcb-util1 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Pip güncelle
RUN pip3 install --upgrade pip

# 3. YAPAY ZEKA KATMANLARI (Cache kullansın diye ayırdık)
# PyTorch
RUN pip3 install --no-cache-dir torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu121

# ONNX Runtime
RUN pip3 install --no-cache-dir onnxruntime-gpu

# Uygulama Paketleri
RUN pip3 install --no-cache-dir ultralytics opencv-python

CMD ["bash"]
