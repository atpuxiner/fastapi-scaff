FROM python:3.12-slim

# 构建信息由 docker-build.sh 通过 --build-arg 注入，再用 ENV 固化进镜像
ARG GIT_COMMIT=unknown
ARG BUILD_TIME=unknown

ENV GIT_COMMIT=${GIT_COMMIT} \
    BUILD_TIME=${BUILD_TIME} \
    PYTHONUNBUFFERED=1 \
    PYTHONPATH=/app \
    TZ=Asia/Shanghai \
    APP_ENV=prod

RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone

WORKDIR /app

# 编译 C/C++/Fortran 扩展所需工具（特定包请自行添加），纯 Python 依赖可省略
# RUN apt-get update && apt-get install -y --no-install-recommends gcc g++ gfortran python3-dev libffi-dev libssl-dev && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip config set global.index-url https://pypi.tuna.tsinghua.edu.cn/simple/ && \
    pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt && \
    rm -f requirements.txt

COPY config ./config
COPY app ./app
COPY celery_app ./celery_app
