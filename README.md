# docker-image

个人整理一些基础镜像

## 登录

```shell
docker login -u jackkke
dckr_
pat_
JHGmnyxmNTm5DkHMhnkYcx1Q2sI
<- 错的
docker run --privileged --rm tonistiigi/binfmt --install all
```

## 构建 OpenJDK 并推送

```shell
docker buildx build --build-arg ALPINE_VERSION=3.23.2 --build-arg MAJOR_VERSION=8 --build-arg FULL_VERSION=8.452.09-r0 --build-arg SHORT_VERSION=8.452.09 --platform linux/amd64,linux/arm64,linux/arm/v7 -t jackkke/openjdk:8.452.09-jdk-alpine -t jackkke/openjdk:8-jdk-alpine -f openjdk/Dockerfile --push ./openjdk
docker buildx build --build-arg ALPINE_VERSION=3.23.2 --build-arg MAJOR_VERSION=8 --build-arg FULL_VERSION=8.452.09-r0 --build-arg SHORT_VERSION=8.452.09 --platform linux/amd64,linux/arm64,linux/arm/v7 -t jackkke/openjdk:8.452.09-jre-alpine -t jackkke/openjdk:8-jre-alpine -f openjdk-jre/Dockerfile --push ./openjdk-jre
```

## 构建 Iandsec

```shell
docker build --platform linux/arm64,linux/amd64 -t jackkke/iandsec-base:20240902 -f iandsec-rockylinux/Dockerfile --push ./iandsec-rockylinux
docker build --platform linux/arm64,linux/amd64 -t jackkke/iandsec-base:20240902-minimal -f iandsec-rockylinux/Dockerfile-minimal --push ./iandsec-rockylinux
```

## 构建 GM

```shell
docker buildx build --platform linux/amd64,linux/arm64/v8 -t jackkke/graalvm-maven:21-oraclelinux7-slim -f iandsec-gm/Dockerfile-7 --push ./iandsec-gm
docker buildx build --build-arg ORACLELINUX_VERSION=8 --platform linux/amd64,linux/arm64/v8 -t jackkke/graalvm-maven:21-oraclelinux8-slim -f iandsec-gm/Dockerfile-8 --push ./iandsec-gm
docker buildx build --build-arg ORACLELINUX_VERSION=9 --platform linux/amd64,linux/arm64/v8 -t jackkke/graalvm-maven:21-oraclelinux9-slim -f iandsec-gm/Dockerfile-8 --push ./iandsec-gm
```

## 构建 盘古MariaDB

```shell
docker buildx build --build-arg VERSION=10.5.26 --platform linux/arm64,linux/amd64 -t jackkke/pangu-mariadb:10.5.26 -t jackkke/pangu-mariadb:10.5 -f pangu-mariadb/Dockerfile --push ./pangu-mariadb
docker buildx build --build-arg VERSION=10.6.19 --platform linux/arm64,linux/amd64 -t jackkke/pangu-mariadb:10.6.19 -t jackkke/pangu-mariadb:10.6 -f pangu-mariadb/Dockerfile --push ./pangu-mariadb
docker buildx build --build-arg VERSION=10.11.9 --platform linux/arm64,linux/amd64 -t jackkke/pangu-mariadb:10.11.9 -t jackkke/pangu-mariadb:10.11 -t jackkke/pangu-mariadb:10 -f pangu-mariadb/Dockerfile --push ./pangu-mariadb
docker buildx build --build-arg VERSION=11.5.2 --platform linux/arm64,linux/amd64 -t jackkke/pangu-mariadb:11.5.2 -t jackkke/pangu-mariadb:11.5 -t jackkke/pangu-mariadb:11 -f pangu-mariadb/Dockerfile --push ./pangu-mariadb
```

## 构建 盘古 pnpm

```shell
docker buildx build --build-arg NODE_VERSION=26.13.1-slim --build-arg PNPM_VERSION=10.32.1 --platform linux/arm64,linux/amd64 -t jackkke/pangu-pnpm:10.32.1-261112 -f pangu-pnpm/Dockerfile --push ./pangu-pnpm
docker buildx build --build-arg NODE_VERSION=26.13.1-alpine --build-arg PNPM_VERSION=10.32.1 --platform linux/arm64,linux/amd64 -t jackkke/pangu-pnpm:10.32.1-261112-alpine -f pangu-pnpm/Dockerfile --push ./pangu-pnpm
```

## 构建 盘古 gradle

```shell
docker buildx build --build-arg ZULU_VERSION=8 --build-arg GRADLE_VERSION=7.1 --platform linux/arm64,linux/amd64 -t jackkke/gradle:7.1 -t jackkke/gradle:7.1-261225 -f pangu-gradle/Dockerfile-ubuntu --push ./pangu-gradle
docker buildx build --build-arg ZULU_VERSION=8 --build-arg GRADLE_VERSION=7.1 --platform linux/arm64,linux/amd64 -t jackkke/gradle:7.1-alpine -t jackkke/gradle:7.1-alpine-261225 -f pangu-gradle/Dockerfile-alpine --push ./pangu-gradle

docker buildx build --build-arg VERSION=7.1 --platform linux/arm64,linux/amd64 -t jackkke/pangu-gradle:7.1-261225 -f pangu-gradle/Dockerfile --push ./pangu-gradle
docker buildx build --build-arg VERSION=7.1-alpine --platform linux/arm64,linux/amd64 -t jackkke/pangu-gradle:7.1-261225-alpine -f pangu-gradle/Dockerfile --push ./pangu-gradle
```

两个基础镜像的 `ZULU_VERSION` 都默认 `8`，默认 Gradle 版本为 `7.1`。Dockerfile 会分别拼成 `azul-zulu:${ZULU_VERSION}-jdk`（Debian）和 `azul-zulu:${ZULU_VERSION}-jdk-alpine`（Alpine）。后续切换 JDK 时只需把 `ZULU_VERSION` 改为 `17`、`21` 等。每次构建基础镜像会同时推送不带日期的标签和带日期后缀的标签：Debian 为 `7.1` / `7.1-261225`，Alpine 为 `7.1-alpine` / `7.1-alpine-261225`。

盘古镜像的 `Dockerfile` 默认使用 `VERSION=7.1`，Alpine 版传 `VERSION=7.1-alpine` 即可。盘古镜像标签沿用 README 原来的规则：Debian 为 `7.1-261225`，Alpine 为 `7.1-261225-alpine`。

GitHub Actions 中提供两个手动工作流，日期后缀都自动使用东八区当天的 `YYMMDD`：

- **Publish Gradle Base Image To DockerHub**（`.github/workflows/gradle-base.yml`）：填写 Gradle 版本、Zulu JDK 主版本和构建平台，用相同的 `ZULU_VERSION` 构建 `jackkke/gradle` 的 Debian、Alpine 基础镜像。
- **Publish Pangu Gradle Image To DockerHub**（`.github/workflows/pangu-gradle.yml`）：填写 Gradle 版本和构建平台，先从 `jackkke/gradle:${Gradle版本}`、`jackkke/gradle:${Gradle版本}-alpine` 拉取基础镜像，再构建实际的 `jackkke/pangu-gradle` 镜像。需要先运行一次 `gradle-base` 工作流。


## 构建 chat2db alpine

```shell
docker buildx build --build-arg VERSION=3.4.1 --platform linux/arm64,linux/amd64 -t jackkke/chat2db:3.4.1-alpine -t jackkke/chat2db -f chat2db/Dockerfile --push ./chat2db
```

## 构建 盘古 clickhouse

```shell
docker buildx build --build-arg VERSION=22.3.2.2-alpine --platform linux/amd64 -t jackkke/pangu-clickhouse:22.3.2.2-alpine -f pangu-clickhouse/Dockerfile --push ./pangu-clickhouse
docker buildx build --build-arg VERSION=25.3.3.42-alpine --platform linux/arm64,linux/amd64 -t jackkke/pangu-clickhouse:25.3.3.42-alpine -f pangu-clickhouse/Dockerfile --push ./pangu-clickhouse
```

## 构建 盘古 elasticsearch

```shell
docker buildx build --platform linux/arm64,linux/amd64 -t jackkke/pangu-elasticsearch:7.17.21 -f pangu-elasticsearch/Dockerfile --push ./pangu-elasticsearch
```

## 构建 盘古 redis

```shell
docker buildx build --platform linux/arm64,linux/amd64 -t jackkke/pangu-redis:4.0.14-alpine -f pangu-redis/Dockerfile --push ./pangu-redis
```

## 构建 pangu-devcontainers

```shell
docker buildx build --platform linux/arm64,linux/amd64 -t jackkke/pangu-devcontainers:gradle-7.6.6-20260515 -f pangu-devcontainers/gradle/Dockerfile --push ./pangu-devcontainers/gradle/
```


## 清理

```shell
docker system prune -a -f
```
