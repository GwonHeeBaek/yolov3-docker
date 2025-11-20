FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

# 필요한 패키지 설치
RUN apt-get update && \
    apt-get install -y \
        build-essential \
        git \
        wget \
        libopencv-dev \
        pkg-config \
        && rm -rf /var/lib/apt/lists/*

# 작업 디렉토리
WORKDIR /opt

# darknet 소스 코드 클론
RUN git clone https://github.com/pjreddie/darknet.git

WORKDIR /opt/darknet


RUN make

# YOLOv3 weight 다운로드
RUN wget https://data.pjreddie.com/files/yolov3.weights

# URL 받아서 실행하는 스크립트 넣기
COPY run_yolo.sh /opt/darknet/run_yolo.sh
RUN chmod +x /opt/darknet/run_yolo.sh

# 컨테이너 실행 시: URL 인자를 받아서 YOLOv3 실행
ENTRYPOINT ["/opt/darknet/run_yolo.sh"]
