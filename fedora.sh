sudo sed -e 's|^metalink=|#metalink=|g' \
         -e 's|^#baseurl=http://download.example/pub/fedora/linux|baseurl=https://mirrors.ustc.edu.cn/fedora|g' \
         -i.bak \
         /etc/yum.repos.d/fedora.repo \
         /etc/yum.repos.d/fedora-updates.repo
         
sudo dnf makecache

sudo dnf update -y

sudo dnf install https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm

# sudo dnf install https://mirrors.ustc.edu.cn/rpmfusion/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm https://mirrors.ustc.edu.cn/rpmfusion/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm

sudo dnf clean all
sudo dnf makecache


# sudo dnf install kmodtool akmods mokutil openssl kernel-devel-$(uname -r) 
#
# sudo dnf install akmod-nvidia
#
# sudo dnf install xorg-x11-drv-nvidia-cuda
#
# sudo dnf mark user akmod-nvidia
# sudo akmods --force --kernels $(uname -r)

modinfo -F version nvidia
# 输出版本号比如
# 570.144


flatpak  remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
#
sudo  flatpak remote-modify flathub --url=https://mirrors.ustc.edu.cn/flathub
# curl  -fsSL https://sing-box.app/install.sh | sh

sudo dnf install apfs-fuse mpv

/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/tomasklaen/uosc/HEAD/installers/unix.sh)"


sudo dnf install  ImageMagick img2pdf yt-dlp cmake make gcc clang screen rsync
# fcitx5-qt fcitx5-chinese-addons fcitx5-configtool fcitx5-anthy
sudo dnf swap ffmpeg-free ffmpeg --allowerasing

## fedora brew installation
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
test -d ~/.linuxbrew && eval "$(~/.linuxbrew/bin/brew shellenv)"
test -d /home/linuxbrew/.linuxbrew && eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
echo "eval \"\$($(brew --prefix)/bin/brew shellenv)\"" >> ~/.bashrc
## fedora brew installation
