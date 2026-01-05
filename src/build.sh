#!/bin/bash
VERSION=${1:-"1.0.0"}
IMAGE_NAME="basic-webapp"
echo "Building ${IMAGE_NAME}:${VERSION}..."
docker build \
  -f Dockerfile.basic \
  -t ${IMAGE_NAME}:${VERSION} \
  -t ${IMAGE_NAME}:latest \
  .
echo ""
echo "Build complete!"
echo "Images created:"
echo " - ${IMAGE_NAME}:${VERSION}"
echo " - ${IMAGE_NAME}:latest"
echo ""
echo "Image size:"
docker images ${IMAGE_NAME} --format "table {{.Tag}}\t{{.Size}}"