# MD2PNG - Markdown to PNG Converter

一个现代化的Web应用程序，用于将Markdown文本转换为PNG图片，提供实时预览和所见即所得的编辑体验。

## ✨ 特性

- 🎨 **实时Markdown编辑** - 所见即所得的编辑体验，支持语法高亮
- 🖼️ **PNG导出** - 一键将Markdown转换为高质量PNG图片
- 📱 **响应式设计** - 完美适配桌面端和移动端
- ⚡ **实时预览** - 编辑内容实时渲染预览
- 💾 **下载功能** - 支持导出PNG图片到本地
- 🧪 **完整测试** - 端到端测试覆盖

## 🚀 快速开始

### 环境要求

- Node.js 18+
- Go 1.19+
- pnpm
- PM2
- Pandoc
- Poppler (包含pdftoppm)

### 安装依赖

#### macOS
```bash
# 安装Node.js和Go
brew install node go

# 安装pnpm
npm install -g pnpm

# 安装PM2
npm install -g pm2

# 安装Pandoc
brew install pandoc

# 安装Poppler
brew install poppler
```

#### Ubuntu/Debian
```bash
# 安装Node.js和Go
sudo apt update
sudo apt install nodejs golang-go

# 安装pnpm
npm install -g pnpm

# 安装PM2
npm install -g pm2

# 安装Pandoc
sudo apt install pandoc

# 安装Poppler
sudo apt install poppler-utils
```

### 启动应用

```bash
# 克隆项目
git clone <repository-url>
cd md2png

# 一键启动所有服务
./scripts/start.sh
```

访问 http://localhost:5173 开始使用！

### 停止服务

```bash
./scripts/stop.sh
```

## 🧪 测试

```bash
# 运行端到端测试
./scripts/test.sh

# 或手动运行
cd frontend
pnpm test:e2e
```

## 📁 项目结构

```
md2png/
├── frontend/              # React前端应用
│   ├── src/
│   │   ├── components/    # React组件
│   │   ├── lib/          # 工具函数
│   │   └── App.tsx       # 主应用
│   ├── tests/            # 端到端测试
│   └── 配置文件...
├── backend/              # Go后端服务
│   └── main.go          # 服务器主文件
├── scripts/             # 管理脚本
│   ├── start.sh         # 启动脚本
│   ├── stop.sh          # 停止脚本
│   └── test.sh          # 测试脚本
├── logs/                # 日志目录
└── 文档...
```

## 🛠️ 技术栈

### 前端
- **框架**: React 19 + TypeScript
- **构建工具**: Vite 7
- **包管理器**: pnpm
- **样式**: Tailwind CSS v4 + shadcn/ui
- **编辑器**: @uiw/react-md-editor
- **测试**: Playwright

### 后端
- **语言**: Go 1.19+
- **框架**: Gin
- **转换引擎**: Pandoc + pdftoppm
- **进程管理**: PM2

## 📖 使用说明

1. 在左侧编辑器中输入Markdown内容
2. 右侧实时预览渲染效果
3. 点击"Convert to PNG"转换图片
4. 等待转换完成后查看PNG预览
5. 点击"Download"下载图片到本地

详细的Markdown语法支持请参考 [USAGE.md](./USAGE.md)

## 🔧 开发

### 前端开发
```bash
cd frontend
pnpm install
pnpm dev
```

### 后端开发
```bash
cd backend
go mod tidy
go run main.go
```

### API接口
- `GET /api/health` - 健康检查
- `POST /api/convert` - Markdown转PNG

## 🐛 故障排除

### 常见问题

1. **端口被占用**
   ```bash
   lsof -i :5173  # 前端端口
   lsof -i :8080  # 后端端口
   ```

2. **依赖工具未找到**
   ```bash
   which pandoc pdftoppm
   brew install pandoc poppler  # macOS
   ```

3. **Tailwind CSS错误**
   - 确保安装了 `@tailwindcss/postcss`
   - 检查 `postcss.config.js` 配置

4. **服务启动失败**
   ```bash
   pm2 delete all
   ./scripts/start.sh
   ```

### 日志查看
```bash
# 查看PM2状态
pm2 status

# 查看日志
pm2 logs

# 查看文件日志
cat logs/frontend.log
cat logs/backend.log
```

## 📚 文档

- [项目指南](./PROJECT_GUIDE.md) - 详细的开发和部署指南
- [使用说明](./USAGE.md) - 完整的使用文档
- [项目总结](./PROJECT_SUMMARY.md) - 项目完成情况

## 🤝 贡献

欢迎提交Issue和Pull Request！

1. Fork 项目
2. 创建特性分支
3. 提交更改
4. 推送到分支
5. 开启Pull Request

## 📄 许可证

MIT License - 详见 [LICENSE](./LICENSE) 文件

---

**注意**: 如果遇到Tailwind CSS相关错误，请确保安装了最新版本的依赖并重新启动开发服务器。