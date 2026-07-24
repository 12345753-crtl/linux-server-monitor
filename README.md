# Linux Server Monitor

## 项目介绍

Linux Server Monitor 是一个基于 Shell 编写的 Linux 服务器自动巡检系统。
通过 Bash 脚本实现服务器 CPU、内存、磁盘、网络以及关键进程状态检测，并结合 Crontab 实现定时自动巡检。
当服务器资源超过设定阈值时，系统会自动生成告警日志，帮助运维人员快速发现服务器异常。

---

## 技术栈

- Linux
- Shell Script (Bash)
- Crontab
- Vim
- Systemctl
- Linux 常用命令

---

## 项目结构

```text
linux_monitor/

├── config/
│   ├── config.conf        # 巡检阈值配置
│   └── monitor.conf       # 监控配置

├── script/
│   ├── server_monitor.sh  # 主巡检脚本
│   ├── server_check.sh    # 服务检测脚本
│   └── clean_backup.sh    # 备份清理脚本

├── logs/
│   ├── monitor.log        # 巡检日志
│   └── alarm.log          # 告警日志

└── README.md
```

---

## 实现功能

### 1. CPU监控

检测服务器 CPU 使用率。

支持：

- CPU阈值配置
- 超限告警
- 告警日志记录


### 2. 内存监控

检测：

- 总内存
- 已使用内存
- 内存使用率

超过阈值自动记录异常。


### 3. 磁盘监控

检测根目录：

```text
/
```

磁盘使用情况。

超过设定阈值生成告警。


### 4. 网络检测

通过 ping 检测服务器网络连通性。

例如：

```bash
ping www.baidu.com
```


### 5. 服务检测

检测关键服务运行状态。

当前支持：

```text
sshd
```


### 6. 日志管理

巡检结果保存：

```text
logs/monitor_日期.log
```

异常信息保存：

```text
logs/alarm.log
```


### 7. 定时巡检

通过 Crontab 实现自动执行：

```cron
*/5 * * * * /home/ops/linux_monitor/script/server_monitor.sh
```

每5分钟自动完成一次服务器巡检。

---

## 配置文件

修改：

```text
config/config.conf
```

即可调整监控阈值。

示例：

```conf
CPU_LIMIT=80
MEM_LIMIT=90
DISK_LIMIT=85
```

---

## 使用方法

### 手动执行

```bash
bash script/server_monitor.sh
```

或者：

```bash
./script/server_monitor.sh
```

### 查看巡检日志

```bash
cat logs/monitor_日期.log
```

### 查看告警日志

```bash
cat logs/alarm.log
```

---

## 项目亮点

### 1. 配置与代码分离

通过配置文件管理监控阈值，无需修改脚本即可调整检测策略。


### 2. 自动化巡检

利用 Crontab 实现无人值守服务器检查。


### 3. 异常告警机制

资源超过阈值后自动生成告警日志，提高故障发现效率。


### 4. Shell自动化能力

结合 Linux 常用命令，实现服务器状态自动采集。

---

## 项目运行流程

```text
Crontab
   |
   v
server_monitor.sh
   |
   v
读取配置文件
   |
   v
CPU/内存/磁盘/网络/服务检测
   |
   v
生成巡检报告
   |
   v
异常写入 alarm.log
```

---

## 后续优化方向

- 增加邮件告警
- 增加钉钉/企业微信通知
- 接入 Prometheus + Grafana
- 增加 Web 可视化监控页面

---

## Author

12345753-crtl
