FROM gradle:7.6.4-jdk17

ENV ANDROID_HOME=/usr/local/android-sdk-linux
ENV ANDROID_SDK_ROOT=/usr/local/android-sdk-linux
ENV ANDROID_SDK_URL=https://google.com
ENV PATH=${PATH}:${ANDROID_HOME}/cmdline-tools/latest/bin:${ANDROID_HOME}/platform-tools

USER root

RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    unzip \
    git \
    build-essential \
    yasm \
    nasm \
    ninja-build \
    pkg-config \
    python3 \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p "${ANDROID_HOME}/cmdline-tools" && \
    cd "${ANDROID_HOME}/cmdline-tools" && \
    curl -fSL -o sdk.zip "${ANDROID_SDK_URL}" && \
    unzip -q sdk.zip && \
    mv cmdline-tools latest && \
    rm sdk.zip

RUN yes | sdkmanager --licenses && \
    sdkmanager --install \
    "platform-tools" \
    "platforms;android-34" \
    "build-tools;34.0.0" \
    "ndk;25.2.9519653" \
    "cmake;3.22.1"

ENV ANDROID_NDK_HOME=${ANDROID_HOME}/ndk/25.2.9519653
ENV NDK=${ANDROID_HOME}/ndk/25.2.9519653

RUN chown -R gradle:gradle ${ANDROID_HOME}

WORKDIR /home/gradle/src

