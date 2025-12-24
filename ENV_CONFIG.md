# 配置项说明
## 配置项列表

### 服务器配置
- `SERVER_PORT`: 服务端口（默认: 8989）

### 数据库配置
- `SPRING_DATASOURCE_URL`: 数据库连接 URL
- `SPRING_DATASOURCE_USERNAME`: 数据库用户名
- `SPRING_DATASOURCE_PASSWORD`: 数据库密码
- `SPRING_DATASOURCE_DRIVER`: 数据库驱动类名

### JPA 配置
- `SPRING_JPA_DDL_AUTO`: Hibernate DDL 模式（none/update/create/create-drop）
- `SPRING_JPA_OPEN_IN_VIEW`: 是否开启 Open Session In View
- `SPRING_JPA_SHOW_SQL`: 是否显示 SQL
- `SPRING_JPA_FORMAT_SQL`: 是否格式化 SQL

### 日志配置
- `LOG_LEVEL_ROOT`: 根日志级别
- `LOG_LEVEL_SECURITY`: Spring Security 日志级别
- `LOG_LEVEL_APP`: 应用日志级别

### JWT 配置
- `JWT_SECRET`: JWT 密钥（生产环境必须修改）
- `JWT_EXPIRATION_MINUTES`: JWT 过期时间（分钟）

### LLM 配置
- `LLM_TIMEOUT_SECONDS`: LLM 请求超时时间
- `LLM_RETRIES`: LLM 请求重试次数
- `LLM_GROK_API_KEY`: Grok API 密钥
- `LLM_GROK_BASE_URL`: Grok API 地址
- `LLM_GROK_MODEL`: Grok 模型名称
- `LLM_GROK_MAX_TOKENS`: Grok 最大 token 数
- `LLM_QWEN_API_KEY`: Qwen API 密钥
- `LLM_QWEN_BASE_URL`: Qwen API 地址
- `LLM_QWEN_MODEL`: Qwen 模型名称
- `LLM_QWEN_MAX_TOKENS`: Qwen 最大 token 数
- `LLM_QWEN_TEMPERATURE`: Qwen 温度参数

### 安全配置
- `SECURITY_BOOTSTRAP_ADMIN`: 是否自动创建管理员账户
- `SECURITY_BOOTSTRAP_ADMIN_USERNAME`: 管理员用户名
- `SECURITY_BOOTSTRAP_ADMIN_PASSWORD`: 管理员密码

### 助手配置
- `ASSISTANT_NAME`: 助手名称
- `ASSISTANT_SQL_MAX_LIMIT`: SQL 查询最大返回行数
- `ASSISTANT_SQL_TIMEOUT_SECONDS`: SQL 查询超时时间
- `ASSISTANT_SQL_ALLOW_WRITE`: 是否允许写操作

## 使用方式

### 方式一：命令行启动时设置环境变量

#### Windows (CMD)
```cmd
set SPRING_DATASOURCE_URL=jdbc:mysql://your-host:3306/your-db
set SPRING_DATASOURCE_USERNAME=your-username
set SPRING_DATASOURCE_PASSWORD=your-password
set JWT_SECRET=your-secret-key
java -jar policy-0.0.1-SNAPSHOT.jar
```

#### Windows (PowerShell)
```powershell
$env:SPRING_DATASOURCE_URL="jdbc:mysql://your-host:3306/your-db"
$env:SPRING_DATASOURCE_USERNAME="your-username"
$env:SPRING_DATASOURCE_PASSWORD="your-password"
$env:JWT_SECRET="your-secret-key"
java -jar policy-0.0.1-SNAPSHOT.jar
```

#### Linux/Mac
```bash
export SPRING_DATASOURCE_URL=jdbc:mysql://your-host:3306/your-db
export SPRING_DATASOURCE_USERNAME=your-username
export SPRING_DATASOURCE_PASSWORD=your-password
export JWT_SECRET=your-secret-key
java -jar policy-0.0.1-SNAPSHOT.jar
```

### 方式二：使用 Java 系统属性
```bash
java -jar policy-0.0.1-SNAPSHOT.jar \
  --spring.datasource.url=jdbc:mysql://your-host:3306/your-db \
  --spring.datasource.username=your-username \
  --spring.datasource.password=your-password \
  --jwt.secret=your-secret-key
```

### 方式三：使用外部配置文件
将 `application.yml` 放在 JAR 包同级目录，Spring Boot 会自动加载外部配置文件覆盖内部配置：
```bash
java -jar policy-0.0.1-SNAPSHOT.jar --spring.config.location=./application.yml
```

### 方式四：Docker 环境变量
在 `docker-compose.yml` 或 Dockerfile 中设置：
```yaml
version: '3'
services:
  policy-service:
    image: policy:latest
    environment:
      - SPRING_DATASOURCE_URL=jdbc:mysql://mysql:3306/policyserviceplatform
      - SPRING_DATASOURCE_USERNAME=root
      - SPRING_DATASOURCE_PASSWORD=your-password
      - JWT_SECRET=your-secret-key
      - LLM_GROK_API_KEY=your-api-key
      - LLM_QWEN_API_KEY=your-api-key
    ports:
      - "8989:8989"
```

## 生产环境建议

1. **必须修改的配置**：
    - `SPRING_DATASOURCE_PASSWORD`: 使用强密码
    - `JWT_SECRET`: 使用至少 256 位的随机密钥
    - `LLM_GROK_API_KEY` 和 `LLM_QWEN_API_KEY`: 使用真实的 API 密钥

2. **建议修改的配置**：
    - `SPRING_JPA_SHOW_SQL=false`: 生产环境关闭 SQL 日志
    - `LOG_LEVEL_ROOT=WARN`: 减少日志输出
    - `LOG_LEVEL_APP=INFO`: 应用日志级别调整为 INFO
    - `SPRING_THYMELEAF_CACHE=true`: 开启模板缓存
