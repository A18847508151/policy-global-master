# Dockerfile
FROM eclipse-temurin:17-jre-jammy

# 安装 curl 用于健康检查
RUN apt update && apt install -y curl && rm -rf /var/lib/apt/lists/*

# 创建应用用户（安全最佳实践）
RUN useradd -m -u 1000 spring
USER spring

# 设置工作目录
WORKDIR /app

# 复制JAR文件
COPY --chown=spring:spring target/*.jar app.jar

USER root
RUN mkdir -p /app/config && chown spring:spring /app/config
USER spring

HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
    CMD curl -f http://localhost:${SERVER_PORT:-8989}/api/health || exit 1

EXPOSE ${SERVER_PORT:-8989}

ENV SERVER_PORT=8989 \
    SPRING_DATASOURCE_DRIVER=com.mysql.cj.jdbc.Driver \
    SPRING_JPA_DDL_AUTO=none \
    SPRING_JPA_OPEN_IN_VIEW=false \
    SPRING_JPA_SHOW_SQL=false \
    SPRING_JPA_FORMAT_SQL=false \
    LOG_LEVEL_ROOT=INFO \
    LOG_LEVEL_SECURITY=WARN \
    LOG_LEVEL_APP=INFO \
    JWT_EXPIRATION_MINUTES=1440 \
    LLM_TIMEOUT_SECONDS=60 \
    LLM_RETRIES=3 \
    LLM_GROK_MODEL=grok-beta \
    LLM_GROK_MAX_TOKENS=4096 \
    LLM_QWEN_MODEL=qwen-turbo \
    LLM_QWEN_MAX_TOKENS=4096 \
    LLM_QWEN_TEMPERATURE=0.7 \
    SECURITY_BOOTSTRAP_ADMIN=true \
    SECURITY_BOOTSTRAP_ADMIN_USERNAME=admin \
    ASSISTANT_NAME="Policy Assistant" \
    ASSISTANT_SQL_MAX_LIMIT=1000 \
    ASSISTANT_SQL_TIMEOUT_SECONDS=30 \
    ASSISTANT_SQL_ALLOW_WRITE=false

ENTRYPOINT ["sh", "-c", "java -jar /app/app.jar $0 $@"]