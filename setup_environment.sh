#!/bin/bash

# DeepSeek-OCR 环境安装脚本 (使用 conda)
echo "开始设置 DeepSeek-OCR 环境..."

# 检查 conda 是否安装
if ! command -v conda &> /dev/null; then
    echo "conda 未安装，请先安装 Anaconda 或 Miniconda"
    echo "下载地址：https://docs.conda.io/en/latest/miniconda.html"
    exit 1
fi

echo "创建 conda 虚拟环境..."
conda create -n deepseek-ocr python=3.12.9 -y

echo "初始化 conda..."
eval "$(conda shell.bash hook)"

echo "激活环境..."
conda activate deepseek-ocr

echo "安装 PyTorch..."
pip install torch==2.6.0 torchvision==0.21.0 torchaudio==2.6.0 --index-url https://download.pytorch.org/whl/cu118

echo "检查是否存在本地 vLLM wheel 文件..."
if [ -f "vllm-0.8.5+cu118-cp38-abi3-manylinux1_x86_64.whl" ]; then
    echo "安装本地 vLLM wheel 文件..."
    pip install vllm-0.8.5+cu118-cp38-abi3-manylinux1_x86_64.whl
else
    echo "未找到本地 vLLM wheel 文件，请先下载 vllm-0.8.5 wheel 文件"
    echo "下载地址：https://github.com/vllm-project/vllm/releases/tag/v0.8.5"
    wget https://github.com/vllm-project/vllm/releases/download/v0.8.5/vllm-0.8.5+cu118-cp38-abi3-manylinux1_x86_64.whl
    pip install vllm-0.8.5+cu118-cp38-abi3-manylinux1_x86_64.whl
fi

echo "安装项目依赖..."
if [ -f "requirements.txt" ]; then
    pip install -r requirements.txt
else
    echo "未找到 requirements.txt，手动安装依赖包..."
    pip install transformers tokenizers PyMuPDF img2pdf einops easydict addict Pillow numpy
fi

echo "安装 flash-attention..."
pip install flash-attn==2.7.3 --no-build-isolation

echo "环境安装完成！"
echo "请运行以下命令激活环境："
echo "conda activate deepseek-ocr"