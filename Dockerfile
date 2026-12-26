FROM python:3.8

ENV PYTHONUNBUFFERED 1
ENV UV_COMPILE_BYTECODE=1

WORKDIR /code

COPY pyproject.toml uv.lock ./

RUN pip install uv && \
    uv export --frozen --no-dev --no-emit-project --format requirements-txt > requirements.txt && \
    uv pip sync --system --no-cache requirements.txt && \
    rm requirements.txt


USER root

COPY manage.py manage.py
COPY flowcluster flowcluster/
COPY bin bin/

RUN DEBUG=1 python manage.py collectstatic --noinput
