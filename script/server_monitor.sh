#!/bin/bash
PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
# ==========================
# Linux服务器自动巡检脚本
# ==========================

# 加载配置文件

CONFIG_FILE=/home/ops/linux_monitor/config/config.conf


if [ -f $CONFIG_FILE ];then
    source $CONFIG_FILE
else
    echo "配置文件不存在"
    exit 1
fi

# ==========================
# 基础路径
# ==========================


LOG_DIR=/home/ops/linux_monitor/logs
ALARM_LOG=$LOG_DIR/alarm.log
DATE=$(date +%F)
REPORT=$LOG_DIR/monitor_$DATE.log

mkdir -p $LOG_DIR

# ==========================
# 输出到巡检日志
# ==========================


exec > $REPORT 2>&1

echo "=========================="
echo "服务器巡检报告"
echo "时间：$(date '+%F %T')"
echo "=========================="


# ==========================
# 主机信息
# ==========================


echo "主机名:"

hostname

echo "--------------------------"

echo "IP地址:"
ip addr | grep inet

echo "--------------------------"


# ==========================
# CPU检测
# ==========================


echo "CPU信息:"

CPU_USAGE=$(vmstat 1 2 | tail -1 | awk '{print 100-$15}')

CPU_INT=$(printf "%.0f" "$CPU_USAGE")

echo "当前CPU使用率:${CPU_INT}%"

if [ $CPU_INT -gt $CPU_LIMIT ];then
    echo "CPU告警: 当前${CPU_INT}% 超过阈值${CPU_LIMIT}%"

    {
    echo "========================"
    echo "时间: $(date '+%F %T')"
    echo "主机: $(hostname)"
    echo "类型: CPU"
    echo "当前使用率:${CPU_INT}%"
    echo "阈值:${CPU_LIMIT}%"
    echo "========================"

    } >> $ALARM_LOG

else
    echo "CPU状态正常"
fi

echo "--------------------------"

# ==========================
# 内存检测
# ==========================


echo "内存使用:"

free -h
MEM_USAGE=$(free | awk '/Mem/{printf "%.0f",$3/$2*100}')
echo "当前内存使用率:${MEM_USAGE}%"

if [ $MEM_USAGE -gt $MEM_LIMIT ];then

    echo "内存告警: 当前${MEM_USAGE}% 超过阈值${MEM_LIMIT}%"
    {

    echo "========================"
    echo "时间: $(date '+%F %T')"
    echo "主机: $(hostname)"
    echo "类型: 内存"
    echo "当前使用率:${MEM_USAGE}%"
    echo "阈值:${MEM_LIMIT}%"
    echo "========================"

    } >> $ALARM_LOG

else

    echo "内存状态正常"

fi

echo "--------------------------"

# ==========================
# 磁盘检测
# ==========================

echo "磁盘使用:"

df -h
DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')
echo "根目录使用率:${DISK_USAGE}%"

if [ $DISK_USAGE -gt $DISK_LIMIT ];then
    echo "磁盘告警: 当前${DISK_USAGE}% 超过阈值${DISK_LIMIT}%"
    {
    echo "========================"
    echo "时间: $(date '+%F %T')"
    echo "主机: $(hostname)"
    echo "类型: 磁盘"
    echo "当前使用率:${DISK_USAGE}%"
    echo "阈值:${DISK_LIMIT}%"
    echo "========================"

    } >> $ALARM_LOG


else


    echo "磁盘状态正常"


fi



echo "--------------------------"



# ==========================
# 网络检测
# ==========================

echo "网络状态:"

ping -c 3 www.baidu.com

if [ $? -ne 0 ];then
    echo "网络异常"
    {
    echo "========================"
    echo "时间: $(date '+%F %T')"
    echo "主机: $(hostname)"
    echo "类型: 网络"
    echo "状态: 网络不可达"
    echo "========================"
    } >> $ALARM_LOG
else
    echo "网络状态正常"

fi

echo "--------------------------"


# ==========================
# 进程检测
# ==========================
echo "进程检测:"

PROCESS="sshd"

if ps -ef | grep $PROCESS | grep -v grep >/dev/null
then
    echo "$PROCESS 运行正常"
else
    echo "$PROCESS 异常"

    echo "========================" >> $ALARM_LOG
    echo "时间: $(date '+%F %T')" >> $ALARM_LOG
    echo "主机: $(hostname)" >> $ALARM_LOG
    echo "类型: 进程" >> $ALARM_LOG
    echo "进程: $PROCESS 不存在" >> $ALARM_LOG
    echo "========================" >> $ALARM_LOG
fi

echo "=========================="
echo "巡检结束"
echo "=========================="
