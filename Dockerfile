FROM python:3.8

ENV PYTHONUNBUFFERED 1
ENV UV_COMPILE_BYTECODE=1

WORKDIR /code

COPY pyproject.toml uv.lock ./

RUN pip install uv && \
    uv sync --frozen --no-cache --system --no-dev


USER root

COPY manage.py manage.py
COPY flowcluster flowcluster/
COPY bin bin/

RUN DEBUG=1 python manage.py collectstatic --noinput
