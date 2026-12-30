#!/bin/bash

# =================== Configuration Variables ===================
IMAGE_NAME="fastapi-scaff"
IMAGE_DEFAULT_TAG="$(date +'%y.%m%d').$(git rev-parse --short=7 HEAD 2>/dev/null || echo unknown)"

# Dockerfile and build context
DOCKERFILE_PATH="./Dockerfile"
DOCKERFILE_CONTEXT="./"

# 构建信息：注入镜像 ENV，运行时 env | grep GIT_COMMIT 或 os.getenv("GIT_COMMIT") 即可定位代码版本
GIT_COMMIT="$(git rev-parse HEAD 2>/dev/null || echo unknown)"
BUILD_TIME="$(date -u +'%Y-%m-%dT%H:%M:%SZ')"

# ================ User Input for Tag ==================
echo "Current image name: $IMAGE_NAME"
read -p "Please enter the image tag to build [default: $IMAGE_DEFAULT_TAG]: " IMAGE_TAG_INPUT

if [ -z "$IMAGE_TAG_INPUT" ]; then
    IMAGE_TAG="$IMAGE_DEFAULT_TAG"
else
    IMAGE_TAG="$IMAGE_TAG_INPUT"
fi

# ================ Build Image ==================
echo "=> Building image: $IMAGE_NAME:$IMAGE_TAG using Dockerfile: $DOCKERFILE_PATH"
echo "=> Commit: $GIT_COMMIT"
echo "=> Build time: $BUILD_TIME"

docker build -f "$DOCKERFILE_PATH" \
  --build-arg GIT_COMMIT="$GIT_COMMIT" \
  --build-arg BUILD_TIME="$BUILD_TIME" \
  -t "$IMAGE_NAME:$IMAGE_TAG" "$DOCKERFILE_CONTEXT"

if [ $? -ne 0 ]; then
    echo "Docker build failed!"
    exit 1
fi

echo "Image built successfully: $IMAGE_NAME:$IMAGE_TAG"
