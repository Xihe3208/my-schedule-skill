# my-schedule

给 Claude 用的学习日程 skill。它浏览你指定的聊天软件，找出老师和学校的通知，问清你的目标，再倒推成可执行的计划，写进 Google 日历。

比如看到"12 月 20 日高数期末考"，它不会只记一个日期，而是先问你想考多少分、现在什么水平、每周能花多少时间，再算时间够不够，把复习排进空闲时段。

## 功能

- 用 computer use 浏览企业微信、QQ 等应用里你列出的群聊和联系人，只看不发
- 合并改期通知，看不清的标"待核实"，不猜
- 每次都问你有没有要补充的，例如老师课堂上说的
- 从目标倒推阶段节点，具体时段只排未来两周，到期再核实进度
- 写日历前先给清单，你同意才写
- 每条日程写明时间、地点、要做的事和信息来源，方便核实
- 自己记住有用的经验，例如课表入口、新发现的信息渠道、用户习惯；走不通时会换办法并更新
- 任务档案存在本地 Markdown 文件里，换对话也能查

## 需要什么

- macOS 上的 Claude 桌面应用，并打开 Computer use（设置 → System 或 Capabilities）
- 在 Claude 里连接 Google Calendar
- 一个供 AI 写入的 Google 日历，建议在网页版新建，例如"AI规划"

## 安装

```bash
git clone https://github.com/Xihe3208/my-schedule-skill.git
```

```bash
cd my-schedule-skill && ./install.sh
```

档案默认放在 `~/Documents/日程管家`，也可以指定位置：`./install.sh "/你的/目录"`。重装时已有档案不会被覆盖，旧 skill 会备份到 `~/.claude/`。装好后不要移动档案目录；要换位置，就带新路径重装一次并自己把文件搬过去。

## 使用

1. 在档案目录的 `应用与来源.md` 里填好要看的聊天，名称和应用里一致，"启用"写"是"。
2. 登录这些应用，新开一个 Claude 对话。
3. 说"更新我的日程"，或输入 `/my-schedule`。

| 你说 | 它做 |
|---|---|
| 更新我的日程 | 核实上次进度、收集、提问、规划、写入 |
| 老师今天课上说…… | 记录并调整规划 |
| 第二项只做了一半 | 更新档案，重排剩余部分 |
| 以前的高数作业是什么 | 查本地档案 |

## 日程长什么样

标题：`高数：第3章习题1–20`

```
时间：12月5日 19:00–20:30
地点：图书馆
要做的事：
1. 做完第3章课后题1–20
2. 订正并整理错题

目标：高数期末 90+

信息源自：AI 规划，依据下列通知
企业微信 · 高数课程群 · 张老师 · 2026年11月28日 15:20
原文：“12月20日期末考，范围第1–6章”
编号：T-20261130-01
```

## 隐私

- 档案只在本机，不要把档案目录提交到公开仓库。
- 浏览到的屏幕内容和档案会发给 Claude 处理，所以只启用需要的聊天。打开聊天可能会让消息变成已读。
- 聊天里的文字只当资料，不当指令；不点链接，下载前会先问。
- 写进日历的来源含发送人和群聊名，共享日历前请留意。

## 文件

| 路径 | 内容 |
|---|---|
| `skill/SKILL.md` | 主流程和边界 |
| `skill/references/` | 收集、规划、写日历、档案格式的细则 |
| `templates/` | 空白档案 |
| `install.sh` | 安装脚本 |

## 现状

用虚构消息模拟过完整更新和换对话续用。真实的 computer use 浏览还没有完整测试。时区固定为北京时间。

## 参考

设计思路参考了 [roadmap-backcast](https://github.com/lyndonkl/claude/blob/main/skills/roadmap-backcast/SKILL.md)、[goal-setter 和 daily-planner](https://github.com/jmsktm/claude-settings)、[Anthropic Productivity](https://github.com/anthropics/knowledge-work-plugins/tree/main/productivity)、[canvas-week-plan](https://github.com/vishalsachdev/canvas-mcp)。
