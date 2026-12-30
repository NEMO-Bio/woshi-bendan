[← 项目首页](../README.md)

# 在 DeepSeek Harness 中使用《我是笨蛋》

## 一条命令安装

在 macOS 或 Linux 的终端运行这一行，也可以在 Harness 里请它「运行下面的命令，安装《我是笨蛋》Skill」，并附上命令。

```bash
curl -fsSL https://raw.githubusercontent.com/NEMO-Bio/woshi-bendan/v2.0.1/scripts/install-dsh.sh | bash
```

脚本下载并安装 v2.0.1 到 Harness 的用户技能目录，默认是 `~/.dsh/skills/woshi-bendan/`。如果设置了 `DSH_HOME`，脚本会使用对应的目录。 [脚本源码](../scripts/install-dsh.sh) · [Harness 技能目录说明](https://deepseek-harness.github.io/deepseek-harness/reference/subsystems/skills)

## 调用

安装后在 Harness 打开新对话，输入：

```text
/woshi-bendan 什么是博弈论？
```

想用常规回答时，直接提问。已经调用过 Skill 的对话里，打开新对话可以从干净的教学上下文开始。

## 检查实际版本

新版会在 `SKILL.md` 中标明版本。若仍读到 `~/.agents/skills/woshi-bendan/` 中的旧版，请核对 Harness 使用的用户目录。当前项目如果有同名的 `.dsh/skills/woshi-bendan/` 或 `.agents/skills/woshi-bendan/`，它们优先于用户目录。 [Harness 查找顺序](https://deepseek-harness.github.io/deepseek-harness/reference/subsystems/skills)
