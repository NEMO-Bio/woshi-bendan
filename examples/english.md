[← 全部示例](README.md) · [项目首页](../README.md)

# Comparative Advantage vs. Absolute Advantage (English)

- **Prompt**: I have no economics background. What is the difference between comparative advantage and absolute advantage, and why would a country import something it can produce more efficiently itself?

> **本例看点**：演示《我是笨蛋》v2.1.0 自动跟随提问语言（纯英文作答），并通过“只改表里的 1 个数字（把 Country B 造 1 台笔记本的时间从 10 小时改成 4 小时）”构造最小差异对，让读者亲眼看见：绝对优势纹丝不动，比较优势一消失，双方立刻不再存在互利贸易空间。

<details open>
<summary><strong>Response with woshi-bendan v2.1.0</strong></summary>

Imagine two countries, **Country A** and **Country B**, that both make laptops and shirts. Here is a **hypothetical** table showing how many hours of work each country needs to produce 1 unit:

| Product | Country A | Country B |
| :--- | :--- | :--- |
| 1 laptop | **2 hours** | 10 hours |
| 1 shirt | **1 hour** | 2 hours |

Country A is faster at making **both** goods—5 times faster at laptops and twice as fast at shirts. At first glance, buying shirts from Country B looks pointless: why pay someone who takes 2 hours to sew a shirt when you can sew one in 1 hour yourself?

Follow **2 hours** of Country A's work and watch what happens:
- **Go it alone:** Country A spends those 2 hours sewing shirts and ends up with **2 shirts**.
- **Specialize and trade:** Country A spends those same 2 hours building **1 laptop**, then trades that laptop to Country B for **3 shirts**. Country A now holds **3 shirts** instead of 2—1 extra shirt from the exact same 2 hours of labor.

Why would Country B agree to hand over 3 shirts for 1 laptop? Sewing 3 shirts takes Country B **6 hours** (`3 × 2 hours`), whereas building 1 laptop on its own would have taken **10 hours**. By trading, Country B gets a laptop while saving **4 hours** of work. Both countries come out ahead, even though Country A beats Country B at every task.

The hidden catch is that **every hour Country A spends sewing shirts is an hour it is not building laptops**. To sew 1 shirt (1 hour), Country A gives up half a laptop (`1 ÷ 2 = 0.5 laptops`). To sew 1 shirt (2 hours), Country B gives up only a fifth of a laptop (`2 ÷ 10 = 0.2 laptops`). Economists call what you give up to produce one item its **opportunity cost**.

That pinpoints the exact difference between the two terms:
- **Absolute advantage** compares two countries directly on the **same product**: who uses fewer hours (or resources) to make it? Country A holds the absolute advantage in **both** laptops (2h vs. 10h) and shirts (1h vs. 2h).
- **Comparative advantage** compares each country's **internal trade-off**: who gives up *less of the other good* to make it? Country A holds the comparative advantage in laptops (1 laptop costs `2 ÷ 1 = 2 shirts` in A vs. `10 ÷ 2 = 5 shirts` in B), while Country B holds the comparative advantage in shirts (1 shirt costs `2 ÷ 10 = 0.2 laptops` in B vs. `1 ÷ 2 = 0.5 laptops` in A)—even though B is slower at sewing shirts.

Trade pays off because of **comparative** advantage, not **absolute** advantage. You can see that sharply by changing just **one number** in the table above: suppose Country B got better at laptops and needed **4 hours** per laptop instead of 10 (still 2 hours per shirt). Country A would *still* hold the absolute advantage in both goods (2h vs. 4h; 1h vs. 2h)—it is now exactly twice as fast at everything. Yet inside *both* countries, 1 laptop would now cost 2 shirts and 1 shirt would cost 0.5 laptops. Neither side has a lower opportunity cost in anything, comparative advantage vanishes, and no trade price can leave both countries better off.

**Two real-world boundaries to keep in mind:** First, the exchange price must sit strictly between the two countries' trade-offs (here, between 2 and 5 shirts per laptop); outside that band, one side is better off making everything itself. Second, this simplified model leaves out shipping costs and transition pain—transport fees can wipe out narrow gains, and while Country A as a whole gets more goods by importing shirts, its domestic shirtmakers still lose work unless they can move into other industries.

*A quick thought check:* Going back to the original table (where Country B takes 10 hours per laptop and 2 hours per shirt), if Country B offered only **1.5 shirts** for 1 laptop instead of 3, which country would walk away from the deal—and why?

</details>

---

[← 上一篇：临床结石统计表反超](simpson.md) · [全部示例](README.md) · [下一篇：贝叶斯筛查主动陪练 →](bayesian-drill.md)
