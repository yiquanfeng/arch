# 检查 zsh 是否存在并具有执行权限
ZSH_PATH="/data/home/yiquanfeng/.local/bin/zsh"

if [ -x "$ZSH_PATH" ]; then
    export SHELL="$ZSH_PATH"
    # 使用 exec 替换当前进程，这样退出 zsh 时会直接断开连接，不会退回到 bash
    # -l 参数表示作为 login shell 启动
    exec "$ZSH_PATH" -l
fi

# set PATH so it includes user's private bin if it exists
if [ -d "$HOME/bin" ] ; then
    PATH="$HOME/bin:$PATH"
fi

# set PATH so it includes user's private bin if it exists
if [ -d "$HOME/.local/bin" ] ; then
    PATH="$HOME/.local/bin:$PATH"
fi