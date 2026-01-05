#!/bin/bash
# 优化镜像构建脚本
VERSION=${1:-"1.0.0"}
IMAGE_NAME="optimized-webapp"
echo "Building optimized ${IMAGE_NAME}:${VERSION}..."
docker build \
  -f Dockerfile.optimized \
  -t ${IMAGE_NAME}:${VERSION} \
  -t ${IMAGE_NAME}:latest \
  .
echo ""
echo "Optimized build complete!"
echo "Images created:"
echo " - ${IMAGE_NAME}:${VERSION}"
echo " - ${IMAGE_NAME}:latest"
echo ""
echo "Image size:"
docker images ${IMAGE_NAME} --format "table {{.Tag}}\t{{.Size}}"