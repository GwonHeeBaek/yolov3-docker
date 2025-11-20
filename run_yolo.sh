#!/usr/bin/env bash
set -e

if [ -z "$1" ]; then
  echo "사용법: docker run <이미지이름> <이미지_URL_또는_파일경로>"
  exit 1
fi

INPUT="$1"

if [[ "$INPUT" == http* ]]; then
  echo "[run_yolo] URL에서 이미지 다운로드 중: $INPUT"
  wget -O input.jpg "$INPUT"
  IMG_PATH="input.jpg"
else
  IMG_PATH="$INPUT"
fi

echo "[run_yolo] YOLOv3 실행..."
cd /opt/darknet
./darknet detect cfg/yolov3.cfg yolov3.weights "$IMG_PATH"
