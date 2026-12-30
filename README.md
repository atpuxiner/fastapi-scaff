# fastapi-scaff

[English](https://github.com/atpuxiner/fastapi-scaff/blob/main/README.md) | [简体中文](https://github.com/atpuxiner/fastapi-scaff/blob/main/README.zh.md)

FastAPI scaffolding tool — generate project, API endpoints or template instantly to simplify development.

## What is this?

- by: axiner
- fastapi-scaff
- A scaffold for FastAPI projects:
  - `new`: create a project
  - `add`: add one or more APIs (comma-separated)
  - `tpl`: integrate templates into an existing project
  - About the generated project:
    - auto init project (conf, db, log...)
    - auto register router
    - auto add middleware/exceptions
    - integrated api-key/jwt
    - integrated sqlalchemy
    - integrated migration
    - integrated celery
    - integrated docker
    - ...
  - More documents: [Read more](https://blog.csdn.net/atpuxiner/article/details/144291336?fromshare=blogdetail&sharetype=blogdetail&sharerId=144291336&sharerefer=PC&sharesource=atpuxiner&sharefrom=from_link)

## Project template

- Architecture: ASM
  - A: api
  - S: services
  - M: models
- Flow: `main.py` (app) - core (middleware) - api - services - models
- Layout:
  - The naming has been finalized after multiple revisions, making it concise and easy to understand.
  - Some modules are integrated via the following methods:
    - Flexibly enable modules (database, loguru, redis, etc.) through parameters when creating a project with `new`.
    - Easily integrate templates (celery, docker, swarm, etc.) into existing projects with the `tpl` command.

  ```
  └── fastapi-scaff
      ├── app                         (application)
      │   ├── api                     ├── (api)
      │   │   └── v1                  │   └── (version 1)
      │   ├── core                    ├── (core)
      │   │   ├── conf                │   ├── (config)
      │   │   ├── db                  │   ├── (database)
      │   │   ├── log                 │   ├── (log)
      │   │   └── ...                 │   └── (...)
      │   ├── models                  ├── (models)
      │   ├── services                ├── (business logic)
      │   ├── utils                   ├── (utilities)
      │   └── main.py                 └── (entry point)
      ├── celery_app                  (async application)
      ├── config                      (config directory)
      ├── docs                        (docs directory)
      ├── tests                       (tests directory)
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

- 【Other】
  - `light`: create and view with `-t light`
  - `tiny`: create and view with `-t tiny`
  - `single`: create and view with `-t single`

## Installation

Install with pip (Python >= 3.11):

```bash
pip install fastapi-scaff
```

## Scaff usage

- 1）Help
  - `fastapi-scaff -h`
- 2）Create a new project
  - `fastapi-scaff new <myproj>`
  - **light**: `fastapi-scaff new <myproj> -t light`
  - **tiny**: `fastapi-scaff new <myproj> -t tiny`
  - **single**: `fastapi-scaff new <myproj> -t single`
- 3）Add APIs
  - `cd` to the project root directory
  - `fastapi-scaff add <myapi>`
  - Multiple APIs: `fastapi-scaff add <myapi1>,<myapi2>`
- x）Integrate celery
  - **New project**: `fastapi-scaff new <myproj> --celery`
  - **Existing project**: `fastapi-scaff tpl celery -p <mycelery>`

## Project run

- 1）`cd` to the project root directory
- 2）Modify the configuration, such as the database settings
- 3）`pip install -r requirements.txt`
- 4）`python runserver.py`
  - More parameters:
    - about uvicorn: [click here](https://uvicorn.dev/)
    - about gunicorn: [click here](https://gunicorn.org/quickstart/)
- x）Migration
  - Create a project with migration support: `fastapi-scaff new <myproj> --migration`
  - Execution commands (run before server startup):
    - generate: `python runmigration.py generate init`
    - upgrade: `python runmigration.py upgrade`
  - about alembic: [click here](https://alembic.sqlalchemy.org/en/latest/)
- x）Docker
  - Project files:
    - `Dockerfile*`
    - `docker-build.sh` (default Dockerfile)
    - `docker-compose.yaml`
  - about docker: [click here](https://docs.docker.com/get-started/)

## License

This project is released under the MIT License (MIT). See [LICENSE](https://github.com/atpuxiner/fastapi-scaff/blob/main/LICENSE).

---

## ☕ Buy Me a Coffee

Enjoy open source, and thanks for the support.

If this project helps you, Buy Me a Coffee :)

![](https://cdn.jsdelivr.net/gh/atpuxiner/fastapi-scaff@main/BuyMeaCoffee.jpg)
