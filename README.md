# 非常圆桌（Feichang Roundtable）

让本机的反重力（Antigravity `agy`）、Claude Code、Codex（以及可选的 Muse、Grok Bot）围坐一桌，在你自己的电脑上**独立盲答、互相挑刺、交叉派活与审查改动**。

零第三方依赖：后端只用 Python 3.9+ 标准库，前端单文件原生 HTML/CSS/SVG/JS，只监听本机 `127.0.0.1`。

![非常圆桌界面预览](docs/preview.png)

## 第一次用

1. 下载或克隆本仓库到固定位置（Windows 建议路径里不要带特殊符号，例如 `D:\feichang-roundtable`）：
   ```bash
   git clone https://github.com/zhangyida912-del/feichang-roundtable.git
   ```
2. （可选，Windows）双击 `install-ai.bat`：按提示安装反重力命令行版与 Claude Code，并打开登录页；已经装过的会自动跳过。Codex 命令行装好登录后也会自动识别。
3. 启动工作台：
   - **Windows**：双击 `start.bat`，浏览器会自动打开（黑色窗口别关，关了工作台就停）。
   - **macOS / Linux**：在终端运行 `bash start.sh`（或 `python3 server.py`）。
4. 点左下角“成员设置”，给已安装的 AI 点一次“测试”。

需要 Python 3.9 或更新版本，不用 `pip install` 任何包。

## 三种玩法

- **圆桌讨论**：第 1 轮各自盲答（互相看不到），第 2–3 轮按顺序挑别人方案里最大的问题并决定是否改主意，最后由主持人拍板写出结论与待你决定的事项。
- **各答一次**：同一个问题，每个 AI 独立答一次。
- **派活**：先把你的项目文件夹复制一份副本，一个 AI 在副本里改文件，另一个 AI 逐文件审查（不合格自动返工一次）。你在网页里点“看改动”逐行看完 diff、点“批准”后，才会写回真正的项目文件夹；被覆盖的原文件会自动打包备份在 `shared/backups/`。副本不含 `node_modules` 和 `.git`，AI 在副本里删文件也不会删你的原文件。

## 用反重力（`agy`）要注意

`agy` 从 1.5.17 起有个上游问题：同时开两个实例时，后开的可能会接管正在跑的对话并多花额度。工作台内部已经加了排队锁，一次只跑一个；你在用非常圆桌时，也别在别的终端同时跑 `agy`。讨论中途点“停止”后，下次启动它可能会接着跑没完的对话，尽量等它说完。

## 接 Muse 和 Grok Bot（可选）

都在“成员设置”最下面。它们是聊天型成员，工作台没法从底层锁成只读，所以只参加文字讨论，不能派活改文件，收件箱也不会默认叫它们。

- **Muse**：打开 Muse4AI，建一个专门讨论的员工；在“设置 → API & agent”建一把权限为 `generate`（不要选 `staff`）的钥匙（`msk_` 开头）；直接在非常圆桌“成员设置 → Muse”里粘贴钥匙保存即可（留空员工代号会自动选第一个员工，也可点选切换）。使用时 Muse4AI 要开着。
- **Grok Bot**：建一个只由 Webhook 触发的流程，把 Webhook 地址和钥匙填到工作台（钥匙只存本机 `%APPDATA%/roundtable/secrets.json` 或 `~/.config/roundtable/secrets.json`，不进 `shared/` 文件夹，也不回显）。它通过写本机回信文件交回复，建议保持“每次询问”，看清弹窗再批准。

## 状态面板与悬浮小窗

- 圆桌聊完后，必须由你本人拍板的选择题会列在右侧“等你处理”，点一下即记录，不会偷偷再调 AI。
- 派活改动也在这里等批准；如果你后来自己手动改过原项目里的同名文件，工作台会拒绝覆盖，防止冲掉你的新内容。
- Chrome / Edge 支持“置顶小窗”（Document Picture-in-Picture）一直浮在桌面上盯进度；点“打开提醒”后聊完会弹系统通知。
- 左下角统计每个 AI 当天调用次数、token 用量与最近一次健康状态；默认每天最多调用 80 次，可在“成员设置”调整。

状态面板、批准流程和悬浮小窗的思路借鉴自 [Agent HUD](https://github.com/jazzenchen/agent-hud-open)，代码完全独立编写。

## 安全说明

- 服务只绑定 `127.0.0.1`，校验 `Host`、`Origin`、一次性 `X-Token` 与 CSP nonce，网页不联外网。
- 讨论模式锁只读工具；派活模式只允许在 `shared/stage/` 副本里读写文件，禁用了命令执行，也**没有使用任何“跳过全部审批”的危险参数**。
- 这些限制由各家官方命令行自身执行，不属于操作系统级沙箱隔离；项目文件夹里请不要放明文密码和私钥。
- 发送的讨论内容会传给你勾选参加的那几家 AI，消耗你自己的账号额度。

## 让外部聊天 AI 通过收件箱进群

把自动生成的 `shared` 文件夹授权给桌面聊天客户端（如支持本地文件夹读写的 AI 助手），按下面格式往 `shared/inbox/` 放一个 `.md` 文件，1.5 秒内就会自动开会（写入时建议先写 `.tmp`，写完再改名为 `.md`）：

```markdown
---
title: 标题
members: agy,claude,codex
rounds: 2
host: claude
---
要讨论的正文
```

- `members`、`rounds`、`host` 可省略；加 `mode: ask` 为各答一次。
- 在已有讨论里追加发言：加 `room: 讨论编号`；只留言不唤醒 AI：再加 `run: no`。
- 查进度读 `shared/index.json`；读讨论与结论看 `shared/rooms/<编号>/chat.md` 和 `conclusion.md`。
- `index.json` 里的 `waiting_for_user` 是留给用户本人拍板的问题。
- 收件箱只能发起文字讨论，不能发起“派活”改文件，也不能替用户批准改动；每小时最多自动开启 12 场。

## 许可证

[MIT License](LICENSE)
