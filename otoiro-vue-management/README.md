# OTOIRO 智能学习辅助系统 · 前端

基于 Vue 3 + Vite + Element Plus + ECharts 的后台管理前端。

## 环境要求

- Node.js 18+
- 后端服务已启动在 `http://localhost:8080`

## 启动

```bash
npm install
npm run dev
```

启动后访问 `http://localhost:5173`。开发服务器会把 `/api` 代理到后端，并在转发时去掉 `/api` 前缀，配置见 `vite.config.js`。

## 构建

```bash
npm run build
```

产物输出到 `dist/`。

## 目录说明

```
src/
├── api/        # 接口封装
├── assets/     # 静态资源
├── router/     # 路由
├── stores/     # Pinia
├── utils/      # axios 实例与拦截器
└── views/      # 页面
```

完整的环境准备、数据库导入和默认账号说明见项目根目录的 `README.md`。
