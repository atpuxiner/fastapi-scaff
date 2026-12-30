# fastapi-scaff

[English](https://github.com/atpuxiner/fastapi-scaff/blob/main/README.md) | [简体中文](https://github.com/atpuxiner/fastapi-scaff/blob/main/README.zh.md)

FastAPI 脚手架工具 —— 一键生成项目、API 接口或模板，简化开发。

## 这是什么？

- by: axiner
- fastapi-scaff
- 这是一个 fastapi 脚手架：
  - `new`：创建项目
  - `add`：添加一个或多个接口（逗号分隔）
  - `tpl`：将模板集成到已有项目
  - 关于生成的项目：
    - 自动初始化项目（conf, db, log...）
    - 自动注册路由
    - 自动添加中间件/异常
    - 集成 api-key/jwt
    - 集成 sqlalchemy
    - 集成 migration
    - 集成 celery
    - 集成 docker
    - ...
  - 更多文档：[请点击链接](https://blog.csdn.net/atpuxiner/article/details/144291336?fromshare=blogdetail&sharetype=blogdetail&sharerId=144291336&sharerefer=PC&sharesource=atpuxiner&sharefrom=from_link)

## 项目模板

- 架构：ASM
  - A api
  - S services
  - M models
- 流程：main.py(app) - core(middleware) - api - services - models
- 目录结构：
  - 命名经过多次修订敲定，简洁易懂。
  - 部分模块通过以下方式集成：
    - 使用 new 创建项目时，通过参数灵活启用模块（数据库、loguru、redis 等）。
    - 使用 tpl 命令，将模板（celery、docker、swarm 等）轻松集成到已有项目中。

  ```
  └── fastapi-scaff
      ├── app                         (应用)
      │   ├── api                     ├── (接口)
      │   │   └── v1                  │   └── (版本1)
      │   ├── core                    ├── (基础)
      │   │   ├── conf                │   ├── (配置)
      │   │   ├── db                  │   ├── (数据库)
      │   │   ├── log                 │   ├── (日志)
      │   │   └── ...                 │   └── (...)
      │   ├── models                  ├── (数据模型)
      │   ├── services                ├── (业务逻辑)
      │   ├── utils                   ├── (工具集)
      │   └── main.py                 └── (主入口)
      ├── celery_app                  (异步应用)
      ├── config                      (配置目录)
      ├── docs                        (文档目录)
      ├── tests                       (测试目录)
      ├── .dockerignore
      ├── .gitignore
      ├── .python-version
      ├── docker-build.sh
      ├── docker-compose.yaml
      ├── Dockerfile
      ├── LICENSE
      ├── README.md
      ├── requirements.txt
      └── runserver.py
  ```

- 【其他类型】
  - light：使用 `-t light` 创建并查看
  - tiny：使用 `-t tiny` 创建并查看
  - single：使用 `-t single` 创建并查看

## 安装

使用 pip 安装（Python >= 3.11）：

```bash
pip install fastapi-scaff
```

## 脚手架使用

- 1）帮助文档
  - `fastapi-scaff -h`
- 2）创建项目
  - `fastapi-scaff new <myproj>`
  - **light**: `fastapi-scaff new <myproj> -t light`
  - **tiny**: `fastapi-scaff new <myproj> -t tiny`
  - **single**: `fastapi-scaff new <myproj> -t single`
- 3）添加接口
  - `cd` 到项目根目录
  - `fastapi-scaff add <myapi>`
  - 多个接口：`fastapi-scaff add <myapi1>,<myapi2>`
- x）集成 celery
  - **新建项目**：`fastapi-scaff new <myproj> --celery`
  - **已有项目**：`fastapi-scaff tpl celery -p <mycelery>`

## 项目运行

- 1）cd 到项目根目录
- 2）修改配置，例如数据库配置
- 3）`pip install -r requirements.txt`
- 4）`python runserver.py`
  - 更多参数参见：
    - uvicorn：[点击这里](https://uvicorn.dev/)
    - gunicorn：[点击这里](https://gunicorn.org/quickstart/)
- x）数据库迁移
  - 创建带迁移支持的项目：`fastapi-scaff new <myproj> --migration`
  - 执行命令（服务启动前运行）：
    - 生成：`python runmigration.py generate init`
    - 升级：`python runmigration.py upgrade`
  - alembic：[点击这里](https://alembic.sqlalchemy.org/en/latest/)
- x）docker
  - 项目文件：
    - `Dockerfile*`
    - `docker-build.sh`（默认 Dockerfile）
    - `docker-compose.yaml`
  - docker：[点击这里](https://docs.docker.com/get-started/)

## 许可证

本项目基于 MIT 协议开源，详见 [LICENSE](https://github.com/atpuxiner/fastapi-scaff/blob/main/LICENSE)。

---

## ☕ 请我喝咖啡

享受开源，也感谢支持。

如果本项目对您有用，Buy Me a Coffee :)

![](https://cdn.jsdelivr.net/gh/atpuxiner/fastapi-scaff@main/BuyMeaCoffee.jpg)
