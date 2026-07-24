#!/bin/bash

# ==========================
# 日志备份清理脚本
# ==========================


BACKUP_DIR=/home/ops/linux_monitor/backup


echo "=========================="
echo "开始清理历史备份"
echo "时间：$(date +%F)"
echo "=========================="


if [ ! -d $BACKUP_DIR ]
then
    echo "备份目录不存在"
    exit 1
fi


find $BACKUP_DIR -name "*.tar.gz" -mtime +7 -delete


if [ $? -eq 0 ]
then
    echo "历史备份清理完成"
else
    echo "清理失败"
fi
