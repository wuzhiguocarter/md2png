module.exports = {
  apps: [
    {
      name: 'md2png-frontend',
      cwd: './frontend',
      script: 'pnpm',
      args: 'dev',
      watch: false,
      max_memory_restart: '1G',
      env: {
        NODE_ENV: 'development'
      },
      error_file: './logs/frontend-error.log',
      out_file: './logs/frontend.log',
      log_file: './logs/frontend-combined.log',
      time: true
    },
    {
      name: 'md2png-backend',
      cwd: './backend',
      script: 'go',
      args: 'run main.go',
      watch: false,
      max_memory_restart: '1G',
      env: {
        GIN_MODE: 'debug'
      },
      error_file: './logs/backend-error.log',
      out_file: './logs/backend.log',
      log_file: './logs/backend-combined.log',
      time: true
    }
  ]
};