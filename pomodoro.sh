#!/bin/bash

# 番茄时钟脚本 - Pomodoro Timer
# 作者: Web3 Developer
# 版本: 1.0.0

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color
BOLD='\033[1m'

# 默认时间设置（分钟）
DEFAULT_WORK_TIME=25
DEFAULT_SHORT_BREAK=5
DEFAULT_LONG_BREAK=15
POMODOROS_UNTIL_LONG_BREAK=4

# 配置文件路径
CONFIG_FILE="$HOME/.pomodoro_config"
LOG_FILE="$HOME/.pomodoro_log"

# 初始化配置
init_config() {
    if [ ! -f "$CONFIG_FILE" ]; then
        cat > "$CONFIG_FILE" << EOF
WORK_TIME=$DEFAULT_WORK_TIME
SHORT_BREAK=$DEFAULT_SHORT_BREAK
LONG_BREAK=$DEFAULT_LONG_BREAK
POMODOROS_UNTIL_LONG_BREAK=$POMODOROS_UNTIL_LONG_BREAK
SOUND_ENABLED=true
EOF
    fi
    source "$CONFIG_FILE"
}

# 播放声音提醒
play_sound() {
    if [ "$SOUND_ENABLED" = "true" ]; then
        if [[ "$OSTYPE" == "darwin"* ]]; then
            # macOS
            afplay /System/Library/Sounds/Glass.aiff 2>/dev/null || say "时间到了" 2>/dev/null
        elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
            # Linux
            paplay /usr/share/sounds/freedesktop/stereo/complete.oga 2>/dev/null || \
            aplay /usr/share/sounds/alsa/Front_Center.wav 2>/dev/null || \
            echo -e "\a"
        else
            # 其他系统使用终端铃声
            echo -e "\a"
        fi
    fi
}

# 显示进度条
show_progress() {
    local duration=$1
    local message=$2
    local total_seconds=$((duration * 60))
    local elapsed=0
    
    while [ $elapsed -lt $total_seconds ]; do
        local remaining=$((total_seconds - elapsed))
        local minutes=$((remaining / 60))
        local seconds=$((remaining % 60))
        local percent=$((elapsed * 100 / total_seconds))
        local bar_length=50
        local filled_length=$((percent * bar_length / 100))
        
        # 创建进度条
        printf "\r${message} "
        printf "["
        printf "%${filled_length}s" | tr ' ' '█'
        printf "%$((bar_length - filled_length))s" | tr ' ' '░'
        printf "] "
        printf "${BOLD}%02d:%02d${NC} " $minutes $seconds
        
        sleep 1
        elapsed=$((elapsed + 1))
    done
    
    printf "\n"
}

# 显示通知
show_notification() {
    local title=$1
    local message=$2
    
    if [[ "$OSTYPE" == "darwin"* ]]; then
        # macOS 通知
        osascript -e "display notification \"$message\" with title \"$title\"" 2>/dev/null
    elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
        # Linux 通知
        notify-send "$title" "$message" 2>/dev/null
    fi
}

# 记录日志
log_session() {
    local type=$1
    local duration=$2
    local timestamp=$(date "+%Y-%m-%d %H:%M:%S")
    echo "$timestamp | $type | ${duration}分钟" >> "$LOG_FILE"
}

# 开始工作时段
start_work() {
    local duration=${1:-$WORK_TIME}
    echo -e "${GREEN}${BOLD}🍅 开始工作时段 (${duration}分钟)${NC}"
    echo -e "${CYAN}专注工作，保持高效！${NC}\n"
    
    show_progress $duration "${GREEN}工作中${NC}"
    
    play_sound
    show_notification "番茄时钟" "工作时段结束！休息一下吧～"
    log_session "工作" $duration
    
    echo -e "\n${YELLOW}${BOLD}✅ 工作时段完成！${NC}"
}

# 开始休息时段
start_break() {
    local duration=$1
    local break_type=$2
    
    echo -e "${BLUE}${BOLD}☕ 开始${break_type} (${duration}分钟)${NC}"
    echo -e "${CYAN}放松一下，活动活动身体！${NC}\n"
    
    show_progress $duration "${BLUE}休息中${NC}"
    
    play_sound
    show_notification "番茄时钟" "${break_type}结束！准备继续工作～"
    log_session "$break_type" $duration
    
    echo -e "\n${YELLOW}${BOLD}✅ ${break_type}完成！${NC}"
}

# 番茄钟循环
pomodoro_cycle() {
    local cycles=${1:-1}
    local pomodoro_count=0
    
    echo -e "${PURPLE}${BOLD}═══════════════════════════════════════${NC}"
    echo -e "${PURPLE}${BOLD}       🍅 番茄时钟已启动 🍅${NC}"
    echo -e "${PURPLE}${BOLD}═══════════════════════════════════════${NC}\n"
    
    for ((i=1; i<=cycles; i++)); do
        pomodoro_count=$((pomodoro_count + 1))
        
        echo -e "${YELLOW}${BOLD}📍 第 $i/$cycles 个番茄钟${NC}\n"
        
        # 工作时段
        start_work
        
        # 判断休息类型
        if [ $((pomodoro_count % POMODOROS_UNTIL_LONG_BREAK)) -eq 0 ]; then
            start_break $LONG_BREAK "长休息"
        else
            if [ $i -lt $cycles ]; then
                start_break $SHORT_BREAK "短休息"
            fi
        fi
        
        if [ $i -lt $cycles ]; then
            echo -e "\n${CYAN}准备开始下一个番茄钟...${NC}\n"
            sleep 2
        fi
    done
    
    echo -e "\n${GREEN}${BOLD}🎉 所有番茄钟完成！做得好！${NC}"
}

# 显示统计信息
show_stats() {
    if [ ! -f "$LOG_FILE" ]; then
        echo -e "${YELLOW}暂无统计数据${NC}"
        return
    fi
    
    echo -e "${PURPLE}${BOLD}═══════════════════════════════════════${NC}"
    echo -e "${PURPLE}${BOLD}       📊 番茄钟统计 📊${NC}"
    echo -e "${PURPLE}${BOLD}═══════════════════════════════════════${NC}\n"
    
    # 今日统计
    local today=$(date "+%Y-%m-%d")
    local today_work=$(grep "$today.*工作" "$LOG_FILE" 2>/dev/null | wc -l | tr -d ' ')
    local today_minutes=$(grep "$today.*工作" "$LOG_FILE" 2>/dev/null | awk -F'|' '{sum += $3} END {print sum+0}')
    
    echo -e "${GREEN}今日完成:${NC} ${today_work} 个番茄钟"
    echo -e "${GREEN}今日工作:${NC} ${today_minutes} 分钟\n"
    
    # 本周统计
    local week_start=$(date -v-$(date +%w)d "+%Y-%m-%d" 2>/dev/null || date -d "last sunday" "+%Y-%m-%d")
    local week_work=$(awk -v start="$week_start" -F'|' '$1 >= start && $2 ~ /工作/' "$LOG_FILE" 2>/dev/null | wc -l | tr -d ' ')
    local week_minutes=$(awk -v start="$week_start" -F'|' '$1 >= start && $2 ~ /工作/ {sum += $3} END {print sum+0}' "$LOG_FILE" 2>/dev/null)
    
    echo -e "${BLUE}本周完成:${NC} ${week_work} 个番茄钟"
    echo -e "${BLUE}本周工作:${NC} ${week_minutes} 分钟\n"
    
    # 总计统计
    local total_work=$(grep "工作" "$LOG_FILE" 2>/dev/null | wc -l | tr -d ' ')
    local total_minutes=$(awk -F'|' '/工作/ {sum += $3} END {print sum+0}' "$LOG_FILE" 2>/dev/null)
    
    echo -e "${YELLOW}总计完成:${NC} ${total_work} 个番茄钟"
    echo -e "${YELLOW}总计工作:${NC} ${total_minutes} 分钟"
}

# 配置设置
configure() {
    echo -e "${PURPLE}${BOLD}⚙️  配置番茄钟${NC}\n"
    
    read -p "工作时长（分钟，当前: $WORK_TIME）: " new_work
    read -p "短休息时长（分钟，当前: $SHORT_BREAK）: " new_short
    read -p "长休息时长（分钟，当前: $LONG_BREAK）: " new_long
    read -p "几个番茄钟后长休息（当前: $POMODOROS_UNTIL_LONG_BREAK）: " new_count
    read -p "启用声音提醒？(y/n，当前: $SOUND_ENABLED): " new_sound
    
    # 更新配置
    [ ! -z "$new_work" ] && sed -i '' "s/WORK_TIME=.*/WORK_TIME=$new_work/" "$CONFIG_FILE" 2>/dev/null || sed -i "s/WORK_TIME=.*/WORK_TIME=$new_work/" "$CONFIG_FILE"
    [ ! -z "$new_short" ] && sed -i '' "s/SHORT_BREAK=.*/SHORT_BREAK=$new_short/" "$CONFIG_FILE" 2>/dev/null || sed -i "s/SHORT_BREAK=.*/SHORT_BREAK=$new_short/" "$CONFIG_FILE"
    [ ! -z "$new_long" ] && sed -i '' "s/LONG_BREAK=.*/LONG_BREAK=$new_long/" "$CONFIG_FILE" 2>/dev/null || sed -i "s/LONG_BREAK=.*/LONG_BREAK=$new_long/" "$CONFIG_FILE"
    [ ! -z "$new_count" ] && sed -i '' "s/POMODOROS_UNTIL_LONG_BREAK=.*/POMODOROS_UNTIL_LONG_BREAK=$new_count/" "$CONFIG_FILE" 2>/dev/null || sed -i "s/POMODOROS_UNTIL_LONG_BREAK=.*/POMODOROS_UNTIL_LONG_BREAK=$new_count/" "$CONFIG_FILE"
    
    if [ "$new_sound" = "n" ] || [ "$new_sound" = "N" ]; then
        sed -i '' "s/SOUND_ENABLED=.*/SOUND_ENABLED=false/" "$CONFIG_FILE" 2>/dev/null || sed -i "s/SOUND_ENABLED=.*/SOUND_ENABLED=false/" "$CONFIG_FILE"
    elif [ "$new_sound" = "y" ] || [ "$new_sound" = "Y" ]; then
        sed -i '' "s/SOUND_ENABLED=.*/SOUND_ENABLED=true/" "$CONFIG_FILE" 2>/dev/null || sed -i "s/SOUND_ENABLED=.*/SOUND_ENABLED=true/" "$CONFIG_FILE"
    fi
    
    echo -e "\n${GREEN}✅ 配置已更新！${NC}"
}

# 显示帮助信息
show_help() {
    cat << EOF
${PURPLE}${BOLD}番茄时钟 (Pomodoro Timer) v1.0.0${NC}

${YELLOW}用法:${NC}
    pomodoro [选项] [参数]

${YELLOW}选项:${NC}
    ${GREEN}无参数${NC}          启动一个默认番茄钟
    ${GREEN}-n NUM${NC}          连续运行 NUM 个番茄钟
    ${GREEN}-w MINUTES${NC}      自定义工作时长（仅本次）
    ${GREEN}-b MINUTES${NC}      自定义休息时长（仅本次）
    ${GREEN}-s, --stats${NC}     显示统计信息
    ${GREEN}-c, --config${NC}    配置默认设置
    ${GREEN}-r, --reset${NC}     清空统计数据
    ${GREEN}-h, --help${NC}      显示此帮助信息

${YELLOW}示例:${NC}
    pomodoro            # 开始一个25分钟的番茄钟
    pomodoro -n 4       # 连续4个番茄钟
    pomodoro -w 30      # 30分钟工作时段
    pomodoro -s         # 查看统计数据

${CYAN}提示:${NC}
    • 使用 Ctrl+C 可以中断当前番茄钟
    • 配置文件位于: ~/.pomodoro_config
    • 日志文件位于: ~/.pomodoro_log

${PURPLE}作者: Web3 Developer${NC}
EOF
}

# 主程序
main() {
    init_config
    
    case "$1" in
        -h|--help)
            show_help
            ;;
        -s|--stats)
            show_stats
            ;;
        -c|--config)
            configure
            ;;
        -r|--reset)
            echo -e "${YELLOW}确认要清空所有统计数据吗？(y/n)${NC}"
            read -r confirm
            if [ "$confirm" = "y" ] || [ "$confirm" = "Y" ]; then
                > "$LOG_FILE"
                echo -e "${GREEN}✅ 统计数据已清空${NC}"
            fi
            ;;
        -n)
            if [ -z "$2" ] || ! [[ "$2" =~ ^[0-9]+$ ]]; then
                echo -e "${RED}错误: 请提供有效的数字${NC}"
                exit 1
            fi
            pomodoro_cycle $2
            ;;
        -w)
            if [ -z "$2" ] || ! [[ "$2" =~ ^[0-9]+$ ]]; then
                echo -e "${RED}错误: 请提供有效的分钟数${NC}"
                exit 1
            fi
            WORK_TIME=$2
            pomodoro_cycle 1
            ;;
        -b)
            if [ -z "$2" ] || ! [[ "$2" =~ ^[0-9]+$ ]]; then
                echo -e "${RED}错误: 请提供有效的分钟数${NC}"
                exit 1
            fi
            SHORT_BREAK=$2
            pomodoro_cycle 1
            ;;
        "")
            pomodoro_cycle 1
            ;;
        *)
            echo -e "${RED}未知选项: $1${NC}"
            echo -e "使用 ${GREEN}pomodoro -h${NC} 查看帮助"
            exit 1
            ;;
    esac
}

# 捕获中断信号
trap 'echo -e "\n${YELLOW}番茄钟已中断${NC}"; exit' INT

# 运行主程序
main "$@"
