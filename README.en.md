<h1 align="center">AskDumb.skill [我是笨蛋]</h1>

<p align="center">
  <a href="README.md">简体中文 (我是笨蛋)</a> · <strong>English</strong>
</p>

---

<p align="center">
  <img src="assets/cover.jpg" alt="AskDumb / 我是笨蛋" width="880" />
</p>

<h3 align="center">Ask dumb. Think deep.</h3>

<p align="center">
  <em>Treat me like an outsider, not a five-year-old. — Dumb questions, real mechanisms.</em>
</p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-2ea44f?style=flat-square" alt="License: MIT" /></a>
  <a href="https://agentskills.io"><img src="https://img.shields.io/badge/Standard-Agent%20Skills-7c3aed?style=flat-square" alt="Agent Skills Standard" /></a>
  <a href="#quick-start"><img src="https://img.shields.io/badge/Runtime-Codex%20%7C%20Claude%20Code%20%7C%20DeepSeek%20Harness-0969da?style=flat-square" alt="Runtime" /></a>
  <a href="https://github.com/NEMO-Bio/woshi-bendan/releases/tag/v2.1.0"><img src="https://img.shields.io/badge/Release-v2.1.0-f59e0b?style=flat-square" alt="Release v2.1.0" /></a>
  <a href="README.md"><img src="https://img.shields.io/badge/%E4%B8%AD%E6%96%87%E7%89%88-%E6%88%91%E6%98%AF%E7%AC%A8%E8%9B%8B%20(%2Fwoshi--bendan)-e11d48?style=flat-square" alt="Chinese Version: woshi-bendan" /></a>
</p>

<p align="center">
  <strong>AskDumb</strong> (<code>ask-dumb</code>) is a cross-domain learning Skill built for adults.<br />
  We designed it to genuinely lower the entry barrier to unfamiliar knowledge without flattening its depth—<br />
  no dumbed-down fairy tales, and no wall-of-text encyclopedia definitions to memorize.
</p>

<br />

<p align="center">
  <a href="#fatal-flaws">3+1 Fatal Flaws</a> ·
  <a href="#examples">Examples</a> ·
  <a href="#quick-start">Quick Start</a> ·
  <a href="#how-it-works">How It Works</a> ·
  <a href="https://github.com/NEMO-Bio/woshi-bendan/releases/latest/download/ask-dumb.zip">Download Skill</a>
</p>

<br />

---

<br />

<a id="fatal-flaws"></a>

## 3+1 Fatal Flaws of Native LLM Teachers

### 1. One-Shot Information Dump

> **User >** I have no immunology background. How does CAR-T recognize cancer cells, and why does it struggle with solid tumors?
>
> **Default LLM:** <u>CAR-T cell therapy is one of the most revolutionary breakthroughs in modern oncology, delivering remarkable clinical remissions.</u> <strong>$\color{#cf222e}{\underline{\text{← Acceptance speech before answering}}}$</strong> Normal T cells rely on <u>**MHC**</u> presentation and <u>**TCR**</u> binding; infused CAR-T cells release <u>**perforin**</u> and <u>**granzymes**</u>, yet can trigger <u>**on-target, off-tumor toxicity**</u>, <u>**CRS**</u>, and <u>**ICANS**</u>. In solid tumors, <u>**antigen heterogeneity**</u>, poor <u>**chemokine**</u> trafficking, and an immunosuppressive <u>**TME**</u> rich in <u>**Tregs**</u>, <u>**MDSCs**</u>, <u>**PD-L1**</u>, and <u>**TGF-β**</u> drive rapid <u>**T-cell exhaustion**</u>... <strong>$\color{#cf222e}{\underline{\text{← 13 ungrounded terms in one breath}}}$</strong>

<br />

### 2. Encyclopedic Inversion

> **User >** I haven't studied PDEs. What is the heat equation $\frac{\partial T}{\partial t} = \alpha \frac{\partial^2 T}{\partial x^2}$ actually describing?
>
> **Default LLM:** <u>**A partial differential equation is an equation involving partial derivatives of an unknown multivariable function, classified into elliptic, parabolic, and hyperbolic types.**</u> <strong>$\color{#cf222e}{\underline{\text{← Line 1 requires finishing the book first}}}$</strong> The heat equation is a canonical parabolic PDE where <u>$T(x,t)$ denotes the temperature field, $\frac{\partial T}{\partial t}$ the first temporal partial derivative, $\alpha$ the thermal diffusivity, and $\frac{\partial^2 T}{\partial x^2}$ the second spatial derivative</u>... <strong>$\color{#cf222e}{\underline{\text{← Symbol roll-call before a single concrete instance}}}$</strong>

<br />

### 3. Illusion of Fluency

> **User >** How does self-attention work in a Transformer?
>
> **Default LLM:** ...it computes <u>**Query–Key dot products**</u>, applies <u>**Softmax normalization**</u>, and computes a <u>**weighted Value sum**</u> across multiple heads to capture syntactic and semantic dependencies. <u>**This eliminates sequential bottlenecks and powers modern LLMs.**</u> <strong>$\color{#cf222e}{\underline{\text{← Reads so smoothly you mistake following for mastery}}}$</strong>
>
> *Close the tab. A friend asks: "If you scramble the word order, does pure self-attention notice?"* <strong>$\color{#cf222e}{\underline{\text{← Flip one condition and you reach back for the chat log}}}$</strong>

<br />

### +1. Infantilization & Memory Hijacking

> **User >** That was too dense—make it simpler.
>
> **Default LLM:** <u>**Think of CAR-T cells as GPS-guided immune police hunting down bad-guy cancer cells!**</u> <strong>$\color{#cf222e}{\underline{\text{← Lowered the step by demolishing the building}}}$</strong> Also, since I see you write Python, <u>**you can think of immune recognition as JWT auth in microservices and evolution as Git branch merges**</u>... <strong>$\color{#cf222e}{\underline{\text{← Traps your curiosity inside your job title}}}$</strong>

<br />

---

<br />

<a id="examples"></a>

## Examples

Authentic live transcripts generated by `ask-dumb` v2.1.0, lightly trimmed in the middle (`...`) for readability.

### Example 1: What is self-attention in a Transformer?

```text
User > What is self-attention in a Transformer?
```

<details open>
<summary><strong>LLM Teacher:</strong></summary>

Compare the word **"bark"** in two sentences:

- *"The **bark** on the old oak peeled."*
- *"The stray dog stopped and let out a **bark**."*

When a Transformer first reads a sentence, it looks up a fixed starting vector (a list of numbers) for each word. At that point, "bark" receives the exact same numbers in both sentences—nothing in that vector yet distinguishes tree wood from a dog's sound. Passing a running summary strictly one word at a time forces distant clues through a chain of intermediate updates where earlier details easily fade. **Self-attention** bypasses that chain by letting every word look directly across the entire sentence in one jump and rebuild its own vector as a custom-weighted blend of the words that matter most to it.

...

Before comparing anything, the Transformer multiplies each word's starting vector by three learned weight matrices, splitting every word into **Query ($q$)**, **Key ($k$)**, and **Value ($v$)**. To update "bark" in *"The bark on the old oak peeled."*, it scores every word against "bark", turns scores into weights summing to $1$, and blends the Values:

$$
s_j = \frac{q_{\text{bark}} \cdot k_j}{\sqrt{d}}, \qquad w_j = \frac{e^{s_j}}{\sum_m e^{s_m}}, \qquad v_{\text{bark}}^{\text{new}} = \sum_j w_j \, v_j
$$

| Word $j$ | Scaled score $s_j$ *(hypothetical)* | Weight $w_j$ | What "bark" pulls from $v_j$ |
| :--- | :---: | :---: | :--- |
| "oak" | $3.5$ | $0.50$ | tree / wood context |
| "peeled" | $3.0$ | $0.30$ | physical outer layer |
| "bark" | $2.2$ | $0.14$ | keeps its own base meaning |
| "The", "on", "the", "old" *(4 words)* | $0.0$ each | $0.06$ total ($0.015$ each) | negligible filler |

Unlike a database lookup that matches one exact key and returns one entry, self-attention scores *every* key and blends *all* values together—including the Value of "bark" itself...

...

Look back at the three equations: $q_{\text{bark}} \cdot k_j$ compares pairs of words and $\sum_j w_j v_j$ adds weighted vectors, and neither operation ever checks where a word sits in the sentence. Swap "dog" and "cat" between *"The dog chased the cat"* and *"The cat chased the dog"*, and pure self-attention computes the **exact same** weights and updated vectors for every word. That is why a Transformer must inject position information alongside self-attention.

**Quick check (optional):** Models that generate text left-to-right (like ChatGPT) block every word from looking *ahead* at future words. In *"The bark on the old oak peeled,"* if "bark" can only read earlier words, can self-attention tell that "bark" means tree wood when updating "bark"—and which later word *can* still read "bark" and combine the two meanings into its own vector?

</details>

<br />

### Example 2: What is CAR-T cell therapy, and what is it used for?

```text
User > What is CAR-T cell therapy, and what is it used for?
```

<details open>
<summary><strong>LLM Teacher:</strong></summary>

Your immune system already has killer white blood cells—**T cells**—that patrol your bloodstream and destroy abnormal cells. So why do many cancers grow right past them? A normal T cell cannot identify a suspicious cell just by touching its outside; it inspects chopped-up internal fragments displayed on surface holders (**MHC** molecules). Many cancer cells lose those holders, so passing T cells move right on.

To get around that blind spot, doctors draw a patient's T cells and insert a gene that builds a two-part synthetic membrane protein—a **chimeric antigen receptor (CAR)**: its outer antibody tip grabs an intact surface protein (**antigen**) directly, while its inner tail fires the attack-and-divide signal.

| Immune cell | What it reads on a target cell | If a cancer cell loses its MHC display holders |
| :--- | :--- | :--- |
| **Normal T cell** | A chopped-up internal fragment held in an MHC molecule | The cancer cell becomes invisible; the T cell moves on |
| **CAR-T cell** | An intact surface antigen directly | The CAR still binds, kills the target, and prompts the CAR-T cell to divide |

Notice what a CAR-T cell does **not** check: it never tests whether a cell is actually cancerous. It only checks whether its target surface protein is present. If a healthy cell carries that same protein, the CAR-T cell destroys it too.

...

- **Approved uses today (specific blood cancers):** Certain B-cell leukemias/lymphomas (targeting **CD19**, where clearing healthy B cells is survivable with antibody replacement infusions) and multiple myeloma (targeting **BCMA**).
- **Still experimental:** **Solid tumors** (few safe surface targets absent on vital organs, plus dense immunosuppressive masses) and **severe autoimmune diseases** like treatment-resistant lupus (where wiping out misguided B cells may reset the immune system in early clinical trials).

*Quick check (optional):* Suppose a mutation driving a lung cancer alters a protein that stays entirely **inside** the cancer cell and never appears on its outer surface. Would a standard CAR-T cell be able to spot it—and why?

</details>

<br />

### Example 3: What is the Riemann Hypothesis, and why is everyone online calling it the Levent–Claude–Riemann Theorem now?

```text
User > What is the Riemann Hypothesis, and why is everyone online calling it the Levent–Claude–Riemann Theorem now?
```

<details open>
<summary><strong>LLM Teacher:</strong></summary>

Look at the prime numbers: $2, 3, 5, 7, 11, 13, 17, 19, 23, \dots$ Up close, they jump erratically. Yet zoom out and count how many primes sit below 1,000,000: you get exactly 78,498, while a smooth curve predicts about 78,627—off by just 129, well under $\sqrt{1{,}000{,}000} = 1{,}000$. The deeper puzzle is **how far the true prime count can ever wander away from that curve** toward infinity.

In 1859, Bernhard Riemann extended an infinite sum over whole numbers—whose prime structure Leonhard Euler had already exposed—across the 2D complex plane $s = a + bi$, creating the **Riemann zeta function**, $\zeta(s)$:

$$
\zeta(s) = 1 + \frac{1}{2^s} + \frac{1}{3^s} + \frac{1}{4^s} + \cdots
$$

Every **nontrivial zero** (inside $0 < a < 1$ where $\zeta(s) = 0$) adds a wave-like ripple to the prime count, and its horizontal coordinate $a$ sets how tall that ripple grows:

| Where the zeros sit horizontally ($a$) | How tall their ripples grow up to $x$ | What the prime count does |
| :--- | :--- | :--- |
| All on the midline $a = \frac{1}{2}$ | Scales like $x^{1/2} = \sqrt{x}$ (times a mild $\ln x$ factor) | Stays tightly caged around the smooth curve |
| Even one zero further right, say $a = 0.8$ | Scales like $x^{0.8}$ | Swings in massive clumps and droughts that dwarf $\sqrt{x}$ |

The **Riemann Hypothesis** claims that **every nontrivial zero of $\zeta(s)$ lies on the single vertical line $a = \frac{1}{2}$**. Supercomputers checked trillions of zeros over 167 years, yet finite checks can never rule out an exception further out.

...

On **November 20, 2026**, number theorist **Levent Alpöge** (at Anthropic), working with Anthropic's **Claude**, released a complete proof of both the Riemann Hypothesis and the Generalized Riemann Hypothesis—not as a prose manuscript, but as ~17 million lines of **Lean 4** formal proof code (later streamlined on Nov 25 by Luke Sernau and colleagues to ~76,000 compact / ~300,000 documented lines). Because a proved Hypothesis becomes a Theorem, people online quickly coined the informal nickname **"Levent–Claude–Riemann Theorem."**

- **Machine verification confirmed (Nov 21–22, 2026):** MIT's Andrew Sutherland, alongside a joint statement from the **Lean FRO** and **Mathlib Initiative**, independently rebuilt the proof from scratch, confirming it uses only standard Lean axioms and matches Mathlib's definition of the Riemann Hypothesis.
- **Official status (Dec 2026):** The **Clay Mathematics Institute** called it *"a moment of enormous historic significance,"* yet still lists the Millennium Problem as **"Active"** while human mathematicians work to digest the argument end-to-end and complete formal community review.

*Optional intuition check:* Suppose someone discovered a single nontrivial zero way out at $s = 0.6 + 10^{50}i$—astronomically high up the vertical axis, just $0.1$ to the right of the midline. Would that tiny horizontal nudge merely add a negligible blip, or would it eventually break the $\sqrt{x}$ error ceiling on primes?

</details>

<br />

> More live transcripts (including English comparative advantage & 8 Chinese cross-disciplinary deep dives): **[English Economics Sample](examples/english.md)** · **[Full Examples Index](examples/README.md)**

<br />

---

<br />

<a id="how-it-works"></a>

## How It Works [Sources & Theoretical Foundations]

`ask-dumb` does not rely on vague prompts like "explain simply." It compiles five bodies of research in instructional design, cognitive science, and clear prose into explicit rules:

| Foundations & Key Works | Concrete Constraints Inside the Skill |
| :--- | :--- |
| **Siegfried Engelmann & Douglas Carnine**<br>[*Theory of Instruction: Principles and Applications*](https://nifdi.org/resources/store/product/theory-of-instruction-principles-and-applications-detail) | **Difference / Sameness Principles + Misrule Audit**: Separate confusing concepts by flipping a single decisive condition; before outputting, silently test whether a learner using a faulty rule could still answer right—and plug any loophole on the spot. |
| **Kalid Azad**<br>[The ADEPT Method (BetterExplained)](https://betterexplained.com/articles/adept-method/) | **Intuition Before Formalism**: Ground an idea in a concrete instance, table, or plain-English model before naming formal terms and equations—reversing encyclopedic inversion. |
| **Steven Pinker & Joseph Williams**<br>[*The Sense of Style*](https://stevenpinker.com/publications/sense-style-thinking-persons-guide-writing-21st-century) · [*Style: Lessons in Clarity and Grace*](https://en.wikipedia.org/wiki/Style:_Lessons_in_Clarity_and_Grace) | **Anti-Curse of Knowledge**: Put concrete actors in subject positions and real state changes in verbs (banning hollow phrases like "performs contextual processing"); keep Given Before New across sentences and restore skipped cross-domain premises. |
| **Andy Matuschak & Michael Nielsen**<br>[*Why Books Don’t Work*](https://andymatuschak.org/books/) · [*How Can We Develop Transformative Tools for Thought?*](https://numinous.productions/ttft/) | **Progressive Precision + Active Retrieval**: Reuse the same concrete anchor across follow-ups while naming each relaxed simplification; add lightweight micro-predictions where fluency fools readers, and hand over control in drill mode. |
| **Julia Evans**<br>[*Patterns in Confusing Explanations*](https://jvns.ca/blog/confusing-explanations/) | **Problem Before Solution + Honest Boundaries**: Show what the old method fails at before introducing the mechanism; expose hidden assumptions and always state where an analogy stops holding. |

<br />

Architecturally, v2.1.0 packs the ~85% hot path (concepts, mechanisms, distinctions, and formula/code bridging) into a single zero-overhead core ([`skills/ask-dumb/SKILL.md`](skills/ask-dumb/SKILL.md)) so all five foundations work together without extra tool calls. Only two lower-frequency modes that change conversational control—**[Active Drill](skills/ask-dumb/references/drill.md)** and **[Evidence & Argument](skills/ask-dumb/references/evidence.md)**—load on demand.

<br />

---

<br />

<a id="quick-start"></a>

## Quick Start

### Codex / Claude Code

With Node.js installed, install the English `ask-dumb` Skill globally (or omit `--skill` to install both `ask-dumb` and `woshi-bendan`):

```bash
npx skills add NEMO-Bio/woshi-bendan --skill ask-dumb -g
```

Or [download `ask-dumb.zip`](https://github.com/NEMO-Bio/woshi-bendan/releases/latest/download/ask-dumb.zip) manually and extract the `ask-dumb/` folder into [Codex](https://learn.chatgpt.com/docs/build-skills) (`~/.agents/skills/`) or [Claude Code](https://code.claude.com/docs/en/skills) (`~/.claude/skills/`).

Open a new chat and invoke explicitly:

```text
# Codex
$ask-dumb What is self-attention in a Transformer?

# Claude Code
/ask-dumb What is the Riemann Hypothesis?
```

<br />

### DeepSeek Harness

Run one command in macOS or Linux to install `ask-dumb` v2.1.0 into `~/.dsh/skills/ask-dumb/`:

```bash
curl -fsSL https://raw.githubusercontent.com/NEMO-Bio/woshi-bendan/v2.1.0/scripts/install-dsh.sh | bash -s -- --en
```

Open a new chat and run:

```text
/ask-dumb What is self-attention in a Transformer?
```

<br />

### Explicit Invocation Only

v2.1.0 sets `disable-model-invocation: true` (and `allow_implicit_invocation: false` for Codex) by default: your everyday coding and regular Q&A will **never** trigger it accidentally or waste context tokens. To exit teaching mode inside an active chat, simply ask to return to normal replies or open a new chat.

<br />

---

<br />

<a id="scope"></a>

## Scope

- **Best for**
  - Learning unfamiliar concepts and mechanisms across disciplines (math, physics, biology, CS, economics, etc.)
  - Unpacking skipped derivation steps ("it is obvious that...") and bridging equations, charts, or code to intuition
  - Untangling easily confused concepts and counterintuitive statistical or experimental tables
  - Evaluating scientific evidence, competing hypotheses, and argument validity
  - Testing real understanding with minimal condition-flipping drills
- **Not built for**
  - Debugging repositories, fixing bugs, or writing production code
  - Quick API, syntax, or CLI reference lookups
  - Everyday personal advice or casual chit-chat
  - Ghostwriting homework, papers, or reports

<br />

---

<p align="center">
  <a href="skills/ask-dumb/SKILL.md">English Skill (ask-dumb)</a> ·
  <a href="skills/woshi-bendan/SKILL.md">中文 Skill (woshi-bendan)</a> ·
  <a href="README.md">中文 README</a> ·
  <a href="examples/english.md">English Sample</a> ·
  <a href="LICENSE">MIT License</a> ·
  <a href="https://github.com/NEMO-Bio/woshi-bendan/issues/new">Issues</a>
</p>
