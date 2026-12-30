[← 项目首页](../README.md)

# 在 DeepSeek Harness 中使用《我是笨蛋》

## 一条命令安装（macOS / Linux）

在 macOS 或 Linux 终端运行下面这行命令，也可以直接在 DeepSeek Harness 中请它「运行下面的命令，安装《我是笨蛋》Skill」并附上命令：

```bash
curl -fsSL https://raw.githubusercontent.com/NEMO-Bio/woshi-bendan/v2.1.0/scripts/install-dsh.sh | bash
```

如需同时或单独安装配套英文版 `ask-dumb`（`/ask-dumb`），在末尾追加 `-s -- --en` 即可：

```bash
curl -fsSL https://raw.githubusercontent.com/NEMO-Bio/woshi-bendan/v2.1.0/scripts/install-dsh.sh | bash -s -- --en
```

脚本会自动完成以下工作：

- **安装位置**：默认安装到 `~/.dsh/skills/woshi-bendan/`；如果你设置了 `DSH_HOME` 环境变量，则安装到 `$DSH_HOME/skills/woshi-bendan/`。
- **自动解压与校验**：优先使用 `unzip`，未安装 `unzip` 时自动回退到 `python3`（`python3 -m zipfile`）解压；替换前会校验 `SKILL.md`、`references/drill.md`、`references/evidence.md`、`disable-model-invocation: true` 及版本号，失败时自动回滚旧版本。
- **指定版本**：默认安装 `v2.1.0`，也可以通过 `WOSHI_BENDAN_VERSION` 环境变量覆盖版本号，例如：

```bash
curl -fsSL https://raw.githubusercontent.com/NEMO-Bio/woshi-bendan/v2.1.0/scripts/install-dsh.sh | WOSHI_BENDAN_VERSION=2.1.0 bash
```

参考：[安装脚本源码](../scripts/install-dsh.sh) · [Harness 技能目录说明](https://deepseek-harness.github.io/deepseek-harness/reference/subsystems/skills)

## 手动安装（Windows 或无法直连脚本时）

如果使用 Windows，或当前网络不方便直接执行脚本，可以手动安装：

1. 从 GitHub Release 下载 [`woshi-bendan.zip`](https://github.com/NEMO-Bio/woshi-bendan/releases/download/v2.1.0/woshi-bendan.zip)（或[最新版下载链接](https://github.com/NEMO-Bio/woshi-bendan/releases/latest/download/woshi-bendan.zip)）。
2. 解压 ZIP，得到整个 `woshi-bendan/` 文件夹。
3. 将 `woshi-bendan/` 放入 DeepSeek Harness 的用户技能目录：
   - macOS / Linux：`~/.dsh/skills/woshi-bendan/`（若设置了 `DSH_HOME`，则为 `$DSH_HOME/skills/woshi-bendan/`）
   - Windows：`%USERPROFILE%\.dsh\skills\woshi-bendan\`
4. 确认目录内完整保留了主文件与两条冷路径文件：

```text
~/.dsh/skills/woshi-bendan/
├── SKILL.md
└── references/
    ├── drill.md
    └── evidence.md
```

## 调用与退出

《我是笨蛋》v2.1.0 配置了显式调用（`disable-model-invocation: true`），不会干扰日常普通提问。

- **显式调用**：安装后在 DeepSeek Harness 打开新对话，输入：

```text
/woshi-bendan 什么是热传导方程？
```

- **退出教学模式**：
  - 日常使用常规回答时，直接新开对话提问即可；
  - 如果在已经调用过 Skill 的当前对话里想立刻切回普通风格，直接说「退出教学模式」或「直接给常规回答」，Skill 会立即停止套用。

## 版本核对与旧版覆盖排查

安装完成后，可以在 `/woshi-bendan` 对话中直接询问「你现在用的是哪个版本？」（v2.1.0 会直接报出 `2.1.0`），或直接查看 `SKILL.md` 中的 `metadata.version`。

如果发现读取的仍是旧版本，请按 Harness 的查找优先级排查是否被同名目录覆盖：

1. **项目本地目录优先于用户目录**：检查当前工作目录下是否存在同名的 `.dsh/skills/woshi-bendan/` 或 `.agents/skills/woshi-bendan/`——它们会覆盖全局用户目录中的新版，如不再需要请同步更新或移除。
2. **检查全局旧目录**：若系统里同时存在 `~/.agents/skills/woshi-bendan/` 与 `~/.dsh/skills/woshi-bendan/`，请核对当前 Harness 实际读取的用户目录（以及 `DSH_HOME` 是否指向了其他路径），避免旧版残留生效。

参考：[Harness 技能查找顺序](https://deepseek-harness.github.io/deepseek-harness/reference/subsystems/skills)
