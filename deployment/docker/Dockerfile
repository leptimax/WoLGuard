FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
ENV PYTHONPATH=.
ENV PIP_BREAK_SYSTEM_PACKAGES=1

WORKDIR /usr/app

ARG ARTIFACT_PATH
COPY ${ARTIFACT_PATH} ./

RUN apt update && apt upgrade -y
RUN apt install python3.12 python3.12-dev python3-pip libpq-dev -y
RUN python3 -m pip install --break-system-packages -U Cython

RUN python3 -m pip install ./dist/*.whl

WORKDIR /usr/app/build-sources/wol_project
