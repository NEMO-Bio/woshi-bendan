![我是笨蛋](assets/cover.jpg)

<p align="center">
  <a href="#install">快速开始</a> ·
  <a href="https://github.com/NEMO-Bio/woshi-bendan/releases/latest/download/woshi-bendan.zip">下载 Skill</a> ·
  <a href="docs/deepseek.md">DeepSeek Harness</a> ·
  <a href="examples/README.md">问答对比</a>
</p>

## 这是什么

**《我是笨蛋》是一个用于跨领域学习新知识的 Skill。** 中文问，中文答。[英文问，英文答。](examples/english.md)

我跟 AI 说「讲简单点」，它经常把答案写得更短。可我没听懂的，恰好是它省掉的那几步。

比如，一个没学过微积分的人想看懂热传导方程。能不能从一根铁棒怎么传热讲起，最后把公式也讲明白？

这就是我做《我是笨蛋》的原因。**台阶要矮，楼层不能少。**

## 一段困惑，也可以直接问

> 我们书店的侦探小说和科幻小说今年平均每本都降价了，老板说两类加起来，卖出去的书平均每本反而更贵了。这怎么算出来的？

你可以把问题原样交给它。2.0 的一次 Codex 试讲用了两年的销量说明，贵的书卖得更多时，全店均价仍然可能上涨。算清这一笔账，就能理解**加权平均**，也能认出**辛普森悖论**。 [看完整试讲](examples/bookstore.md)

故事里的细节有取舍。问沉没成本时，「我拖了半年」通常可以略过，「现在退还能拿回 400 元」会改变判断，必须留着。问到某一行公式为什么成立，就从那行公式接着讲。

2.0 会按你卡住的地方选讲法。第一次听说一个词，直接讲清它是什么意思。不懂机制就跟着一个对象看它怎么变。混淆两个概念就放在一起比较。卡在公式就补那一步，质疑结论就看证据，想自己做就停下来等你试。普通问题只需读取主文件，遇到具体难点再读相应的教法。讲解以这次提问和试答为准，默认从所学领域取例。

## 纯文本 AI 教学的三大天敌

### 1. 一次性信息倾倒（Information Dump）

你随口问了一句「Transformer 是什么？」AI 从诞生背景一路写到优缺点和应用场景，洋洋洒洒一两千字。

> 词嵌入 → 位置编码 → Q、K、V → 多头自注意力 → 残差连接 → 层归一化 → 前馈网络……

读到第三段，你已经得往回翻两次，找刚才那个 Q 是什么意思。

老师写板书会停笔，看到学生皱眉还会回头补一句。聊天窗口里，AI 一口气就能讲完整节课。可我们的[工作记忆（Working Memory）](docs/teaching.md#设计参考)一次只能处理少量陌生信息。光是记住这些新词就够费劲了，哪还有精力想清它们之间的关系？

**《我是笨蛋》先讲一件事。** 模型读到「卡」这个字时，怎么用上前面「银行」这两个字？第一轮通常用一屏讲清楚。想看公式时，再沿着这句话讲 Q、K、V 各自做了什么。

### 2. 维基百科式倒序（Encyclopedic Inversion）

> 偏微分方程是含有未知多元函数的偏导数的方程。

定义是对的。往下看，第一节讲分类，第二节列性质，好不容易翻到例子，你还在查第一句里的「多元函数」和「偏导数」。

这种顺序很适合查词典。学过的人看到定义，马上能想起几个例子。初学者连一个例子都没见过，往往只能先背下来。**一本书读完才看得懂的那句话，偏偏被放在了第一行。**

**《我是笨蛋》把顺序倒过来。** 先在铁棒上放一排温度计。盯住一支，每秒读一次，看的是同一处的温度随时间怎么变。拍张照，同时读出整排数字，看的是同一时刻的温度沿铁棒怎么变。

一次固定位置，一次固定时间。把其中一个变量固定住，温度随另一个变量在某一点的变化率，就是温度对那个变量的**偏导数**。

### 3. 流畅度幻觉（Illusion of Fluency）

有时候，AI 讲得特别好。你一路读下来，觉得全懂了。朋友问你「那你给我讲讲？」你又把聊天记录翻了出来。

答案摊在眼前时，下一步该看哪里、用什么条件、怎么得出结论，AI 都替你选好了。**你能跟上它的推理，很容易就以为自己也能从头推一遍。** 等到换一道题，连第一步该用哪个条件都拿不准。

**需要检验理解时，《我是笨蛋》会改一个条件。** 比如你花 50 元买了张不能退的电影票。电影很烂。刚学完「沉没成本」，你知道没必要为了票钱硬撑到散场。

现在影院说，提前走能退 30 元。

**现在决定走不走，50 元里有多少钱还得算进去？**

<a name="lessons"></a>

## 效果对比

以下是早期版本的 Codex 同题对照。每题在两个独立对话里各问一次。第一题看两种回答怎么开头，第二题看它们怎么追问。点击题目可读全文。

<table>
  <thead>
    <tr><th width="50%">直接问</th><th width="50%">用《我是笨蛋》问</th></tr>
  </thead>
  <tbody>
    <tr><td colspan="2" align="center"><a href="examples/attention.md"><strong>什么是注意力机制？Transformer 是什么？</strong></a></td></tr>
    <tr>
      <td valign="top">注意力机制是一种按相关程度汇总信息的方法。Transformer 是一种以注意力机制为核心的神经网络架构。两者是零件和整机的关系。</td>
      <td valign="top">小林去银行办了张<strong>卡</strong>。光看“办了张”，你猜不出是哪种卡。往前看几个字，“银行”就给了你线索。<br><br>模型读到“卡”时，也可以给它能看到的每个词打分，把分数换成比例，再按这些比例把各个词传来的信息加起来。</td>
    </tr>
    <tr><td colspan="2" align="center"><a href="examples/economics.md"><strong>什么是沉没成本？电影票都买了，电影很烂，到底该不该看完？</strong></a></td></tr>
    <tr>
      <td valign="top">假设电影还剩一小时，你可以问自己，“就算这张票是别人送的，我还愿意再看一小时吗？”</td>
      <td valign="top">假设电影票花了 50 元，不能退，电影还剩一小时。……要是影院说现在走能退 30 元，情况就变了。<strong>只有那退不了的 20 元是沉没成本。</strong>你还愿意花一小时，再放弃 30 元退款，就为了看个结局吗？</td>
    </tr>
  </tbody>
</table>

[数学](examples/heat.md) · [生物](examples/tumor.md) · [文学](examples/literature.md) · [全部 7 组问答](examples/README.md)

<a name="install"></a>

## 快速开始

### Codex 或 Claude Code

装好 Node.js 后，在终端运行以下命令。

```bash
npx skills add NEMO-Bio/woshi-bendan -g
```

也可以[下载 ZIP](https://github.com/NEMO-Bio/woshi-bendan/releases/latest/download/woshi-bendan.zip)，解压后把整个 `woshi-bendan` 文件夹放到 [Codex](https://learn.chatgpt.com/docs/build-skills) 的 `~/.agents/skills/` 或 [Claude Code](https://code.claude.com/docs/en/skills) 的 `~/.claude/skills/` 目录。

开一个新对话，试着问一句。

- **Codex**　`$woshi-bendan 什么是切分音？`
- **Claude Code**　`/woshi-bendan What is syncopation?`

### DeepSeek Harness

在 macOS 或 Linux 终端运行一行，安装到 Harness 用户技能目录。

```bash
curl -fsSL https://raw.githubusercontent.com/NEMO-Bio/woshi-bendan/v2.0.1/scripts/install-dsh.sh | bash
```

打开新对话，输入 `/woshi-bendan 什么是博弈论？`。从 v2.0.1 起由你主动调用，平时直接提问即可。 [安装与旧版排查](docs/deepseek.md)

## 适用场景

- **跨领域入门**　「我没有物理基础，拓扑绝缘体是什么？」
- **补上推导过程**　「前两行我都看懂了，第三行的『显然』是怎么算出来的？」
- **检验理解**　「出道题让我试试。等我说完理由再告诉我对不对。」

[完整 Skill](skills/woshi-bendan/SKILL.md) · [教学思路与参考资料](docs/teaching.md) · [反馈问题](https://github.com/NEMO-Bio/woshi-bendan/issues/new)
