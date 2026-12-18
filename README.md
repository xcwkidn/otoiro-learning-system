# OTOIRO 智能学习辅助系统

一套面向培训机构的教学管理后台，采用前后端分离架构，覆盖部门、员工、班级、学员、数据统计和操作日志等核心业务。

> 项目定位：个人工程化练习 / 作品集项目。

## 技术栈

| 层次 | 技术 |
|---|---|
| 后端 | Java 17、Spring Boot 3.2、MyBatis、PageHelper、JWT、AOP |
| 数据库 | MySQL 8.0 |
| 前端 | Vue 3、Vite、Element Plus、ECharts、Pinia、Vue Router、Axios |
| 文件存储 | 本地磁盘 |

## 功能模块

- 登录鉴权：JWT 令牌，TokenFilter 统一校验
- 部门管理：查询、新增、修改、删除
- 员工管理：分页与条件查询、新增、修改、删除、头像上传、工作经历维护
- 班级管理：分页与条件查询、新增、修改、删除、班级状态计算
- 学员管理：分页与条件查询、新增、修改、删除、违纪处理
- 数据统计：员工职位分布、员工性别分布、班级人数、学员学历分布
- 操作日志：AOP 自动记录操作日志，支持分页查询
- 文件上传：图片保存到本地 `uploads/`，通过静态资源映射访问

## 项目结构

```
.
├── otoiro-learning-server/        # Spring Boot 后端
│   ├── src/main/java/com/otoiro/learning/
│   │   ├── controller/            # 接口层
│   │   ├── service/               # 业务层
│   │   ├── mapper/                # 数据访问层
│   │   ├── pojo/                  # 实体与返回封装
│   │   ├── config/                # Web 配置
│   │   ├── filter/                # Token 过滤器
│   │   ├── aop/                   # 操作日志切面
│   │   └── utils/                 # JWT、本地存储等工具
│   └── src/main/resources/
│       ├── application.yml
│       └── com/otoiro/learning/mapper/  # Mapper XML
├── otoiro-vue-management/         # Vue 3 前端
│   └── src/{api,views,router,utils}
├── sql/
│   ├── schema.sql                 # 建库建表脚本
│   └── data.sql                   # 演示数据
└── README.md
```

## 快速开始

### 1. 准备数据库

要求 MySQL 8.0+。依次执行：

```bash
mysql -u root -p --default-character-set=utf8mb4 < sql/schema.sql
mysql -u root -p --default-character-set=utf8mb4 < sql/data.sql
```

脚本会创建 `otoiro` 库、7 张业务表，并写入演示数据。

### 2. 启动后端

```bash
cd otoiro-learning-server
export DB_USERNAME=root
export DB_PASSWORD=你的数据库密码
mvn clean package
java -jar target/otoiro-learning-server-0.0.1-SNAPSHOT.jar
```

也可以把数据库密码写入 `src/main/resources/application-local.yml`，再用 `--spring.profiles.active=local` 启动。

后端默认运行在 `http://localhost:8080`。

### 3. 启动前端

```bash
cd otoiro-vue-management
npm install
npm run dev
```

访问 `http://localhost:5173`。

### 4. 默认账号

| 用户名 | 密码 | 角色 |
|---|---|---|
| `admin` | `admin123` | 教研主管 |

其余演示账号（`teacher01`、`master01`、`consult01`、`staff01`）密码均为 `123456`。

## 配置项

| 环境变量 | 默认值 | 说明 |
|---|---|---|
| `DB_USERNAME` | `root` | 数据库用户名 |
| `DB_PASSWORD` | 空 | 数据库密码，必须提供 |
| `UPLOAD_DIR` | `./uploads` | 本地文件上传目录 |
| `JWT_SECRET` | 内置演示密钥 | JWT 签名密钥，部署时请覆盖 |

上传文件访问路径为 `/uploads/**`；前端拿到的是 `/api/uploads/...`，开发环境由 Vite 代理去掉 `/api` 前缀，生产环境需要在 nginx 中保持同样的转发规则。


