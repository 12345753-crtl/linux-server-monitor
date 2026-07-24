#!/bin/bash

# ===============================
# Linux服务器自动化巡检系统
# Author: ops
# ===============================


# 权限检查
if [ $UID -ne 0 ]
then
    echo "请使用root权限执行该脚本"
    exit 1
fi


# 当前日期
DATE=$(date +%F)


# 项目目录
BASE_DIR=/home/ops/linux_monitor


# 日志源目录
LOG_SOURCE=/var/log


# 备份目录
BACKUP_DIR=$BASE_DIR/backup


echo "=============================="
echo "开始备份日志..."
echo "时间：$DATE"
echo "=============================="


tar -czf $BACKUP_DIR/log_$DATE.tar.gz $LOG_SOURCE


if [ $? -eq 0 ]
then
    echo "日志备份成功！"
else
    echo "日志备份失败！"
fi
