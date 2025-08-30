# 🍅 Pomodoro Timer - 终端番茄时钟

<div align="center">

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Shell Script](https://img.shields.io/badge/Shell-Bash-green.svg)](https://www.gnu.org/software/bash/)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](https://github.com/yourusername/pomodoro-timer/pulls)
[![macOS](https://img.shields.io/badge/macOS-compatible-blue.svg)](https://www.apple.com/macos/)
[![Linux](https://img.shields.io/badge/Linux-compatible-orange.svg)](https://www.linux.org/)

一个功能丰富的命令行番茄时钟工具，帮助你提高工作效率，保持专注。

[English](#english) | [中文](#chinese)

</div>

---

<a name="chinese"></a>

## 🌟 特性

- 🎯 **标准番茄工作法** - 25分钟工作，5分钟短休息，15分钟长休息
- 📊 **统计追踪** - 记录并展示今日、本周和总计的番茄钟完成情况
- 🔔 **智能提醒** - 支持系统通知和声音提醒
- ⚙️ **灵活配置** - 可自定义工作时长、休息时长等参数
- 🎨 **美观界面** - 彩色输出和实时进度条显示
- 💾 **持久化存储** - 统计数据自动保存，重启不丢失
- 🌍 **跨平台支持** - 支持 macOS 和 Linux 系统

## 📦 安装

### 快速安装

```bash
# 克隆仓库
git clone https://github.com/yourusername/pomodoro-timer.git

# 进入项目目录
cd pomodoro-timer

# 运行安装脚本
./install.sh
```

### 手动安装

1. 下载脚本：
```bash
curl -O https://raw.githubusercontent.com/yourusername/pomodoro-timer/main/pomodoro.sh
```

2. 添加执行权限：
```bash
chmod +x pomodoro.sh
```

3. 移动到系统路径（可选）：
```bash
sudo mv pomodoro.sh /usr/local/bin/pomodoro
```

或者添加到你的个人 bin 目录：
```bash
mkdir -p ~/bin
mv pomodoro.sh ~/bin/pomodoro
echo 'export PATH="$HOME/bin:$PATH"' >> ~/.bashrc  # 或 ~/.zshrc
source ~/.bashrc  # 或 ~/.zshrc
```

## 🚀 使用方法

### 基本用法

```bash
# 开始一个标准番茄钟（25分钟）
pomodoro

# 连续运行4个番茄钟
pomodoro -n 4

# 自定义30分钟工作时段
pomodoro -w 30

# 查看统计信息
pomodoro -s

# 配置默认设置
pomodoro -c

# 查看帮助
pomodoro -h
```

### 命令选项

| 选项 | 说明 | 示例 |
|------|------|------|
| 无参数 | 启动一个默认番茄钟 | `pomodoro` |
| `-n NUM` | 连续运行 NUM 个番茄钟 | `pomodoro -n 4` |
| `-w MINUTES` | 自定义工作时长（仅本次） | `pomodoro -w 30` |
| `-b MINUTES` | 自定义休息时长（仅本次） | `pomodoro -b 10` |
| `-s, --stats` | 显示统计信息 | `pomodoro -s` |
| `-c, --config` | 配置默认设置 | `pomodoro -c` |
| `-r, --reset` | 清空统计数据 | `pomodoro -r` |
| `-h, --help` | 显示帮助信息 | `pomodoro -h` |

## 🎮 工作流程

1. **工作阶段** (默认25分钟)
   - 专注于当前任务
   - 避免一切干扰
   - 进度条实时显示剩余时间

2. **短休息** (默认5分钟)
   - 站起来活动
   - 喝水、伸展
   - 让眼睛休息

3. **长休息** (每4个番茄钟后，默认15分钟)
   - 更充分的休息
   - 可以处理其他事务
   - 为下一轮工作充电

## ⚙️ 配置

配置文件位于 `~/.pomodoro_config`：

```bash
WORK_TIME=25              # 工作时长（分钟）
SHORT_BREAK=5             # 短休息时长（分钟）
LONG_BREAK=15             # 长休息时长（分钟）
POMODOROS_UNTIL_LONG_BREAK=4  # 几个番茄钟后长休息
SOUND_ENABLED=true        # 是否启用声音提醒
```

你可以通过 `pomodoro -c` 命令交互式修改这些设置。

## 📊 统计数据

统计数据保存在 `~/.pomodoro_log` 文件中，格式如下：

```
2024-01-20 10:30:00 | 工作 | 25分钟
2024-01-20 10:55:00 | 短休息 | 5分钟
```

使用 `pomodoro -s` 查看统计摘要：
- 今日完成的番茄钟数量
- 本周完成的番茄钟数量
- 总计完成的番茄钟数量
- 累计工作时间

## 🔔 通知设置

### macOS
- 使用系统原生通知中心
- 播放系统提示音
- 支持语音提醒

### Linux
- 需要安装 `libnotify-bin` 以支持桌面通知
- 支持多种音频播放器（paplay、aplay）

## 🛠 依赖要求

### macOS
- Bash 3.2+ 或 Zsh
- 系统自带的 `osascript` 和 `afplay`

### Linux
- Bash 4.0+
- 可选：`notify-send` (桌面通知)
- 可选：`paplay` 或 `aplay` (声音提醒)

## 🤝 贡献

欢迎贡献代码！请查看 [CONTRIBUTING.md](CONTRIBUTING.md) 了解如何参与项目。

1. Fork 本项目
2. 创建你的特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交你的改动 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 开启一个 Pull Request

## 📝 许可证

本项目采用 MIT 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情。

## 👨‍💻 作者

**Web3 Developer**

- GitHub: [@yourusername](https://github.com/yourusername)
- Email: your.email@example.com

## 🙏 致谢

- 感谢 [Pomodoro Technique®](https://francescocirillo.com/pages/pomodoro-technique) 的创始人 Francesco Cirillo
- 感谢所有贡献者和用户的支持

---

<a name="english"></a>

## 🌟 Features

- 🎯 **Standard Pomodoro Technique** - 25 minutes work, 5 minutes short break, 15 minutes long break
- 📊 **Statistics Tracking** - Track and display daily, weekly and total pomodoros completed
- 🔔 **Smart Notifications** - System notifications and sound alerts
- ⚙️ **Flexible Configuration** - Customize work duration, break duration and more
- 🎨 **Beautiful Interface** - Colorful output with real-time progress bar
- 💾 **Persistent Storage** - Statistics automatically saved across sessions
- 🌍 **Cross-platform** - Support for macOS and Linux

## 📦 Installation

### Quick Install

```bash
# Clone repository
git clone https://github.com/yourusername/pomodoro-timer.git

# Enter directory
cd pomodoro-timer

# Run install script
./install.sh
```

### Manual Installation

1. Download the script:
```bash
curl -O https://raw.githubusercontent.com/yourusername/pomodoro-timer/main/pomodoro.sh
```

2. Make it executable:
```bash
chmod +x pomodoro.sh
```

3. Move to system path (optional):
```bash
sudo mv pomodoro.sh /usr/local/bin/pomodoro
```

Or add to your personal bin directory:
```bash
mkdir -p ~/bin
mv pomodoro.sh ~/bin/pomodoro
echo 'export PATH="$HOME/bin:$PATH"' >> ~/.bashrc  # or ~/.zshrc
source ~/.bashrc  # or ~/.zshrc
```

## 🚀 Usage

### Basic Usage

```bash
# Start a standard pomodoro (25 minutes)
pomodoro

# Run 4 consecutive pomodoros
pomodoro -n 4

# Custom 30-minute work session
pomodoro -w 30

# View statistics
pomodoro -s

# Configure defaults
pomodoro -c

# Show help
pomodoro -h
```

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🌟 Star History

[![Star History Chart](https://api.star-history.com/svg?repos=yourusername/pomodoro-timer&type=Date)](https://star-history.com/#yourusername/pomodoro-timer&Date)

---

<div align="center">
Made with ❤️ by Web3 Developer
</div>
