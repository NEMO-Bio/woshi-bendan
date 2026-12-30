[← 项目首页](../README.md)

# v2.1.0 跨领域知识实测示例

这里收录了 **8 组**由 `woshi-bendan` v2.1.0 全新实测生成的跨领域知识问答，覆盖计算机科学、数论、数学与物理、免疫学、医学统计、英文经济学、主动陪练与科学证据评估。

## 实测说明

- **真实原样保留**：以下全部 v2.1.0 回答均由独立新对话严格加载 [`skills/woshi-bendan/SKILL.md`](../skills/woshi-bendan/SKILL.md)（及按需触发的冷路径 [`references/drill.md`](../skills/woshi-bendan/references/drill.md) / [`references/evidence.md`](../skills/woshi-bendan/references/evidence.md)）后一次性生成，原文照录，未对论证逻辑、数字算例或表述做挑选式改写。
- **对照组运行方式**：对照组（Baseline）在不加载任何 Skill 的独立新对话中以完全相同的提问直接生成。[Transformer 自注意力](attention.md)一例完整收录了首轮 Baseline 原文，方便直接对比开篇顺序、术语负荷与多轮递进；其余各例完整呈现 v2.1.0 实测原文，并仅以事实性摘要交代同题常规 AI 的典型特征，绝不虚构对照引文。

## 示例索引

| 领域 / 场景 | 问题（点击查看实测全文） | 演示的 v2.1.0 核心机制 |
| --- | --- | --- |
| 计算机科学（两轮深挖） | [Transformer 里的自注意力机制怎么工作？公式里的字母与 $\sqrt{d_k}$ 从哪来？](attention.md) | 常规 AI 原文对照、反维基倒序、多轮沿用同一具象锚点、明示松开的简化 |
| 数论与前沿核验 | [黎曼猜想是什么？为什么网上都在叫“莱文特-克劳德-黎曼定理”？](riemann.md) | 从素数误差直觉切入 $\zeta$ 函数非平凡零点、区分机器形式化核验与学界正式结案 |
| 数学与物理 | [热传导方程 $\frac{\partial T}{\partial t} = \alpha \frac{\partial^2 T}{\partial x^2}$ 在描述什么？为什么位置要二阶导？](heat.md) | 三行温度表直击二阶导本质、行动者与动作清晰化、显性交代成立条件 |
| 生物与免疫学 | [CAR-T 怎么认出癌细胞？为什么误伤正常细胞，对实体瘤效果又差很多？](car-t.md) | 反常事实起头、拒绝军事拟人黑话、单条因果链贯通靶点边界与微环境 |
| 医学统计（无术语困惑） | [小结石和大结石都是 A 疗法赢，合在一起却是 B 更高，表算错了吗？](simpson.md) | 从零术语临床困惑提炼辛普森悖论、错误规则审计（打破“永远信分表”误区） |
| 经济学（English） | [Comparative Advantage vs. Absolute Advantage: Why import what you make faster?](english.md) | 自动跟随提问语言、最小差异对（只改 1 个数字让比较优势瞬间消失） |
| 主动陪练（两轮） | [别重讲定义，出医学筛查假阳性题考我——贝叶斯更新陪练](bayesian-drill.md) | 冷路径 `references/drill.md` 硬停机防泄题、保留答对部分、定位分母分叉 |
| 科学证据评估 | [没人见过几千万年前物种演变，科学上凭什么说物种有共同祖先？](evolution.md) | 冷路径 `references/evidence.md` 竞争解释、预测与观察分离、独立证据汇合、反伪中立 |

---

延伸阅读：[教学理论与架构设计](../docs/teaching.md) · [完整主核指令（SKILL.md）](../skills/woshi-bendan/SKILL.md)
