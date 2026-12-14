#/bin/bash 

# 严苛模式
set -euo pipefail

# 备份原始参数
sudo cp /etc/pacman.conf /etc/pacman.conf.bak


echo "打开 multilib 仓库！........"
echo ""
echo ""
sudo sed -i '
/^#\[multilib\]/{
    s/^#\[multilib\]/[multilib]/
    n
    s/^#Include = \/etc\/pacman.d\/mirrorlist/Include = \/etc\/pacman.d\/mirrorlist/
}
' /etc/pacman.conf

echo ""
echo ""
echo "---------------打开 archlinuxcn 仓库！---------------"
if ! grep -q '^\[archlinuxcn\]' /etc/pacman.conf; then
    sudo tee -a /etc/pacman.conf > /dev/null <<'EOF'
[archlinuxcn]
Server = http://mirrors.ustc.edu.cn/archlinuxcn/$arch
Server = http://mirrors.tuna.tsinghua.edu.cn/archlinuxcn/$arch
EOF
else
    echo "archlinuxcn 已存在，跳过"
fi

echo "---------------安装 linux 头文件---------------"
sudo pacman -S  linux-headers --needed
sudo pacman -S  base-devel --needed

echo "---------------安装 archlinuxcn 钥匙---------------"
sudo pacman -Syu archlinuxcn-keyring  --needed 
sudo pacman -S paru yay 


echo "---------------安装 fctix5 输入法---------------"
sudo pacman -S fcitx5-im fcitx5-chinese-addons fcitx5-anthy --needed

echo "---------------设置 fcitx5 的环境变量---------------"
sudo tee -a /etc/environment  > /dev/null << 'EOF'
XIM="fcitx"
GTK_IM_MODULE=fcitx
QT_IM_MODULE=fcitx
XMODIFIERS=@im=fcitx
EOF


echo "---------------安装 字体文件---------------"
sudo pacman -S  noto-fonts noto-fonts-cjk noto-fonts-emoji ttf-jetbrains-mono-nerd  --needed


# sudo pacman -S boost-lib boost protobuf --needed

echo "---------------安装 声音固件---------------"
sudo pacman -S  sof-firmware alsa-ucm-conf alsa-firmware --needed
sudo pacman -S  pipewire wireplumber pipewire-pulse pipewire-alsa pipewire-jack --needed

echo "---------------打开声音固件---------------"
systemctl --user enable --now pipewire pipewire-pulse wireplumber --needed 

echo "---------------打开电源管理设置---------------"
sudo pacman -S power-profiles-daemon --needed


echo "---------------codex 的脚本安装方式---------------"
curl -fsSL https://chatgpt.com/codex/install.sh | sh


echo "---------------安装 蓝牙---------------"
sudo pacman -S  bluez --needed
sudo systemctl enable --now bluetooth 

echo "---------------安装 32位驱动适配文件---------------"
sudo pacman -S --needed mesa lib32-mesa xf86-video-amdgpu vulkan-radeon lib32-vulkan-radeon --needed


echo "---------------安装 intel 驱动---------------"
sudo pacman -S --needed mesa lib32-mesa vulkan-intel lib32-vulkan-intel

echo "---------------安装 nvidia 驱动---------------"
sudo pacman -S --needed linux-headers
sudo pacman -S nvidia-open-dkms nvidia-utils lib32-nvidia-utils


sudo pacman -S libva-utils --needed
vainfo


echo "---------------备份 .bashrc 文件---------------"
cp ~/.bashrc ~/.bashrc.bak

echo "---------------安装常用软件包---------------"
sudo pacman -S --needed bash-completion boost protobuf  screen mpv flatpak gcc clang cmake make zip unzip gwenview  fakeroot debugedit

sudo tee -a ~/.bashrc > /dev/null << 'EOF'
# enable bash completion in interactive shells
if ! shopt -oq posix; then
if [ -f /usr/share/bash-completion/bash_completion ]; then
. /usr/share/bash-completion/bash_completion
elif [ -f /etc/bash_completion ]; then
. /etc/bash_completion
fi
fi

EOF

echo "export PATH='$PATH:/home/moczkrin/BDown'"  >> ~/.bashrc
echo "alias ll='ls -ltr'" >> ~/.bashrc
echo "alias l='ls -q'" >> ~/.bashrc
echo "alias cls='clear'" >> ~/.bashrc

# 缩略图
sudo pacman -S gst-plugins-{base,bad,good,ugly} gst-libav extra/ffmpegthumbnailer --needed
 

/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/tomasklaen/uosc/HEAD/installers/unix.sh)"

# sudo flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
sudo flatpak remote-modify flathub --url=https://mirror.sjtu.edu.cn/flathub
# sudo flatpak remote-modify flathub --url=https://mirrors.ustc.edu.cn/flathub

# sudo flatpak remote-modify flathub --url=https://dl.flathub.org/repo

flatpak install com.mattjakeman.ExtensionManager com.qq.QQ wechat org.telegram.desktop missioncenter kazumi

flatpak install flathub com.github.tchx84.Flatseal

flatpak install flathub com.google.Chrome

flatpak install flathub com.sublimehq.SublimeText

flatpak install flathub com.visualstudio.code

#gnome-hide-topbar

# yay packages
 echo "---------------yay 安装常用软件包---------------"
paru -S google-chrome
paru -S visual-studio-code-bin
paru -S apfs-fuse

# 插件版本
# gsettings set org.gnome.shell disable-extension-version-validation true
# input method panel; dash to dokc ; AppIndicator and KStatusNotifierItem Support; apps menu; caffeine; lock screen background; 

# Maple Mono (Ligature TTF unhinted)
paru -S ttf-maplemono ttf-maplemono-nf-unhinted ttf-maplemono-nf-cn-unhinted
# # Maple Mono NF (Ligature unhinted)
# paru -S 
# # Maple Mono NF CN (Ligature unhinted)
# paru -S 
# Maple Mono (Ligature Variable)
# paru -S ttf-maplemono-variable
# # Maple Mono (Ligature TTF hinted)
# paru -S ttf-maplemono-autohint
# # Maple Mono (Ligature TTF unhinted)
# paru -S ttf-maplemono
# # Maple Mono (Ligature OTF)
# paru -S otf-maplemono
# # Maple Mono (Ligature WOFF2)
# paru -S woff2-maplemono
# # Maple Mono NF (Ligature hinted)
# paru -S ttf-maplemono-nf
# # Maple Mono NF (Ligature unhinted)
# paru -S ttf-maplemono-nf-unhinted
# # Maple Mono CN (Ligature hinted)
# paru -S ttf-maplemono-cn
# # Maple Mono CN (Ligature unhinted)
# paru -S ttf-maplemono-cn-unhinted
# # Maple Mono NF CN (Ligature hinted)
# paru -S ttf-maplemono-nf-cn
# # Maple Mono NF CN (Ligature unhinted)
# paru -S ttf-maplemono-nf-cn-unhinted

# # Maple Mono (No-Ligature Variable)
# paru -S ttf-maplemononl-variable
# # Maple Mono (No-Ligature TTF hinted)
# paru -S ttf-maplemononl-autohint
# # Maple Mono (No-Ligature TTF unhinted)
# paru -S ttf-maplemononl
# # Maple Mono (No-Ligature OTF)
# paru -S otf-maplemononl
# # Maple Mono (No-Ligature WOFF2)
# paru -S woff2-maplemononl
# # Maple Mono NF (No-Ligature hinted)
# paru -S ttf-maplemononl-nf
# # Maple Mono NF (No-Ligature unhinted)
# paru -S ttf-maplemononl-nf-unhinted
# # Maple Mono CN (No-Ligature hinted)
# paru -S ttf-maplemononl-cn
# # Maple Mono CN (No-Ligature unhinted)
# paru -S ttf-maplemononl-cn-unhinted
# # Maple Mono NF CN (No-Ligature hinted)
# paru -S ttf-maplemononl-nf-cn
# # Maple Mono NF CN (No-Ligature unhinted)
# paru -S ttf-maplemononl-nf-cn-unhinted

# # Maple Mono Normal (Ligature Variable)
# paru -S ttf-maplemononormal-variable
# # Maple Mono Normal (Ligature TTF hinted)
# paru -S ttf-maplemononormal-autohint
# # Maple Mono Normal (Ligature TTF unhinted)
# paru -S ttf-maplemononormal
# # Maple Mono Normal (Ligature OTF)
# paru -S otf-maplemononormal
# # Maple Mono Normal (Ligature WOFF2)
# paru -S woff2-maplemononormal
# # Maple Mono Normal NF (Ligature hinted)
# paru -S ttf-maplemononormal-nf
# # Maple Mono Normal NF (Ligature unhinted)
# paru -S ttf-maplemononormal-nf-unhinted
# # Maple Mono Normal CN (Ligature hinted)
# paru -S ttf-maplemononormal-cn
# # Maple Mono Normal CN (Ligature unhinted)
# paru -S ttf-maplemononormal-cn-unhinted
# # Maple Mono Normal NF CN (Ligature hinted)
# paru -S ttf-maplemononormal-nf-cn
# # Maple Mono Normal NF CN (Ligature unhinted)
# paru -S ttf-maplemononormal-nf-cn-unhinted

# # Maple Mono Normal (No-Ligature Variable)
# paru -S ttf-maplemononormalnl-variable
# # Maple Mono Normal (No-Ligature TTF hinted)
# paru -S ttf-maplemononormalnl-autohint
# # Maple Mono Normal (No-Ligature TTF unhinted)
# paru -S ttf-maplemononormalnl
# # Maple Mono Normal (No-Ligature OTF)
# paru -S otf-maplemononormalnl
# # Maple Mono Normal (No-Ligature WOFF2)
# paru -S woff2-maplemononormalnl
# # Maple Mono Normal NF (No-Ligature hinted)
# paru -S ttf-maplemononormalnl-nf
# # Maple Mono Normal NF (No-Ligature unhinted)
# paru -S ttf-maplemononormalnl-nf-unhinted
# # Maple Mono Normal CN (No-Ligature hinted)
# paru -S ttf-maplemononormalnl-cn
# # Maple Mono Normal CN (No-Ligature unhinted)
# paru -S ttf-maplemononormalnl-cn-unhinted
# # Maple Mono Normal NF CN (No-Ligature hinted)
# paru -S ttf-maplemononormalnl-nf-cn
# # Maple Mono Normal NF CN (No-Ligature unhinted)
# paru -S ttf-maplemononormalnl-nf-cn-unhinted
