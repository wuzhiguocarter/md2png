# MD2PNG Project Guide

## 项目概述

MD2PNG是一个现代化的Web应用程序，用于将Markdown文本转换为PNG图片，提供实时预览和所见即所得的编辑体验。

## 技术栈

### 前端
- **框架**: React 19 + TypeScript
- **构建工具**: Vite 7
- **包管理器**: pnpm
- **样式**: Tailwind CSS + shadcn/ui
- **Markdown编辑器**: @uiw/react-md-editor
- **图标**: Lucide React
- **测试**: Playwright

### 后端
- **语言**: Go
- **框架**: Gin
- **依赖工具**: Pandoc + pdftoppm
- **进程管理**: PM2

## 项目结构

```
md2png/
├── frontend/                  # React前端应用
│   ├── src/
│   │   ├── components/
│   │   │   ├── ui/           # shadcn/ui组件
│   │   │   ├── MarkdownEditor.tsx
│   │   │   └── ImageDisplay.tsx
│   │   ├── lib/
│   │   │   └── utils.ts
│   │   ├── App.tsx
│   │   └── main.tsx
│   ├── tests/
│   │   └── e2e.spec.ts       # 端到端测试
│   ├── public/
│   ├── package.json
│   ├── playwright.config.ts
│   ├── tailwind.config.js
│   └── vite.config.ts
├── backend/                   # Go后端服务
│   ├── main.go               # 主服务器文件
│   └── go.mod
├── scripts/                   # 部署和管理脚本
│   ├── start.sh              # 启动服务脚本
│   ├── stop.sh               # 停止服务脚本
│   ├── test.sh               # 测试脚本
│   └── ecosystem.config.js   # PM2配置
├── logs/                      # 日志文件目录
├── README.md                  # 项目说明
└── PROJECT_GUIDE.md          # 本文档
```

## 快速开始

### 环境要求

- Node.js 18+
- Go 1.19+
- pnpm
- PM2
- Pandoc
- Poppler (包含pdftoppm)

### 安装依赖 (macOS)

```bash
# 安装Node.js依赖
brew install node

# 安装Go
brew install go

# 安装pnpm
npm install -g pnpm

# 安装PM2
npm install -g pm2

# 安装Pandoc
brew install pandoc

# 安装Poppler
brew install poppler
```

### 启动服务

```bash
# 启动所有服务
./scripts/start.sh

# 停止所有服务
./scripts/stop.sh

# 运行测试
./scripts/test.sh
```

### 手动启动

```bash
# 启动前端
cd frontend
pnpm install
pnpm dev

# 启动后端 (新终端)
cd backend
go mod tidy
go run main.go
```

## 开发指南

### 前端开发

1. **启动开发服务器**
   ```bash
   cd frontend
   pnpm dev
   ```

2. **运行E2E测试**
   ```bash
   cd frontend
   pnpm test:e2e              # 命令行运行
   pnpm test:e2e:ui           # UI模式运行
   ```

3. **构建生产版本**
   ```bash
   cd frontend
   pnpm build
   ```

### 后端开发

1. **启动开发服务器**
   ```bash
   cd backend
   go run main.go
   ```

2. **API端点**
   - `GET /api/health` - 健康检查
   - `POST /api/convert` - Markdown转PNG

### 添加新功能

1. **前端组件**
   - 在`frontend/src/components/`创建新组件
   - 使用shadcn/ui保持一致性
   - 添加TypeScript类型定义

2. **API端点**
   - 在`backend/main.go`添加新路由
   - 创建结构体处理请求/响应
   - 添加适当的错误处理

## 部署指南

### 开发环境

```bash
# 使用PM2启动
./scripts/start.sh

# 查看状态
pm2 status

# 查看日志
pm2 logs
```

### 生产环境配置

1. **环境变量**
   ```bash
   export NODE_ENV=production
   export GIN_MODE=release
   ```

2. **反向代理 (Nginx)**
   ```nginx
   server {
       listen 80;
       server_name your-domain.com;

       location / {
           proxy_pass http://localhost:5173;
           proxy_set_header Host $host;
           proxy_set_header X-Real-IP $remote_addr;
       }

       location /api {
           proxy_pass http://localhost:8080;
           proxy_set_header Host $host;
           proxy_set_header X-Real-IP $remote_addr;
       }
   }
   ```

## 故障排除

### 常见问题

1. **Pandoc未找到**
   ```bash
   which pandoc
   brew install pandoc
   ```

2. **pdftoppm未找到**
   ```bash
   which pdftoppm
   brew install poppler
   ```

3. **端口被占用**
   ```bash
   lsof -i :5173  # 前端端口
   lsof -i :8080  # 后端端口
   ```

4. **PM2进程问题**
   ```bash
   pm2 delete all
   pm2 kill
   ./scripts/start.sh
   ```

### 日志位置

- 前端日志: `logs/frontend.log`
- 后端日志: `logs/backend.log`
- 错误日志: `logs/*-error.log`

## 贡献指南

1. **代码规范**
   - 使用TypeScript严格模式
   - 遵循ESLint规则
   - 使用Prettier格式化代码

2. **提交规范**
   - 使用有意义的提交信息
   - 确保所有测试通过
   - 更新相关文档

3. **测试要求**
   - 新功能必须包含测试
   - 确保E2E测试通过
   - 测试覆盖率不低于80%

## 许可证

MIT License - 详见LICENSE文件