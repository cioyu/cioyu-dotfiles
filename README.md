# 一个自用的Arch配置

![效果图](https://blog.cioyu.top/arch.webp)

## 使用

- 确保安装好了arch

```bash
git clone https://github.com/cioyu/cioyu-dotfiles
cd cioyu-dotfiles && ./install
# 或者
bash -c "$(curl -fsSL https://raw.githubusercontent.com/cioyu/cioyu-dotfiles/refs/heads/main/install.sh)"
```

## 脚本

位于 `~/Projects/shell`。

| 脚本 | 用途 |
|---|---|
| `setbz.sh 图片` | 设置壁纸（含 backdrop 和 swaylock 锁屏背景） |
| `fonts.sh` | 搜索已安装字体，查看字体文件和信息 |
| `setcursor.sh [主题或目录] [大小]` | 安装、切换光标，不带参数时列出可用主题 |

仓库不附带光标主题，需要自行准备：

```bash
setcursor.sh ~/Downloads/ASUS 36
```
