#checkov:skip=CKV_DOCKER_2: HEALTHCHECK not required - Health checks are implemented downstream of this image

FROM docker.io/library/ubuntu:24.04@sha256:541f4bc68ba6724c7bbf055e3f8e9fd1be134f690a5521a22e7904249ed82f09

LABEL org.opencontainers.image.vendor="Ministry of Justice" \
      org.opencontainers.image.authors="Analytical Platform (analytical-platform@digital.justice.gov.uk)" \
      org.opencontainers.image.title="Airflow Python Base" \
      org.opencontainers.image.description="Airflow Python base image for Analytical Platform" \
      org.opencontainers.image.url="https://github.com/ministryofjustice/analytical-platform-airflow-python-base"

ARG AIRFLOW_RUNTIME_VERSION="default"

ENV CONTAINER_USER="analyticalplatform" \
    CONTAINER_UID="1000" \
    CONTAINER_GROUP="analyticalplatform" \
    CONTAINER_GID="1000" \
    AIRFLOW_RUNTIME="python" \
    AIRFLOW_RUNTIME_VERSION="${AIRFLOW_RUNTIME_VERSION}" \
    ANALYTICAL_PLATFORM_DIRECTORY="/opt/analyticalplatform" \
    DEBIAN_FRONTEND="noninteractive" \
    PIP_BREAK_SYSTEM_PACKAGES="1" \
    AWS_CLI_VERSION="2.42.4" \
    CUDA_VERSION="13.5.0" \
    NVIDIA_DISABLE_REQUIRE="true" \
    NVIDIA_CUDA_COMPAT_VERSION="620.70.10-1ubuntu1" \
    NVIDIA_CUDA_CUDART_VERSION="13.5.76-1" \
    NVIDIA_VISIBLE_DEVICES="all" \
    NVIDIA_DRIVER_CAPABILITIES="compute,utility" \
    UV_VERSION="0.13.10" \
    LD_LIBRARY_PATH="/usr/local/nvidia/lib:/usr/local/nvidia/lib64" \
    PATH="/usr/local/nvidia/bin:/usr/local/cuda/bin:/home/analyticalplatform/.local/bin:${PATH}"

SHELL ["/bin/bash", "-e", "-u", "-o", "pipefail", "-c"]

# User Configuration
RUN <<EOF
userdel --remove --force ubuntu

groupadd \
  --gid ${CONTAINER_GID} \
  ${CONTAINER_GROUP}

useradd \
  --uid ${CONTAINER_UID} \
  --gid ${CONTAINER_GROUP} \
  --create-home \
  --shell /bin/bash \
  ${CONTAINER_USER}
EOF

# Base Configuration
RUN <<EOF
apt-get update --yes

apt-get install --yes \
  "apt=2.8.4ubuntu0.1" \
  "apt-transport-https=2.8.4ubuntu0.1" \
  "libapt-pkg6.0t64=2.8.4ubuntu0.1" \
  "binutils=2.42-4ubuntu2.12" \
  "binutils-common=2.42-4ubuntu2.12" \
  "binutils-x86-64-linux-gnu=2.42-4ubuntu2.12" \
  "libbinutils=2.42-4ubuntu2.12" \
  "libctf-nobfd0=2.42-4ubuntu2.12" \
  "libctf0=2.42-4ubuntu2.12" \
  "libgprofng0=2.42-4ubuntu2.12" \
  "libsframe1=2.42-4ubuntu2.12" \
  "ca-certificates=20261130ubuntu0.24.04.1" \
  "curl=8.5.0-2ubuntu10.18" \
  "libbrotli1=1.1.0-2ubuntu0.1" \
  "libcurl3t64-gnutls=8.5.0-2ubuntu10.18" \
  "libcurl4t64=8.5.0-2ubuntu10.18" \
  "git=1:2.43.0-1ubuntu7.5" \
  "git-man=1:2.43.0-1ubuntu7.5" \
  "krb5-locales=1.20.1-6ubuntu2.13" \
  "libgssapi-krb5-2=1.20.1-6ubuntu2.13" \
  "libk5crypto3=1.20.1-6ubuntu2.13" \
  "libkrb5-3=1.20.1-6ubuntu2.13" \
  "libkrb5support0=1.20.1-6ubuntu2.13" \
  "gzip=1.12-1ubuntu3.2" \
  "gpg=2.4.4-2ubuntu17.7" \
  "gpgconf=2.4.4-2ubuntu17.7" \
  "unzip=6.0-28ubuntu4.1" \
  "jq=1.7.1-3ubuntu0.24.04.4" \
  "libjq1=1.7.1-3ubuntu0.24.04.4" \
  "libaom3=3.8.2-2ubuntu0.2" \
  "libheif1=1.17.6-1ubuntu4.12" \
  "libheif-plugin-aomdec=1.17.6-1ubuntu4.12" \
  "libheif-plugin-aomenc=1.17.6-1ubuntu4.12" \
  "libexpat1=2.6.1-2ubuntu0.10" \
  "libexpat1-dev=2.6.1-2ubuntu0.10" \
  "libgnutls30t64=3.8.3-1.1ubuntu3.6" \
  "libncursesw6=6.4+20240113-1ubuntu2.2" \
  "libtinfo6=6.4+20240113-1ubuntu2.2" \
  "libperl5.38t64=5.38.2-3.2ubuntu0.9" \
  "libc-bin=2.39-0ubuntu8.14" \
  "libc-dev-bin=2.39-0ubuntu8.14" \
  "libc-devtools=2.39-0ubuntu8.14" \
  "libc6=2.39-0ubuntu8.14" \
  "libc6-dev=2.39-0ubuntu8.14" \
  "libsasl2-2=2.1.28+dfsg1-5ubuntu3.2" \
  "libsasl2-modules=2.1.28+dfsg1-5ubuntu3.2" \
  "libsasl2-modules-db=2.1.28+dfsg1-5ubuntu3.2" \
  "libssl3t64=3.0.13-0ubuntu3.18" \
  "libpcre2-8-0=10.42-4ubuntu2.2" \
  "login=1:4.13+dfsg1-4ubuntu3.4" \
  "ncurses-base=6.4+20240113-1ubuntu2.2" \
  "ncurses-bin=6.4+20240113-1ubuntu2.2" \
  "openssl=3.0.13-0ubuntu3.18" \
  "openssh-client=1:9.6p1-3ubuntu13.20" \
  "passwd=1:4.13+dfsg1-4ubuntu3.4" \
  "perl=5.38.2-3.2ubuntu0.9" \
  "perl-base=5.38.2-3.2ubuntu0.9" \
  "perl-modules-5.38=5.38.2-3.2ubuntu0.9" \
  "python3.12=3.12.3-1ubuntu0.19" \
  "python3.12-dev=3.12.3-1ubuntu0.19" \
  "python3.12-minimal=3.12.3-1ubuntu0.19" \
  "libpython3.12-dev=3.12.3-1ubuntu0.19" \
  "libpython3.12-minimal=3.12.3-1ubuntu0.19" \
  "libpython3.12-stdlib=3.12.3-1ubuntu0.19" \
  "libpython3.12t64=3.12.3-1ubuntu0.19" \
  "python3-pip=24.0+dfsg-1ubuntu1.3" \
  "util-linux=2.39.3-9ubuntu6.7" \
  "bsdutils=1:2.39.3-9ubuntu6.7" \
  "libblkid1=2.39.3-9ubuntu6.7" \
  "libmount1=2.39.3-9ubuntu6.7" \
  "libsmartcols1=2.39.3-9ubuntu6.7" \
  "libuuid1=2.39.3-9ubuntu6.7" \
  "mount=2.39.3-9ubuntu6.7" \
  "cpp-13=13.3.0-6ubuntu2~24.04.2" \
  "cpp-13-x86-64-linux-gnu=13.3.0-6ubuntu2~24.04.2cross1" \
  "g++-13=13.3.0-6ubuntu2~24.04.2" \
  "g++-13-x86-64-linux-gnu=13.3.0-6ubuntu2~24.04.2cross1" \
  "gcc-13=13.3.0-6ubuntu2~24.04.2" \
  "gcc-13-base=13.3.0-6ubuntu2~24.04.2" \
  "gcc-13-x86-64-linux-gnu=13.3.0-6ubuntu2~24.04.2cross1" \
  "libgcc-13-dev=13.3.0-6ubuntu2~24.04.2" \
  "libstdc++-13-dev=13.3.0-6ubuntu2~24.04.2" \
  "gcc-14-base=14.2.0-4ubuntu2~24.04.2" \
  "libasan8=14.2.0-4ubuntu2~24.04.2" \
  "libatomic1=14.2.0-4ubuntu2~24.04.2" \
  "libcc1-0=14.2.0-4ubuntu2~24.04.2" \
  "libgcc-s1=14.2.0-4ubuntu2~24.04.2" \
  "libgomp1=14.2.0-4ubuntu2~24.04.2" \
  "libhwasan0=14.2.0-4ubuntu2~24.04.2" \
  "libitm1=14.2.0-4ubuntu2~24.04.2" \
  "liblsan0=14.2.0-4ubuntu2~24.04.2" \
  "libquadmath0=14.2.0-4ubuntu2~24.04.2" \
  "libstdc++6=14.2.0-4ubuntu2~24.04.2" \
  "libtsan2=14.2.0-4ubuntu2~24.04.2" \
  "libubsan1=14.2.0-4ubuntu2~24.04.2"


apt-get clean --yes

rm --force --recursive /var/lib/apt/lists/*

install --directory --owner "${CONTAINER_USER}" --group "${CONTAINER_GROUP}" --mode 0755 "${ANALYTICAL_PLATFORM_DIRECTORY}"
EOF

# AWS CLI
COPY --chown=nobody:nogroup --chmod=0644 src/opt/aws-cli/aws-cli@amazon.com.asc /opt/aws-cli/aws-cli@amazon.com.asc
RUN <<EOF
gpg --import /opt/aws-cli/aws-cli@amazon.com.asc

curl --location --fail-with-body \
  "https://awscli.amazonaws.com/awscli-exe-linux-x86_64-${AWS_CLI_VERSION}.zip.sig" \
  --output "awscliv2.sig"

curl --location --fail-with-body \
  "https://awscli.amazonaws.com/awscli-exe-linux-x86_64-${AWS_CLI_VERSION}.zip" \
  --output "awscliv2.zip"

gpg --verify awscliv2.sig awscliv2.zip

unzip awscliv2.zip

./aws/install

rm --force --recursive awscliv2.sig awscliv2.zip aws
EOF

# NVIDIA CUDA
RUN <<EOF
curl --location --fail-with-body \
  "https://developer.download.nvidia.com/compute/cuda/repos/ubuntu2404/x86_64/3bf863cc.pub" \
  --output "3bf863cc.pub"

cat 3bf863cc.pub | gpg --dearmor --output nvidia.gpg

install -D --owner root --group root --mode 644 nvidia.gpg /etc/apt/keyrings/nvidia.gpg

echo "deb [signed-by=/etc/apt/keyrings/nvidia.gpg] https://developer.download.nvidia.com/compute/cuda/repos/ubuntu2404/x86_64 /" > /etc/apt/sources.list.d/cuda.list

apt-get update --yes

apt-get install --yes \
  "cuda-cudart-13-5=${NVIDIA_CUDA_CUDART_VERSION}" \
  "cuda-compat-13-5=${NVIDIA_CUDA_COMPAT_VERSION}"

echo "/usr/local/nvidia/lib" >> /etc/ld.so.conf.d/nvidia.conf
echo "/usr/local/nvidia/lib64" >> /etc/ld.so.conf.d/nvidia.conf

apt-get clean --yes

rm --force --recursive /var/lib/apt/lists/* 3bf863cc.pub nvidia.gpg
EOF

# uv
RUN <<EOF
curl --location --fail-with-body \
  "https://github.com/astral-sh/uv/releases/download/${UV_VERSION}/uv-x86_64-unknown-linux-gnu.tar.gz" \
  --output uv.tar.gz

tar --extract --file uv.tar.gz

install --owner nobody --group nogroup --mode 0755 uv-x86_64-unknown-linux-gnu/uv /usr/local/bin/uv

install --owner nobody --group nogroup --mode 0755 uv-x86_64-unknown-linux-gnu/uvx /usr/local/bin/uvx

rm --force --recursive uv.tar.gz uv-x86_64-unknown-linux-gnu
EOF

USER ${CONTAINER_UID}
WORKDIR ${ANALYTICAL_PLATFORM_DIRECTORY}
