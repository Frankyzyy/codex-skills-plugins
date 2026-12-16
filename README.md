# Codex Skills & Plugins
Windows 10/11 私人配置库。登录 GitHub 后点 **Code → Download ZIP**，完整解压，双击 **Start.cmd**。无需再解压 skills.zip。首次使用请先登录 Codex 和 Antigravity。安装会发出一次公开数学题，使用会员额度。
 
[插件清单](plugins.md) · [Nature Skills](https://github.com/Yuan1z0825/nature-skills) · [K-Dense](https://github.com/K-Dense-AI/scientific-agent-skills)
# Windows 10/11 科研环境迁移

先安装并登录 Codex。建议在 Antigravity 桌面端登录有 Carbon High 权限的 Google 账号。将整个压缩包复制到新电脑，解压到短路径，双击 Start.cmd。若 Windows 标记为来自互联网，请先核实包来源和脚本，确认可信后在 ZIP 属性中解除锁定再解压。单位电脑按管理员策略执行。

## 自动执行
- 校验 skills.zip 并安装到 CODEX_HOME 或当前用户 .codex 的 skills 文件夹。保留已有同名目录，重复项在 stage 目录供人工比较。新版本不会覆盖已有版本。
- 使用现有 Python，缺少时尝试通过 winget 安装 Python 3.12。若失败，请安装 Python 3 并加入 PATH 后重试。
- 缺少标准位置的 agy.exe 时从 Google 官方更新源下载并验证 Google LLC 签名。通过完整路径调用，无需改 PATH。按提示登录，检查模型，并向 Carbon High 发送一次 test.txt 中的公开矩阵题，预期秩为 1。每次完整运行可能消耗一次会员额度。不会购买 API。
- 重启 Codex，输入 $dual-ai-research 即可检查技能。若登录失败，在 PowerShell 运行 & "$env:LOCALAPPDATA\agy\bin\agy.exe" login 再重试。
- 账号、令牌、研究文件、聊天历史、Conda 环境和插件授权均未复制。在 Codex 插件页检查 Canva、Firecrawl、GitHub，按需连接。文档、PDF、演示文稿和表格依赖目标端内置能力。各科研技能专用依赖按具体任务安装。

## 对话摘要和可复制的项目偏好
项目规则和研究数据由各项目独立管理。
技能快照包括 Yuan1z0825/nature-skills 的 24 个技能与共享包、K-Dense-AI/scientific-agent-skills 的 statistical-analysis、scientific-visualization、peer-review，以及自定义 dual-ai-research。开题技能调用名为 researchwrite。
科研绘图优先 nature-figure，中文标注，保留 Python 源码、PNG 和矢量 PDF。用 nature-academic-search 检索，nature-ref-verifier 核验，Firecrawl 辅助找公开页面。用 nature-reviewer 或 peer-review 审稿。PPT 优先复用模板与原图，局部修改，按需使用 nature-paper2ppt 和 Canva。未保证节省额度。上述偏好可复制到项目 AGENTS.md，本包不改项目。
仅明确提出双模型协作时调用 Gemini 4 Carbon High，默认一次。先独立判断，再核对证据与分歧。只发送公开或获准脱敏的内容，Codex 负责本地更改。示例：启动双模型协同，仅用公开数学原理，讨论病态逆问题中 Ridge 与 TSVD 的区别。


旧版原装协同脚本会自动升级至 Carbon High，手动改过的脚本保留。
