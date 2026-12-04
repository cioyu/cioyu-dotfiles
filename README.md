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

## 光标

仓库不附带光标主题。安装后用 `setcursor.sh` 设置：

```bash
setcursor.sh                     # 列出可用主题
setcursor.sh ~/Downloads/ASUS 36  # 从本地目录安装并启用
```
