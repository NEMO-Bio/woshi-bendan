<h1 align="center">我是笨蛋.skill [Ask-Dumb]</h1>

<p align="center">
  <strong>简体中文</strong> · <a href="README.en.md">English (AskDumb)</a>
</p>

---

<p align="center">
  <img src="assets/cover.jpg" alt="我是笨蛋" width="880" />
</p>

<h3 align="center">我是个外行，但我不是小孩。</h3>

<p align="center">
  <em>Treat me like an outsider, not a five-year-old.</em>
</p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-2ea44f?style=flat-square" alt="License: MIT" /></a>
  <a href="https://agentskills.io"><img src="https://img.shields.io/badge/Standard-Agent%20Skills-7c3aed?style=flat-square" alt="Agent Skills Standard" /></a>
  <a href="#quick-start"><img src="https://img.shields.io/badge/Runtime-Codex%20%7C%20Claude%20Code%20%7C%20DeepSeek%20Harness-0969da?style=flat-square" alt="Runtime" /></a>
  <a href="https://github.com/NEMO-Bio/woshi-bendan/releases/tag/v2.1.0"><img src="https://img.shields.io/badge/Release-v2.1.0-f59e0b?style=flat-square" alt="Release v2.1.0" /></a>
  <a href="README.en.md"><img src="https://img.shields.io/badge/English-AskDumb%20(%2Fask--dumb)-e11d48?style=flat-square" alt="English Version: AskDumb" /></a>
</p>

<p align="center">
  《我是笨蛋》是一个面向成人的跨领域知识学习 Skill。<br />
  我们希望通过这个技能，真正降低理解新知识的门槛，同时不减损知识原本的深度——<br />
  既不讲降智童话，也不甩一段百科定义让你硬背。
</p>

<br />

<p align="center">
  <a href="#fatal-flaws">四个硬伤</a> ·
  <a href="#examples">效果示例</a> ·
  <a href="#quick-start">快速开始</a> ·
  <a href="#how-it-works">工作原理</a> ·
  <a href="https://github.com/NEMO-Bio/woshi-bendan/releases/latest/download/woshi-bendan.zip">下载 Skill</a>
</p>

<br />

---

<br />

<a id="fatal-flaws"></a>

## LLM 教知识，最常见的 3+1 个硬伤 [Fatal Flaws of Native LLM Teachers]

### 1. 一次性信息倾倒

> **用户 >** 我对免疫学是外行，CAR-T 怎么认出癌细胞的？为什么对实体瘤效果差很多？
>
> **默认 LLM：** <u>CAR-T 疗法是近十几年肿瘤治疗领域最具突破性的技术之一，创造了“一次回输、临床治愈”的奇迹。</u> <strong>$\color{#cf222e}{\underline{\text{← 先替科学界发表获奖感言}}}$</strong> 普通 T 细胞需要对方把蛋白摆在 <u>**MHC 展台**</u> 上，再用 <u>**TCR**</u> 识别；CAR-T 回输后会释放 <u>**穿孔素**</u>、<u>**颗粒酶**</u>，但可能引发 <u>**On-target, off-tumor toxicity**</u>、<u>**CRS**</u> 与 <u>**ICANS**</u>。面对实体瘤时，由于 <u>**肿瘤异质性**</u>、缺乏 <u>**趋化因子**</u> 以及恶劣的 <u>**TME**</u>，肿瘤会招募 <u>**Treg**</u>、<u>**MDSC**</u> 并释放 <u>**PD-L1**</u> 与 <u>**TGF-β**</u>，最终导致 <u>**T 细胞耗竭**</u>…… <strong>$\color{#cf222e}{\underline{\text{← 一屏连砸 13 个陌生术语，读到第三段已忘第一个}}}$</strong>

<br />

### 2. 维基百科式倒序

> **用户 >** 我没学过偏微分方程，热传导方程 $\frac{\partial T}{\partial t} = \alpha \frac{\partial^2 T}{\partial x^2}$ 到底在讲什么？
>
> **默认 LLM：** <u>**偏微分方程是含有未知多元函数的偏导数的方程，按性质可分为椭圆型、抛物型和双曲型。**</u> <strong>$\color{#cf222e}{\underline{\text{← 第一行得等你把整本书读完才看得懂}}}$</strong> 热传导方程是物理学和工程领域最核心的抛物型方程之一，其中 <u>$T(x,t)$ 为温度场，$\frac{\partial T}{\partial t}$ 为时间一阶偏导，$\alpha$ 为热扩散系数，$\frac{\partial^2 T}{\partial x^2}$ 为空间二阶偏导</u>…… <strong>$\color{#cf222e}{\underline{\text{← 一个例子没见，先把符号表报一遍菜名}}}$</strong>

<br />

### 3. 流畅度幻觉

> **用户 >** Transformer 的自注意力机制是怎么工作的？
>
> **默认 LLM：** ……拿 Query 和每个 Key <u>**算相关度**</u>、用 Softmax <u>**归一化成权重**</u>、再把 Value <u>**加权融合**</u>，随后通过多头注意力并行提取语法、指代与语义特征。<u>**既解决了“健忘症”，又能并行计算，成为后来大语言模型爆发的基石。**</u> <strong>$\color{#cf222e}{\underline{\text{← 全程丝滑代劳，读完频频点头以为懂了}}}$</strong>
>
> *合上窗口，朋友追问一句“那把词序打乱，纯自注意力算出来会变吗？”* <strong>$\color{#cf222e}{\underline{\text{← 换个条件立刻卡壳，只能回头翻聊天记录}}}$</strong>

<br />

### +1. 盲目降智与记忆绑架

> **用户 >** 刚才太难了，讲简单点。
>
> **默认 LLM：** <u>**CAR-T 就像装了 GPS 制导雷达的免疫特种兵，专门精准追杀癌细胞坏蛋！**</u> <strong>$\color{#cf222e}{\underline{\text{← 台阶放矮了，楼直接拆成平房}}}$</strong> 另外，看你之前写过 Python，<u>**你可以把免疫识别想象成微服务里的 JWT 鉴权，把进化树想象成 Git 分支合并**</u>…… <strong>$\color{#cf222e}{\underline{\text{← 记住你干哪行，就把整个世界焊死在工位上}}}$</strong>

<br />

---

<br />

<a id="examples"></a>

## 效果示例 [Examples]

以下为启用《我是笨蛋》v2.1.0 后的真实对话摘录，篇幅较长的中间段落以 `……` 略去。

### 示例 1：Transformer 自注意力是什么？

```text
用户 > Transformer 自注意力是什么？
```

<details open>
<summary><strong>LLM Teacher:</strong></summary>

看两句话：**「他咬了一口苹果」**和**「他修好了一台苹果」**。如果模型像查固定词典那样，给每个词只配一串不变的数字来记录含义，两句话里的「苹果」拿到的数字完全一样——光看这个词本身，模型分不清它是水果还是电子设备。要分清，「苹果」必须从同句里的其他词收集线索，改写自己这串数字。

如果让线索像接力赛一样从第一个词逐个往后传，句子一长，前面很远的线索就会在传话中被不断冲淡。Transformer 的做法是取消接力：**让句子里的每个词直接去扫同句里的所有词（包括它自己），按相关程度决定从每个词那里吸收多少信息，再拼出自己的新数字。** 这套让一句话内部“词直接看词、动态改写自己”的机制，就叫**自注意力（self-attention）**。

……

模型先拿每个词原本的那串数字，分别乘上三组可训练参数，拆出三份不同用途的数字：**查询（Query，$Q$）**、**键（Key，$K$）**与**值（Value，$V$）**。紧盯**「他 / 修好了 / 一台 / 苹果」**里的「苹果」，拿它的 $Q$ 分别与 4 个词的 $K$ 算匹配分、折算成总和为 1 的占比，再按比例混合每个词的 $V$：

| 句子里的词 | 用来被匹配 | 与「苹果」的 $Q$ 匹配后的占比（示意假设） | 贡献的信息 |
| :--- | :---: | :---: | :--- |
| 他 | $K_{\text{他}}$ | 0.05 | $V_{\text{他}}$（人物主语） |
| 修好了 | $K_{\text{修好了}}$ | 0.45 | $V_{\text{修好了}}$（维修设备） |
| 一台 | $K_{\text{一台}}$ | 0.30 | $V_{\text{一台}}$（机器量词） |
| 苹果 | $K_{\text{苹果}}$ | 0.20 | $V_{\text{苹果}}$（自身原义） |

$$
\text{苹果}_{\text{新}} = 0.05\,V_{\text{他}} + 0.45\,V_{\text{修好了}} + 0.30\,V_{\text{一台}} + 0.20\,V_{\text{苹果}}
$$

这一步算完，「修好了」和「一台」带来的信息合起来占了 75%，「苹果」的新数字就自动偏向了电子设备……

……

- **纯自注意力本身分不清词序**：回头看上面的加法算式——加法不认顺序。只靠 $Q$、$K$ 配对和把 $V$ 相加，在它眼里「猫追狗」和「狗追猫」只是同一袋词。所以 Transformer 在进入自注意力之前，必须先往每个词的初始数字里混入它在句中的位置信息，后续配对才能分出前后。

顺手留一个检验直觉的小问题：如果完全不给词加入位置信息，且每个词都能同时看到全句，那么在**「他修好了一台苹果，顺手吃了一个苹果」**里，前后两个「苹果」经过一轮自注意力后，算出的新表示会不一样吗？

</details>

<br />

### 示例 2：CAR-T 是什么？有什么用？

```text
用户 > CAR-T 是什么？有什么用？
```

<details open>
<summary><strong>LLM Teacher:</strong></summary>

肿瘤细胞明明是人体里的“异类”，可血液里专门负责清除异常细胞的免疫细胞——**T 细胞（T cell）**——却常常贴着它游过去，毫无反应。原因在于普通 T 细胞不会直接看对方外表长什么样，而是要等对方把内部蛋白拆成小段、挂到细胞膜上核验；很多肿瘤细胞会主动撤掉这些展示位置，T 细胞收不到异常片段，就不会启动攻击。

为了让 T 细胞绕开这道卡点，科学家把 T 细胞采出来，在体外让它膜表面长出一种横跨膜内外的拼接蛋白——**嵌合抗原受体（Chimeric Antigen Receptor，简称 CAR）**：外端直接咬住目标细胞表面的特定蛋白（**抗原，antigen**，如 B 细胞白血病表面的 CD19），内端接在激活通路上，一旦咬住立刻触发杀伤并分裂扩增。

| 细胞类型 | 怎么认出目标 | 认出后怎么反应 |
| --- | --- | --- |
| 普通 T 细胞 | 等对方把内部蛋白拆成片段、摆到膜上核验 | 对方少摆或不摆片段，就不启动攻击 |
| 抗 CD19 CAR-T 细胞 | 外端直接咬住细胞表面的 CD19 蛋白 | 内端立刻启动杀伤并分裂扩增（带 CD19 的正常 B 细胞也会一起被清除） |

这里有一个最关键的边界：**CAR-T 认的不是“这个细胞有没有癌变”，而是“它表面有没有指定蛋白”**。正常 B 细胞表面同样带有 CD19，会被一并清掉；临床上承受得起，是因为人体缺少正常 B 细胞后仍能存活并可输注抗体代偿，而心脏、肺部的正常蛋白则碰不得。

……

- **已获批的核心用途**：复发或难治的特定血液肿瘤（如带 CD19 的 B 细胞白血病/淋巴瘤、带 BCMA 的多发性骨髓瘤）。
- **临床研究中的新方向**：重症自身免疫病（如难治性系统性红斑狼疮）——刚才的“清零 B 细胞”换个病种反而成了重置失控免疫的机会，目前仍处于临床试验阶段。
- **为什么难治大多数实体瘤**：既难找到不牵连重要脏器的安全靶点，又难钻进致密肿块并在免疫抑制环境里保持活性。

如果顺着这套机制往外推一步：假设少数白血病细胞在治疗后发生变异，表面不再长出 CD19 蛋白，已经留在患者体内的抗 CD19 CAR-T 细胞还能认出并清除它们吗？

</details>

<br />

### 示例 3：黎曼猜想是什么？为什么现在网上大家都说它是莱文特-克劳德-黎曼定理了？

```text
用户 > 黎曼猜想是什么？为什么现在网上大家都说它是莱文特-克劳德-黎曼定理了？
```

<details open>
<summary><strong>LLM Teacher:</strong></summary>

把素数从小到大排出来：$2, 3, 5, 7, 11, 13, 17, 19, 23, 29, \dots$。凑近看它们毫无章法，但退远了数“小于 $x$ 的素数一共有几个”，真实个数紧贴着一条光滑曲线小幅晃动。数学家真正想搞清楚的是：**这个真实个数偏离光滑曲线的误差，最多能晃出多大？**

1859 年，黎曼把这笔账转到了一个无穷求和上，并把它光滑补全到了复数平面，得到**黎曼 $\zeta$ 函数（Riemann zeta function）**：

$$
\zeta(s) = 1 + \frac{1}{2^s} + \frac{1}{3^s} + \frac{1}{4^s} + \cdots = \sum_{n=1}^{\infty} \frac{1}{n^s}
$$

素数计数的上下晃动正好可以拆成一排误差波，每一条波对应一个让 $\zeta(s) = 0$ 的**非平凡零点（non-trivial zeros）**：

| 非平凡零点的坐标 | 决定误差波的什么 | 直观后果 |
| --- | --- | --- |
| 横坐标（实部 $\sigma$） | 振幅随 $x$ 增大的速度（量级约 $x^{\sigma}$） | 越往右偏，素数计数的误差摆幅就越失控 |
| 纵坐标（虚部） | 波上下摆动的频率 | 决定误差每隔多久来回震荡一次 |

所有非平凡零点都严格关于 $\frac{1}{2}$ 这条竖线左右对称——哪怕有一个偏到 $0.2$，它的镜像搭档就会落在 $0.8$，给误差砸进一条按 $x^{0.8}$ 疯长的巨波。黎曼猜想赌的就是：**所有非平凡零点的实部都等于 $\frac{1}{2}$**。计算机验过十万亿个零点也没碰见反例，但验再多正例也不能代替对无穷多个点的一般性论证，所以 167 年来一直只能叫猜想。

……

转折发生在 **2026 年 11 月 20 日**：数论学者、Anthropic 研究员**莱文特·阿尔普格（Levent Alpöge）**宣布与 **Claude** 合作完成了黎曼猜想（连同广义黎曼猜想）的 **Lean 4 形式化证明**（初版约 1,700 万行代码，11 月 25 日精简至约 7.6 万行紧凑版与 30 万行可读版）。次日，**Lean FRO** 与 **Mathlib Initiative** 联合声明，确认经 MIT 安德鲁·萨瑟兰等多方独立编译与第三方验证器核验通过。中文网上由此传开了半调侃、半致敬的绰号——**“莱文特-克劳德-黎曼定理”**。

不过有三道界线得划清：
- **机器逻辑核验已过关**：从标准公理出发严密推导出黎曼猜想，已通过多方独立验证。
- **人类消化才刚开始**：程序确认了每步不犯规，数论学家仍在拆解其中的核心思想。
- **官方尚未结案，也未正式更名**：英文学界更常称“Alpöge–Claude proof”；克雷数学研究所（CMI）在 2026 年 12 月肯定其历史意义，但截至 2026 年底该题在官方榜单仍标为 **Active**。

顺手留一个小问题自测：既然非平凡零点关于 $\frac{1}{2}$ 竖线左右对称，假如有人声称自己在横坐标 $0.1$ 处找到了一个非平凡零点，这会让素数分布的误差变得更小，还是大得多？

</details>

<br />

> 查看完整原文与更多跨领域实测（Transformer 两轮公式追问、热传导方程、临床辛普森悖论、贝叶斯硬停机陪练、进化论证据评估、英文经济学）：**[全部 8 组完整案例 →](examples/README.md)**（含 [黎曼猜想全文](examples/riemann.md)）

<br />

---

<br />

<a id="how-it-works"></a>

## 方法来源与理论参考 [How It Works]

《我是笨蛋》不是靠一句“请通俗易懂地解释”碰运气，而是把五组教学设计与清晰写作领域的经典工作拆成了模型可直接执行的规则：

| 来源与代表著作 | 落到回答里的具体约束 |
| :--- | :--- |
| **Siegfried Engelmann & Douglas Carnine**<br>[*Theory of Instruction: Principles and Applications*](https://nifdi.org/resources/store/product/theory-of-instruction-principles-and-applications-detail) | **差异原则 / 相同原则 + 错误规则审计**：用只改一个条件的最小差异对区分易混概念；写完先自检一遍——读者要是照这段话总结出一条错误规则，能不能蒙对？能蒙对就当场补反例。 |
| **Kalid Azad**<br>[ADEPT 方法（BetterExplained）](https://betterexplained.com/articles/adept-method/) | **先直觉后定义**：先用具体实例或简表把意思立住，再接上正式术语、符号和公式，扭转维基百科式倒序。 |
| **Steven Pinker & Joseph Williams**<br>[*The Sense of Style*](https://stevenpinker.com/publications/sense-style-thinking-persons-guide-writing-21st-century) · [*Style: Lessons in Clarity and Grace*](https://en.wikipedia.org/wiki/Style:_Lessons_in_Clarity_and_Grace) | **对抗知识的诅咒**：让具体行动者做主语、具体变化做动词，少写“进行处理 / 产生作用”这类空话；句与句之间保持已知在前、新知在后，并补上内行习惯跳过的跨领域前提。 |
| **Andy Matuschak & Michael Nielsen**<br>[*Why Books Don’t Work*](https://andymatuschak.org/books/) · [*How Can We Develop Transformative Tools for Thought?*](https://numinous.productions/ttft/) | **渐进放开简化 + 主动提取**：多轮追问沿用同一个例子逐层提高精度，在容易“看顺就以为懂了”的地方留一句轻量微预测，需要自测时交出主导权让用户自己推。 |
| **Julia Evans**<br>[*Patterns in Confusing Explanations*](https://jvns.ca/blog/confusing-explanations/) | **问题先于方案 + 交代边界**：先说清旧办法卡在哪、或者现象反常在哪；明说当前结论依赖哪些隐藏前提，也交代清楚每个类比到哪一步就不再适用。 |

<br />

实现上，v2.1.0 把占 85% 以上的日常讲解（概念、机制、辨析、公式与代码推导）都放进了单个主文件 [`SKILL.md`](skills/woshi-bendan/SKILL.md)，常规提问不用额外读文件；只把低频、但需要改变对话节奏的**[主动陪练](skills/woshi-bendan/references/drill.md)**和**[证据辨析](skills/woshi-bendan/references/evidence.md)**拆成两份按需读取的参考文件。完整说明见 [教学理论与架构设计](docs/teaching.md)。

<br />

---

<br />

<a id="quick-start"></a>
<a name="install"></a>

## 快速开始 [Quick Start]

### Codex / Claude Code

安装 Node.js 后，在终端运行（可单装中文版 `woshi-bendan`、英文孪生版 `ask-dumb`，或不带 `--skill` 一次装全）：

```bash
npx skills add NEMO-Bio/woshi-bendan --skill woshi-bendan -g
```

也可以手动 [下载中文版 ZIP](https://github.com/NEMO-Bio/woshi-bendan/releases/latest/download/woshi-bendan.zip)（或 [英文版 AskDumb ZIP](https://github.com/NEMO-Bio/woshi-bendan/releases/latest/download/ask-dumb.zip)），解压后放进 [Codex](https://learn.chatgpt.com/docs/build-skills) 的 `~/.agents/skills/` 或 [Claude Code](https://code.claude.com/docs/en/skills) 的 `~/.claude/skills/` 目录。

打开新对话直接显式调用：

```text
# Codex
$woshi-bendan 什么是热传导方程？

# Claude Code
/woshi-bendan 黎曼猜想是什么？
```

<br />

### DeepSeek Harness

在 macOS 或 Linux 终端运行一行命令安装 v2.1.0（需要英文版 `/ask-dumb` 可在末尾加 `-s -- --en`）：

```bash
curl -fsSL https://raw.githubusercontent.com/NEMO-Bio/woshi-bendan/v2.1.0/scripts/install-dsh.sh | bash
```

打开新对话调用：

```text
/woshi-bendan 什么是热传导方程？
```

环境配置和手动安装方式见 [DeepSeek Harness 说明](docs/deepseek.md)。

<br />

### 默认不自动触发

v2.1.0 默认开启显式调用开关（`disable-model-invocation: true`）：平时写代码、问普通问题**不会自动触发**，也不占上下文。如果已经在当前对话里启用了本 Skill、想切回常规回答，直接说退出教学模式，或者另开一个新对话就行。

<br />

---

<br />

<a id="scope"></a>

## 适用边界 [Scope]

- **适合**
  - 跨学科弄懂陌生概念和背后的运转原理（数学、物理、生物、计算机、经济学等）
  - 读论文或教材卡在“显然可得”的跳步推导，或者需要把公式、符号和代码对应起来
  - 分辨易混概念，拆解统计表与实验里的反直觉结论
  - 评估科学证据和论证强弱，弄清现有材料到底能说到哪一步
  - 拿变体小例子考自己，测一测是真懂了还是蒙对的
- **不适合**
  - 当前代码仓库排障、修 Bug 与写业务代码
  - API 参数、命令行语法与配置速查
  - 生活情感问题或日常琐事
  - 直接代写作业、论文或报告

<br />

---

<p align="center">
  <a href="skills/woshi-bendan/SKILL.md">中文 Skill (woshi-bendan)</a> ·
  <a href="skills/ask-dumb/SKILL.md">English Skill (ask-dumb)</a> ·
  <a href="docs/teaching.md">教学理论</a> ·
  <a href="examples/README.md">全部实测案例</a> ·
  <a href="LICENSE">MIT 协议</a> ·
  <a href="https://github.com/NEMO-Bio/woshi-bendan/issues/new">反馈问题</a>
</p>
