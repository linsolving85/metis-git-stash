# METIS Linux 主機關卡：寫到一半被叫走（git stash）。平台會讓容器保持運作，所以不需要 CMD。
FROM debian:stable-slim

ENV LANG=C.UTF-8 LC_ALL=C.UTF-8 LESSCHARSET=utf-8 LESS=-FRX

# 開終端機直接在專案資料夾，不印歡迎畫面（簡易模式）
RUN apt-get update && apt-get install -y --no-install-recommends git less \
    && rm -rf /var/lib/apt/lists/* \
    && useradd -m -s /bin/bash student \
    && echo 'cd ~/club-website' >> /home/student/.bashrc \
    && echo "bind 'set enable-bracketed-paste off'" >> /home/student/.bashrc \
    && echo 'export LANG=C.UTF-8 LC_ALL=C.UTF-8 LESSCHARSET=utf-8 LESS=-FRX' >> /home/student/.bashrc

# 任務說明、判讀說明（不會自動印出，需要時再 cat）
COPY --chown=student:student --chmod=0644 home/notes.txt home/guide /home/student/

# 以 student 身分建立有暫存（stash）的專案（答案只存在 Git 的暫存裡）
COPY --chmod=0755 build/make-repo.sh /tmp/make-repo.sh
USER student
RUN git config --global user.name "Patty" \
    && git config --global user.email "patty@infoclub.example" \
    && /tmp/make-repo.sh
USER root
RUN rm /tmp/make-repo.sh
