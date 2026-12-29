[← 项目首页](../README.md)

# 在 DeepSeek 里用《我是笨蛋》

## 网页版和 App

打开[可复制的提示词](../prompts/woshi-bendan.txt)，复制全文，粘贴到 [DeepSeek](https://chat.deepseek.com/) 新对话中。把问题写在最后一行，和提示词一起发送。

比如「一根铁棒的左端在加热，怎么判断中间那一段会不会升温？」接着在同一个对话里追问「现在把这个过程写成方程，解释每个符号」。

用英文提问也可以。试试 `What does the word “partial” mean in a partial derivative?`

## DeepSeek Harness

[下载 Skill](https://github.com/NEMO-Bio/woshi-bendan/releases/latest/download/woshi-bendan.zip)，解压后把整个 `woshi-bendan` 文件夹放进项目根目录下的 `.dsh/skills/`。最终路径应为 `.dsh/skills/woshi-bendan/SKILL.md`。[DeepSeek Harness 的本地技能目录](https://deepseek-harness.github.io/deepseek-harness/reference/subsystems/skills)

在该项目中打开新对话，输入「请用 woshi-bendan 讲讲什么是机会成本」。

## 在 Codex 或 Claude Code 中使用 DeepSeek 模型

按 [DeepSeek 的 Codex 配置说明](https://api-docs.deepseek.com/zh-cn/quick_start/agent_integrations/codex/) 或 [Claude Code 配置说明](https://api-docs.deepseek.com/zh-cn/quick_start/agent_integrations/claude_code/) 选择模型。Skill 的[安装与调用方式](../README.md#install)不变。

## 通过 API 调用

仓库里的 [Python 示例](../integrations/deepseek.py) 会读取 [SKILL.md](../skills/woshi-bendan/SKILL.md) 的正文，作为系统提示词发给 DeepSeek。只用 Python 3 标准库。

1. [下载完整仓库](https://github.com/NEMO-Bio/woshi-bendan/archive/refs/heads/main.zip)，解压后在仓库根目录打开终端。只下载 Skill 安装包不会包含脚本。
2. 按[官方说明](https://api-docs.deepseek.com/zh-cn/)在本地设置环境变量 `DEEPSEEK_API_KEY`。请把密钥留在本机。
3. 提问一次，或不带参数启动连续对话。

```bash
python3 integrations/deepseek.py "我买了张不能退的电影票。什么是沉没成本？"
```

```bash
python3 integrations/deepseek.py
```

输入空行或 `/quit` 结束对话。

脚本使用 `deepseek-flash`。连续对话会把本次会话的历史问答随下一条问题一同发给 DeepSeek，调用按账户的 API 规则计费。[多轮对话说明](https://api-docs.deepseek.com/zh-cn/guides/multi_round_chat/) · [模型与价格](https://api-docs.deepseek.com/zh-cn/quick_start/pricing/)

脚本的单次请求、多轮历史和错误处理已通过本地模拟测试，尚未用真实密钥调用 DeepSeek。
