# Wolstenholme/Bernoulli 方向：$v_p\!\left(\binom{3p}{p}-3\right)$、$p^5/p^6$ 判别与素数幂分支

**任务来源**：`P_THEORY_BRIEF.md`（2027-01-01），子任务 `th-wolstenholme`。  
**日期**：2027-01-01。  
**范围**：只研究素数 $p$ 与素数幂 $n=p^a$ 的 $p$-进赋值；不改主报告、归档、仓库；未调用 ProofMesh API。

---

## 0. 结论速览（严格区分状态）

### 已严格证明（使用已发表引理；引理见 §2，证明见 §3）

设 $p\ge 5$ 为素数，$H_j=H_{p-1}^{(j)}=\sum_{k=1}^{p-1}k^{-j}$，$B_m$ 为 Bernoulli 数（$B_1=-1/2$）。

- **定理 A（$p^4$ 层 = $B_{p-3}$）**  
  1. 对一切素数 $p\ge 5$，
     $$\binom{3p}{p}-3\equiv -6p^3B_{p-3}\pmod{p^4}.$$
  2. 因此
     $$p^4\mid \binom{3p}{p}-3 \iff p\mid \operatorname{num}(B_{p-3}) \iff p\ \text{是 Wolstenholme 素数}.$$
  3. 对 $p\ge 7$，只要 $v_p(H_{p-1})\le 3$，就有精确公式
     $$v_p\!\left(\binom{3p}{p}-3\right)=v_p(H_{p-1})+1.$$
     由于 $v_p(H_{p-1})\ge2$ 恒成立：
     - $v_p(H_{p-1})=2$（即 $p$ 非 Wolstenholme 素数）$\Longrightarrow v_p\!\left(\binom{3p}{p}-3\right)=3$；
     - $v_p(H_{p-1})=3$（Wolstenholme 素数且 $p^4\nmid H_{p-1}$）$\Longrightarrow v_p\!\left(\binom{3p}{p}-3\right)=4$。

- **定理 B（$p^5$ 层：McIntosh 判据的等价形式）** 对素数 $p\ge 7$：
  $$\binom{3p}{p}-3\equiv 18pH_{p-1}+108p^5\frac{B_{p-5}}{p-5}\pmod{p^6},\tag{B1}$$
  $$\binom{2p-1}{p-1}-1\equiv 2pH_{p-1}+4p^5\frac{B_{p-5}}{p-5}\pmod{p^6}.\tag{B2}$$
  记
  $$\beta:=\frac{2B_{p-3}}{p-3}-\frac{B_{2p-4}}{2p-4}.$$
  则（模 $p^5$）
  $$\binom{3p}{p}-3\equiv 18p^3\beta,\qquad \binom{2p-1}{p-1}-1\equiv 2p^3\beta,\qquad \binom{3p}{p}-3\equiv 9\!\left(\binom{2p-1}{p-1}-1\right)\pmod{p^5},$$
  并且
  $$\boxed{\ p^5\mid\binom{3p}{p}-3
  \iff p^5\mid\binom{2p-1}{p-1}-1
  \iff p^4\mid H_{p-1}
  \iff p^2\mid\beta.\ }$$
  另外
  $$\binom{3p}{p}-3\equiv 9\!\left(\binom{2p-1}{p-1}-1\right)+72p^5\frac{B_{p-5}}{p-5}\pmod{p^6}.$$

- **定理 C（$p^6$ 层：充要条件与必要条件）** 对素数 $p\ge 7$，下列条件等价：
  $$\begin{aligned}
  &p^6\mid \binom{3p}{p}-3\\
  \iff\ & H_{p-1}\equiv -6p^4\frac{B_{p-5}}{p-5}\pmod{p^5}\\
  \iff\ & \alpha\equiv -7p^2\frac{B_{p-5}}{p-5}\pmod{p^3},\qquad
  \alpha:=\frac{B_{3p-5}}{3p-5}-\frac{3B_{2p-4}}{2p-4}+\frac{3B_{p-3}}{p-3}\\
  \iff\ & 6H_{p-1}-6pH_{p-1}^{(2)}+8p^2H_{p-1}^{(3)}-12p^3H_{p-1}^{(4)}\equiv0\pmod{p^5}.
  \end{aligned}$$
  特别地，$p^6\mid\binom{3p}{p}-3$ 的**必要条件**为：
  1. $p$ 是 Wolstenholme 素数（$p\mid B_{p-3}$）；
  2. $p^4\mid H_{p-1}$，等价地 $\binom{2p-1}{p-1}\equiv1\pmod{p^5}$，等价地 $p^2\mid\beta$；
  3. 若 $H_{p-1}=p^4h$，则 $h\equiv -6\dfrac{B_{p-5}}{p-5}\pmod p$；等价地，若 $\beta=p^2\beta_2,\ \alpha-\beta=p^2\gamma_2$，则
     $$\beta_2+\gamma_2+7\frac{B_{p-5}}{p-5}\equiv0\pmod p.$$
  另外，若同时有 $p^6\mid\binom{3p}{p}-3$ 与 $p^6\mid\binom{2p-1}{p-1}-1$，则必有 $p\mid B_{p-5}$。

- **定理 D（素数幂 $n=p^a$ 的精确归约）** 对素数 $p\ge 5$、整数 $a\ge2$，
  $$\binom{3p^a}{p^a}\equiv\binom{3p}{p}\pmod{p^6}.\tag{D1}$$
  因此：
  1. 存在素数幂反例 $n=p^a$（$a\ge2$，即 $p^{3a}\mid\binom{3p^a}{p^a}-3$）
     $$\iff\quad \exists\,p:\ p^6\mid\binom{3p}{p}-3.$$
     而且一旦 $p^6\mid\binom{3p}{p}-3$，$n=p^2$ 就是一个反例（$p^6\mid\binom{3p^2}{p^2}-3$）。
  2. 若 $v_p\!\left(\binom{3p}{p}-3\right)\le5$，则对一切 $a\ge2$，
     $$v_p\!\left(\binom{3p^a}{p^a}-3\right)=v_p\!\left(\binom{3p}{p}-3\right)\le5<6\le3a,$$
     故 $n=p^a$ 都不是反例。
  3. $p=2$：$v_2\!\left(\binom{3\cdot 2^a}{2^a}-3\right)=2$（$a\ge1$，见简报/Lean；本报告数值核验 $a\le5$）。  
     $p=3$：$v_3\!\left(\binom{3^{a+1}}{3^a}-3\right)=4$（$a\ge1$；$a\ge2$ 时 $4<6\le3a$，故 $n=3^a,\ a\ge2$ 均失败；$n=3$ 是素数，$4\ge3$ 成立）。这一条由 Müller 的 $p=3$ Jacobsthal–Kazandzidis 同余得到（见 §3.5）。
  4. **无条件数值结论**：已知 $10^{11}$ 以下仅有 $p=16843,\,2124679$ 两个 Wolstenholme 素数（Booker–Hathi–Mossinghoff–Trudgian，arXiv:2101.11157）；加上本报告对这两个素数的精确计算（定理 E），对一切素数 $5\le p<10^{11}$ 有
     $$v_p\!\left(\binom{3p}{p}-3\right)\in\{3,4\}$$
     （除 $16843,2124679$ 取 $4$ 外均取 $3$；另有 $v_2=2,\ v_3=4$）。于是对一切素数幂 $n=p^a$（$a\ge2$，$p<10^{11}$；包括 $p=2,3$），$n$ 都不是主猜想的反例。

- **定理 E（Wolstenholme 素数 $16843$、$2124679$ 的精确计算）**  
  对 $p=16843$ 与 $p=2124679$ 均有
  $$\boxed{\ v_p\!\left(\binom{3p}{p}-3\right)=4,\qquad v_p\!\left(\binom{2p-1}{p-1}-1\right)=4.\ }$$
  即 $p^4$ 恰好整除、$p^5$ 与 $p^6$ 均不整除 $\binom{3p}{p}-3$。具体残数、单位、Bernoulli 残数见 §3.6 与 §4 表 2。

### 条件性结论

- **McIntosh 猜想**：不存在素数 $p$ 使 $\binom{2p-1}{p-1}\equiv1\pmod{p^5}$（McIntosh 1995；已对 $p<10^{11}$ 验证，见 Kumar arXiv:2610.25248 与定理 E）。  
  由定理 B：McIntosh 猜想 $\iff$ 不存在素数 $p\ge7$ 使 $p^5\mid\binom{3p}{p}-3$ $\iff$ 对一切素数 $p\ge5$，$v_p\!\left(\binom{3p}{p}-3\right)\in\{3,4\}$（Wolstenholme 素数取 $4$，其余取 $3$）。  
  因此 **在 McIntosh 猜想下**：
  - $p^5$ 与 $p^6$ 永不整除 $\binom{3p}{p}-3$；
  - 不存在任何素数幂反例 $n=p^a$（$a\ge2$）。
- **Boyd 猜想**（对任意 $n\ge1$ 与素数 $p$，$p^4\nmid\operatorname{num}(H_n)$；Boyd 1994）蕴含 McIntosh 猜想（取 $n=p-1$），故在 Boyd 猜想下上述结论同样成立。

### 数值证据（可复现）

- 素数 $5\le p\le 2000$：全部 $301$ 个素数满足 $v_p\!\left(\binom{3p}{p}-3\right)=3$（无 Wolstenholme 素数，无 $p^4$ 命中）。
- 独立扫描素数 $5\le p\le 30000$（$3243$ 个素数）：满足 $p^3\mid H_{p-1}$（$\iff p\mid B_{p-3}\iff$ Wolstenholme 素数）的只有 $p=16843$；与文献（$30000$ 以下仅 $16843$）一致。
- $p=16843,2124679$：见下表；两素数均满足 $v_p(H_{p-1})=3$，$p^4\nmid H_{p-1}$，$p^2\nmid B_{p-3}$。
- 小素数幂 $p^a$：$p=2$ 全部 $v_2=2$；$p=3$，$a=1,\dots,5$：$v_3=4$；$p=5,7,11$ 的 $a\ge2$：$v_p=3<3a$；全部失败。

### 猜想 / 开放问题（未证明）

- McIntosh 猜想、Boyd 猜想均为开放问题（分别见 McIntosh 1995、Boyd 1994；Kumar 2026 综述现状）。
- 尚不知道是否存在素数 $p$ 使 $p^5\mid\binom{3p}{p}-3$（等价于 $p^4\mid H_{p-1}$），更不知道是否存在 $p^6\mid\binom{3p}{p}-3$；目前没有任何已知例子。
- 是否有无穷多个 Wolstenholme 素数：开放。
- 主猜想对一般合数 $n$（非素数幂）的完整证明不在本报告范围。

---

## 1. 目标命题与记号

主猜想（OEIS A005809 / TheoremDB P11704；Gary Detlefs, 2013）：
$$\forall\,n>1:\qquad n^3\mid\binom{3n}{n}-3\quad\Longleftrightarrow\quad n\ \text{是奇素数}.$$

本报告的子目标：

1. 分析 $v_p\!\left(\binom{3p}{p}-3\right)$，特别是与 $B_{p-3}$ 的关系；
2. 对两个已知 Wolstenholme 素数 $16843$、$2124679$ 做精确计算；
3. 研究 $n=p^a$（$a\ge2$）成为反例的可能性；
4. 给出 $p^6\mid\binom{3p}{p}-3$ 的必要条件与等价刻画。

**记号**：

- $v_p$：$p$-进赋值；$B_m$：Bernoulli 数，$B_1=-1/2$，$B_2=1/6$，$B_4=-1/30$，……，$B_{2m+1}=0\ (m\ge1)$；
- $H_j:=H_{p-1}^{(j)}=\sum_{k=1}^{p-1}\frac1{k^j}\in\mathbb Z_p$（$p\ge5$，因 $1\le k\le p-1$ 均与 $p$ 互素）；
- $\binom{3p}{p}$ 等二项式系数。
- “Wolstenholme 素数”：素数 $p>7$ 满足任一等价条件
  $$\binom{2p-1}{p-1}\equiv1\pmod{p^4},\quad
  p\mid\operatorname{num}(B_{p-3}),\quad
  H_{p-1}\equiv0\pmod{p^3}.$$
  （$p=5,7$ 不满足；见 Meštrović 2012 综述 §7、Meštrović 2011。）

关于 $p=5$：本报告的主要恒等式（含 $B_{p-5}$ 或 $H_3,H_4$ 的 Tauraso 公式）要求 $p\ge7$；$p=5$ 单独直接验证：$\binom{15}{5}-3=3000=2^3\cdot3\cdot5^3$，$v_5=3$；$\binom{9}{4}-1=125=5^3$；$H_1=25/12$，$v_5(H_1)=2$。

---

## 2. 预备引理（均来自已发表文献，并已数值核验）

### 引理 2.1（Wolstenholme–Glaisher–Tauraso 同余）

设 $p\ge7$ 为素数，$H_j=\sum_{k=1}^{p-1}k^{-j}$。则以下同余成立（在 $\mathbb Z_p$ 中）：

1. **Glaisher 基本同余**（$p\ge5$）：
   $$H_1\equiv-\frac{p^2}{3}B_{p-3}\pmod{p^3},\qquad
   H_2\equiv\frac{2p}{3}B_{p-3}\pmod{p^2}.$$
   特别地 $v_p(H_1)\ge2,\ v_p(H_2)\ge1$，且
   $$v_p(H_1)\ge3\iff p\mid B_{p-3}\iff p\ \text{是 Wolstenholme 素数}.$$

2. **Tauraso 的同余 (i)**（见 Tauraso, arXiv:0906.5150，§2 的 (i)；原始来源含 Z. H. Sun 2000 与 Glaisher 1900）：
   $$\begin{aligned}
   H_1&\equiv -\frac p2 H_2\equiv p^2\left(\frac{2B_{p-3}}{p-3}-\frac{B_{2p-4}}{2p-4}\right)\pmod{p^4},\\
   H_3&\equiv-\frac32 pH_4\equiv 6p^2\frac{B_{p-5}}{p-5}\pmod{p^3}.
   \end{aligned}$$
   第二式也常写成
   $$H_3\equiv 6p^2\frac{B_{p-5}}{p-5}\pmod{p^3},\qquad
   H_4\equiv-4p\frac{B_{p-5}}{p-5}\pmod{p^2}.$$

3. **Tauraso 定理 2.1**（Tauraso, arXiv:0906.5150，Theorem 2.1；$p\ge7$）：
   $$\begin{aligned}
   H_1&\equiv-\frac p2H_2-\frac{p^2}{6}H_3\pmod{p^5}\\
   &\equiv p^2\alpha+p^4\frac{B_{p-5}}{p-5}\pmod{p^5},
   \end{aligned}$$
   其中
   $$\alpha:=\frac{B_{3p-5}}{3p-5}-\frac{3B_{2p-4}}{2p-4}+\frac{3B_{p-3}}{p-3}.$$

4. **由 (2) 与 (3) 立得**：
   $$H_2\equiv-\frac{2H_1}{p}-\frac p3H_3\pmod{p^4};\qquad
   H_1\equiv-\frac p2H_2\pmod{p^4}.$$

### 引理 2.2（$H_3,H_4$ 的赋值）

对 $p\ge7$，由引理 2.1(2)：
$$v_p(H_3)\ge2,\qquad v_p(H_4)\ge1.$$
（$H_3$ 偶有更高赋值，例如 $p=37$ 时 $v_{37}(H_3)=3$；不影响本报告。）

### 引理 2.3（对数展开与截断）

对 $p\ge7$，在 $\mathbb Q_p$ 中：

$$\binom{2p-1}{p-1}=\prod_{k=1}^{p-1}\left(1+\frac pk\right),\qquad
\binom{3p}{p}=3\prod_{k=1}^{p-1}\left(1+\frac{2p}{k}\right).$$

因此
$$\log\binom{2p-1}{p-1}=\sum_{j\ge1}\frac{(-1)^{j-1}p^j}{j}H_j,\qquad
\log\frac13\binom{3p}{p}=\sum_{j\ge1}\frac{(-1)^{j-1}(2p)^j}{j}H_j.$$

并且对 $j\ge5$ 有：

- $j=5$：$v_p\!\left(\frac{p^5H_5}{5}\right)\ge5+1=6$，因为 $H_5\equiv0\pmod p$（$k^{-5}\equiv k^{p-6}\pmod p$，$1\le p-6\le p-2$，幂和 $\sum_{k=1}^{p-1}k^{p-6}\equiv0\pmod p$）；
- $j=6$：$v_p\!\left(\frac{p^6H_6}{6}\right)\ge6$；
- $j\ge7$：$v_p\!\left(\frac{p^jH_j}{j}\right)\ge j-v_p(j)\ge 6$，因为 $v_p(j)\le\log_p j\le j-6$ 对 $j\ge7,\ p\ge7$ 成立（$j=7$ 取等号时 $v_7(7)=1$）。

对 $\binom{3p}{p}$ 的级数，每一项再加 $v_p(2^j)=0$，结论相同。

于是模 $p^6$：
$$\log\binom{2p-1}{p-1}\equiv pH_1-\frac{p^2}{2}H_2+\frac{p^3}{3}H_3-\frac{p^4}{4}H_4\pmod{p^6},$$
$$\log\frac13\binom{3p}{p}\equiv 2pH_1-2p^2H_2+\frac83p^3H_3-4p^4H_4\pmod{p^6}.$$

由引理 2.1 与 2.2，以上两式右端均属于 $p^3\mathbb Z_p$。对 $u\in p^3\mathbb Z_p$ 有
$$e^u-1\equiv u\pmod{p^6}$$
（$u^2/2\in p^6\mathbb Z_p$，$u^3/6\in p^9\mathbb Z_p$，……）。

> 注：本节只使用引理 2.1 的 (2)(3)（即 Tauraso 的已发表同余），并对 $p=7$ 与 $p=11,\dots,47$ 用精确有理数数值核验（脚本 `verify_p7.py`、`verify_formula.py`、`verify_clean.py`）。核验全部通过。

---

## 3. 主要定理与证明

### 3.1 模 $p^6$ 的两个主恒等式

**命题 3.1.** 对素数 $p\ge7$：
$$\binom{2p-1}{p-1}\equiv 1+2pH_1+4p^5\frac{B_{p-5}}{p-5}\pmod{p^6},\tag{3.1}$$
$$\binom{3p}{p}-3\equiv 18pH_1+108p^5\frac{B_{p-5}}{p-5}\pmod{p^6}.\tag{3.2}$$

**证明.**

由引理 2.3 与 $e^u-1\equiv u\pmod{p^6}$：
$$\binom{2p-1}{p-1}-1\equiv pH_1-\frac{p^2}{2}H_2+\frac{p^3}{3}H_3-\frac{p^4}{4}H_4\pmod{p^6}.\tag{3.3}$$
由引理 2.1(3)：$H_1\equiv-\frac p2H_2-\frac{p^2}{6}H_3\pmod{p^5}$。两边乘 $p$：
$$pH_1\equiv-\frac{p^2}{2}H_2-\frac{p^3}{6}H_3\pmod{p^6},$$
故 $-\frac{p^2}{2}H_2\equiv pH_1+\frac{p^3}{6}H_3\pmod{p^6}$。代入 (3.3)：
$$\binom{2p-1}{p-1}-1\equiv 2pH_1+\frac{p^3}{2}H_3-\frac{p^4}{4}H_4\pmod{p^6}.$$
由引理 2.1(2)：
$$\frac{p^3}{2}H_3\equiv 3p^5\frac{B_{p-5}}{p-5}\pmod{p^6},\qquad
-\frac{p^4}{4}H_4\equiv p^5\frac{B_{p-5}}{p-5}\pmod{p^6}.$$
相加得 (3.1)。

另一方面，由 $\binom{3p}{p}=3\exp(\cdot)$ 及 $e^u-1\equiv u\pmod{p^6}$：
$$\binom{3p}{p}-3\equiv 6pH_1-6p^2H_2+8p^3H_3-12p^4H_4\pmod{p^6}.\tag{3.4}$$
由引理 2.1(4)：$H_2\equiv-\frac{2H_1}{p}-\frac p3H_3\pmod{p^4}$。乘 $-6p^2$：
$$-6p^2H_2\equiv 12pH_1+2p^3H_3\pmod{p^6}.$$
代入 (3.4)：
$$\binom{3p}{p}-3\equiv 18pH_1+10p^3H_3-12p^4H_4\pmod{p^6}.$$
再用引理 2.1(2)：
$$10p^3H_3\equiv 10\cdot6p^5\frac{B_{p-5}}{p-5}=60p^5\frac{B_{p-5}}{p-5}\pmod{p^6},$$
$$-12p^4H_4\equiv -12p^4\left(-4p\frac{B_{p-5}}{p-5}\right)=48p^5\frac{B_{p-5}}{p-5}\pmod{p^6}.$$
相加得 (3.2)。$\square$

**推论 3.2.** 对 $p\ge7$：
$$\binom{3p}{p}-3\equiv 9\!\left(\binom{2p-1}{p-1}-1\right)+72p^5\frac{B_{p-5}}{p-5}\pmod{p^6}.\tag{3.5}$$

**证明.** 由 (3.1) 乘 $9$ 与 (3.2) 相减即得。$\square$

---

### 3.2 定理 A：$p^4$ 层与 $B_{p-3}$

**证明定理 A.**

由 (3.2) 模 $p^4$：$108p^5\frac{B_{p-5}}{p-5}\equiv0\pmod{p^4}$，且由 Glaisher $H_1\equiv-\frac{p^2}{3}B_{p-3}\pmod{p^3}$，故
$$\binom{3p}{p}-3\equiv 18p\left(-\frac{p^2}{3}B_{p-3}\right)=-6p^3B_{p-3}\pmod{p^4},$$
即 A(1) 对 $p\ge7$；$p=5$ 直接验证：
$$\binom{15}{5}-3=3000,\qquad -6\cdot5^3B_2=-6\cdot125\cdot\frac16=-125,\qquad 3000-(-125)=3125=5^5\equiv0\pmod{5^4}.$$

由 $B_{p-3}$ 的分母与 $p$ 互素（von Staudt–Clausen：分母为满足 $q-1\mid p-3$ 的素数 $q$ 之积；而 $p-1\nmid p-3$），$p\mid B_{p-3}$ 有意义。由 A(1)：
$$p^4\mid\binom{3p}{p}-3\iff p\mid B_{p-3}.$$
而 $p\mid B_{p-3}$ 是 Wolstenholme 素数的标准等价刻画（Glaisher；见 Meštrović 2012 综述 §7），即 A(2)。

对 A(3)：由 (3.2) 模 $p^5$，
$$\binom{3p}{p}-3\equiv 18pH_1\pmod{p^5}.$$
若 $v_p(H_1)=k\le3$，则 $v_p(18pH_1)=1+k\le4<5$，而两边之差属于 $p^5\mathbb Z_p$，故
$$v_p\!\left(\binom{3p}{p}-3\right)=v_p(18pH_1)=k+1.$$
$v_p(H_1)\ge2$ 由 Glaisher；$v_p(H_1)=2\iff p\nmid B_{p-3}$；$v_p(H_1)=3$ 即 $p$ 为 Wolstenholme 素数且 $p^4\nmid H_1$。对 $p=5,7$：数值验证 $v_5(H_1)=v_7(H_1)=2$，$v_5\binom{15}{5}-3=3$，$v_7\binom{21}{7}-3=3$，同样符合 $k+1$。$\square$

---

### 3.3 定理 B：$p^5$ 层与 $\beta$

记
$$\beta:=\frac{2B_{p-3}}{p-3}-\frac{B_{2p-4}}{2p-4}.$$

**证明定理 B.**

由 Tauraso (i)（引理 2.1(2)）：
$$H_1\equiv p^2\beta\pmod{p^4}.\tag{3.6}$$
由 (3.2) 模 $p^5$：$\binom{3p}{p}-3\equiv18pH_1\pmod{p^5}$；结合 (3.6) 得
$$\binom{3p}{p}-3\equiv18p^3\beta\pmod{p^5}.\tag{3.7}$$
由 (3.1) 模 $p^5$：$\binom{2p-1}{p-1}-1\equiv2pH_1\pmod{p^5}$；结合 (3.6) 得
$$\binom{2p-1}{p-1}-1\equiv2p^3\beta\pmod{p^5}.\tag{3.8}$$
由 (3.7),(3.8) 及 $9\cdot2=18$ 得 $\binom{3p}{p}-3\equiv9(\binom{2p-1}{p-1}-1)\pmod{p^5}$。由于 $18,2$ 与 $p$ 互素，
$$p^5\mid\binom{3p}{p}-3\iff p^2\mid\beta\iff p^5\mid\binom{2p-1}{p-1}-1.$$
另一方面，由 (3.2) 模 $p^5$，$p^5\mid\binom{3p}{p}-3\iff p^5\mid18pH_1\iff p^4\mid H_1$。由 (3.6) 与 Tauraso 定理 2.1（$H_1\equiv p^2\alpha+p^4\frac{B_{p-5}}{p-5}\pmod{p^5}$）：
- 模 $p^4$：$H_1\equiv p^2\alpha\pmod{p^4}$；
- 模 $p^2$：$H_1/p^2\equiv\alpha\pmod{p^2}$；又 $\alpha\equiv\beta\pmod{p^2}$（因 $H_1\equiv p^2\beta\pmod{p^4}$）。
故 $p^4\mid H_1\iff p^2\mid\alpha\iff p^2\mid\beta$。这证明了定理 B 的全部等价。

关于 $v_p$ 公式：由 (3.2) 模 $p^5$，$\binom{3p}{p}-3\equiv18pH_1\pmod{p^5}$；由 (3.1) 模 $p^5$，$\binom{2p-1}{p-1}-1\equiv2pH_1\pmod{p^5}$。当 $v_p(H_1)=k\le3$ 时两者赋值均为 $k+1$（差为 $p^5$ 的倍数，赋值至少 $5>k+1$）。$\square$

> **与 McIntosh 猜想的关系**：$p^5\mid\binom{2p-1}{p-1}-1\iff p^4\mid H_{p-1}$。McIntosh 猜想即断言后者对一切素数 $p\ge7$ 不成立（$p<10^{11}$ 已验证）。因此定理 B 给出
> $$\text{McIntosh 猜想}\iff \forall p\ge7:\ p^5\nmid\binom{3p}{p}-3.$$

---

### 3.4 定理 C：$p^6$ 层

定义
$$\alpha:=\frac{B_{3p-5}}{3p-5}-\frac{3B_{2p-4}}{2p-4}+\frac{3B_{p-3}}{p-3},\qquad
\beta:=\frac{2B_{p-3}}{p-3}-\frac{B_{2p-4}}{2p-4},\qquad
\gamma:=\alpha-\beta.$$

**证明定理 C.**

由 (3.2)：
$$\binom{3p}{p}-3\equiv18pH_1+108p^5\frac{B_{p-5}}{p-5}=18p\left(H_1+6p^4\frac{B_{p-5}}{p-5}\right)\pmod{p^6}.$$
由于 $v_p(18p)=1$，恰有
$$p^6\mid\binom{3p}{p}-3\iff H_1+6p^4\frac{B_{p-5}}{p-5}\equiv0\pmod{p^5}.\tag{3.9}$$

由 Tauraso 定理 2.1：$H_1\equiv p^2\alpha+p^4\frac{B_{p-5}}{p-5}\pmod{p^5}$。代入 (3.9)：
$$H_1+6p^4\frac{B_{p-5}}{p-5}\equiv p^2\left(\alpha+7p^2\frac{B_{p-5}}{p-5}\right)\pmod{p^5},$$
故 (3.9) 等价于
$$\alpha+7p^2\frac{B_{p-5}}{p-5}\equiv0\pmod{p^3}.\tag{3.10}$$

由引理 2.3（已得 (3.4)）：
$$\binom{3p}{p}-3\equiv6pH_1-6p^2H_2+8p^3H_3-12p^4H_4\pmod{p^6}.$$
因 $v_p(p)=1$，$p^6$ 整除等价于
$$6H_1-6pH_2+8p^2H_3-12p^3H_4\equiv0\pmod{p^5}.\tag{3.11}$$

下面化简 (3.10) 中的 $\alpha$。由引理 2.1(2)：$H_1\equiv p^2\beta\pmod{p^4}$；由 Tauraso 定理 2.1 模 $p^4$：$H_1\equiv p^2\alpha\pmod{p^4}$。故
$$\alpha\equiv\beta\pmod{p^2},\qquad \gamma=\alpha-\beta\in p^2\mathbb Z_p.$$
因此若记 $H_1=p^4h$（这已由 (3.9) 直接迫出），则 (3.10) 蕴含 $p^2\mid\beta$，写 $\beta=p^2\beta_2,\ \gamma=p^2\gamma_2$，于是 (3.10) 等价于
$$\beta_2+\gamma_2+7\frac{B_{p-5}}{p-5}\equiv0\pmod p.\tag{3.12}$$
最后，把 $H_1=p^4h$ 代入 (3.9) 得 $h\equiv-6\frac{B_{p-5}}{p-5}\pmod p$。这给出定理 C 的必要条件 (3)。必要条件 (1) 由 $p^4\mid H_1\Rightarrow p^3\mid H_1\Rightarrow p\mid B_{p-3}$；必要条件 (2) 即 $p^4\mid H_1$ 与定理 B。$\square$

**关于“同时整除”的附注.** 由 (3.1)：$\binom{2p-1}{p-1}-1\equiv2pH_1+4p^5\frac{B_{p-5}}{p-5}\pmod{p^6}$。若 $H_1=p^4h$，则
$$\binom{2p-1}{p-1}-1\equiv p^5\left(2h+4\frac{B_{p-5}}{p-5}\right)\pmod{p^6}.$$
故 $p^6\mid\binom{2p-1}{p-1}-1\iff h\equiv-2\frac{B_{p-5}}{p-5}\pmod p$。而 $p^6\mid\binom{3p}{p}-3\iff h\equiv-6\frac{B_{p-5}}{p-5}\pmod p$。两者同时成立 $\Rightarrow 4\frac{B_{p-5}}{p-5}\equiv0\pmod p\Rightarrow p\mid B_{p-5}$。$\square$

---

### 3.5 定理 D：素数幂 $n=p^a$

**引理 3.3（Jacobsthal–Kazandzidis / Müller）.** 设 $a,b\in\mathbb N_0$，$r\in\mathbb N$，$p$ 为素数。则
$$\binom{ap^r}{bp^r}\equiv\binom{ap^{r-1}}{bp^{r-1}}\pmod{p^{3r-\varepsilon_p}},$$
其中 $\varepsilon_p=2,1,0$ 分别对应 $p=2,3,p>3$（Müller, arXiv:2104.10754, Theorem 6.4；$p>3$ 情形即 Jacobsthal–Kazandzidis 同余 $\binom{np}{mp}\equiv\binom nm\pmod{p^t}$，$t=v_p(p^3nm(n-m))$，见 Meštrović arXiv:1409.3820 的 (23),(24)）。

**证明定理 D.**

在引理 3.3 中取 $a=3,\ b=1,\ r=a$（这里引理的 $r$ 取为素数幂指数 $a$；$p\ge5$）：
$$\binom{3p^a}{p^a}\equiv\binom{3p^{a-1}}{p^{a-1}}\pmod{p^{3a}}.$$
对 $a=2$ 得 $\binom{3p^2}{p^2}\equiv\binom{3p}{p}\pmod{p^6}$；对 $a\ge3$，链式使用上式，每一步模 $p^{3j}\ge p^6$（$j\ge2$），故
$$\binom{3p^a}{p^a}\equiv\binom{3p}{p}\pmod{p^6}\qquad(a\ge2),$$
即 (D1)。

由此：
- 若 $p^6\mid\binom{3p}{p}-3$，则 $p^6\mid\binom{3p^2}{p^2}-3$，即 $n=p^2$ 为反例（$n^3=p^6$）。
- 若存在 $a\ge2$ 使 $p^{3a}\mid\binom{3p^a}{p^a}-3$，则由 (D1) 模 $p^6$ 得 $p^6\mid\binom{3p}{p}-3$。故存在素数幂反例 $\iff$ 存在 $p$ 使 $p^6\mid\binom{3p}{p}-3$，且此时 $n=p^2$ 已经见证。
- 若 $v_p\!\left(\binom{3p}{p}-3\right)\le5$，则由 (D1) 知 $\binom{3p^a}{p^a}-3$ 与 $\binom{3p}{p}-3$ 模 $p^6$ 同余，而后者赋值 $\le5$，故两者赋值相等且 $\le5<6\le3a$。于是 $p^a$ 不是反例。

**$p=3$ 情形.** 取 Müller 定理（$p=3$ 时 $\varepsilon_3=1$）：
$$\binom{3^{r+1}}{3^r}\equiv\binom{3^r}{3^{r-1}}\pmod{3^{3r-1}}\qquad(r\ge1).$$
对 $r=2$：$\binom{27}{9}\equiv\binom93=84\pmod{3^5}$；数值上 $\binom{27}{9}=4686825\equiv84\pmod{243}$。对 $r\ge3$，链式迭代直到 $r=2$ 步，每步模至少 $3^5$，故
$$\binom{3^{a+1}}{3^a}\equiv84\pmod{3^5}\qquad(a\ge2).$$
于是 $\binom{3^{a+1}}{3^a}-3\equiv81\pmod{3^5}$，且 $v_3(81)=4<5$，故 $v_3\!\left(\binom{3^{a+1}}{3^a}-3\right)=4$ 对一切 $a\ge2$ 成立。$a=1$（$n=3$）时 $\binom93-3=81=3^4$，$v_3=4\ge3$，是素数情形（成立）。$n=3^a,\ a\ge2$ 时 $4<6\le3a$，均不是反例。

**$p=2$ 情形.** 由简报（已 Lean 证明）$v_2\!\left(\binom{3\cdot2^a}{2^a}-3\right)=2<3a$；本报告数值核验 $a=1,\dots,5$。故所有 $n=2^a$ 均失败（$n=2$ 是偶数，本就不在“奇素数”一边）。

**无条件数值结论.** 综上，对 $5\le p<10^{11}$ 的所有素数：$v_p\!\left(\binom{3p}{p}-3\right)\in\{3,4\}$（定理 A、E + Booker et al. 的 $10^{11}$ 以下 Wolstenholme 素数搜索），故对 $a\ge2$，$p^a$ 均非反例。加上 $p=2$（$v_2=2$）与 $p=3$（$a\ge2$ 时 $v_3=4$）的直接处理，得到：**对一切 $p<10^{11}$ 与 $a\ge2$，$n=p^a$ 都不是主猜想的反例**。$\square$

---

### 3.6 定理 E：$p=16843$ 与 $p=2124679$ 的精确计算

两素数均为已知 Wolstenholme 素数（$16843$ 约 1964 年发现；$2124679$ 由 Buhler 等 1993 年发现；$10^{11}$ 以下仅此两个，Booker–Hathi–Mossinghoff–Trudgian 2022）。

计算方法（精确整数模运算，不是浮点）：

1. **直接乘积法**：由
   $$\binom{3p}{p}\equiv 3\prod_{k=1}^{p-1}\left(1+2p\cdot k^{-1}\right)\pmod{p^{10}}$$
   用分块批量求逆（block batch inversion）计算 $k^{-1}\bmod p^{10}$ 后累乘；对 $p=2124679$ 使用 $K=10$ 与 $K=7$ 两次独立运行，结果模 $p^7$ 一致。
2. **调和和法**：一次遍历累加 $H_j\equiv\sum k^{-j}\pmod{p^5}$（$j=1,2,3,4$），并核验 (3.1),(3.2) 与 (3.9) 的恒等式；两种方法互相验证。
3. **Bernoulli 残数**：由 Faulhaber 公式（对 $p\ge7$）
   $$\sum_{k=1}^{p-1}k^{p-3}\equiv pB_{p-3}\pmod{p^3},\qquad
   \sum_{k=1}^{p-1}k^{2p-4}\equiv pB_{2p-4}\pmod{p^3},$$
   $$\sum_{k=1}^{p-1}k^{p-5}\equiv pB_{p-5}\pmod{p^2},\qquad
   \sum_{k=1}^{p-1}k^{p-7}\equiv pB_{p-7}\pmod{p^2},$$
   用模幂计算这些幂和；这些公式已对 $p=7,\dots,59$ 与精确 Bernoulli 数逐项核验（脚本 `check_bernoulli_sums.py`）。

结果如下（所有残数均模相应 $p^k$；单位 $u$ 指 $v_p$ 恰好等于 $k$ 时 $(C-3)/p^k\bmod p$）：

**表 2：两个 Wolstenholme 素数的精确数据**

| 量 | $p=16843$ | $p=2124679$ |
|---|---:|---:|
| $v_p\!\left(\binom{3p}{p}-3\right)$ | $4$ | $4$ |
| $\left(\binom{3p}{p}-3\right)/p^4\bmod p$ | $13064$ | $1871292$ |
| $v_p\!\left(\binom{2p-1}{p-1}-1\right)$ | $4$ | $4$ |
| $\left(\binom{2p-1}{p-1}-1\right)/p^4\bmod p$ | $3323$ | $1624374$ |
| $v_p(H_{p-1})$ | $3$ | $3$ |
| $H_{p-1}/p^3\bmod p$ | $10083$ | $812187$ |
| $v_p(H_{p-1}^{(2)})$ | $2$ | $2$ |
| $v_p(H_{p-1}^{(3)})$ | $2$ | $2$ |
| $v_p(H_{p-1}^{(4)})$ | $1$ | $1$ |
| $B_{p-3}\bmod p^2$ | $131139598=p\cdot7786$ | $2954202549217=p\cdot1390423$ |
| $B_{2p-4}\bmod p^2$ | $272519740=p\cdot16180$ | $2742391175028=p\cdot1290732$ |
| $B_{p-5}\bmod p$ | $14624$ | $534091$ |
| $B_{p-7}\bmod p$ | $13661$ | $1521686$ |
| $\alpha\bmod p^3$ | $85559509318$ | $3897546832239466758$ |
| $\alpha/p\bmod p$ | $10083$ | $812187$ |
| $\beta\bmod p^2$ | $169827969=p\cdot10083$ | $1725636662973=p\cdot812187$ |
| $H_{p-1}+6p^4\frac{B_{p-5}}{p-5}\bmod p^5$ 的 $v_p$ | $3$ | $3$ |

**验证要点：**

- $18\cdot10083\bmod16843=13064$；$18\cdot812187\bmod2124679=1871292$。即 (3.7) 的 $18p^3\beta$ 首项系数与直接乘积的 $\left(\binom{3p}{p}-3\right)/p^4$ 完全一致。
- $2\cdot10083\bmod16843=3323$；$2\cdot812187\bmod2124679=1624374$。即 (3.8) 一致。
- $\beta/p\bmod p=10083=812187$ 分别与 $H_{p-1}/p^3$ 一致；并且
  $$\frac{2(B_{p-3}/p)}{p-3}-\frac{(B_{2p-4}/p)}{2p-4}\equiv 10083,\ 812187\pmod p$$
  直接验证（见 `collect_results.py`）。
- 两素数均满足 $v_p(B_{p-3}\bmod p^2)=1$，即 $p^2\nmid B_{p-3}$：它们不是“二阶 Wolstenholme 素数”。
- 因为 $v_p(H_{p-1})=3<4$，由定理 B 的等价，$p^4\nmid H_{p-1}$，$p^5\nmid\binom{3p}{p}-3$；又 $H_{p-1}+6p^4\frac{B_{p-5}}{p-5}$ 的赋值 $=3<5$，故由 (3.9) $p^6\nmid\binom{3p}{p}-3$。事实上 $p^5$ 已经不整除，当然 $p^6$ 也不整除。
- 直接残数（模 $p^6$）：
  - $p=16843$：$\binom{3p}{p}-3\equiv966162302296444495781280\pmod{p^6}$，$p^4\mid$ 且 $p^5\nmid$；
  - $p=2124679$：$\binom{3p}{p}-3\equiv71740597704722877709987898215375512745\pmod{p^6}$，同样 $p^4\parallel$。
- $\binom{2p-1}{p-1}-1$ 的模 $p^6$ 残数：
  - $p=16843$：$13559262786714963295602252$；
  - $p=2124679$：$28616684087709270689650326878369160769$；
  两者赋值均为 $4$（$p^4\parallel$），与 McIntosh 猜想的 $p<10^{11}$ 验证一致。

**结论：** 两个已知 Wolstenholme 素数都不给出 $p^5$ 或 $p^6$ 命中；因此它们本身及它们的素数幂 $p^a$ 都不是主猜想的反例。

---

## 4. 数值证据汇总

### 4.1 小素数（直接精确计算）

对 $5\le p\le2000$ 的 $301$ 个素数，用直接乘积模 $p^7$ 计算，$v_p\!\left(\binom{3p}{p}-3\right)=3$ 全部成立（脚本 `vscan_small.py`）。代表性数据（$p\le47$，精确有理数验证）：

| $p$ | $v_p\!\left(\binom{3p}{p}-3\right)$ | $v_p\!\left(\binom{2p-1}{p-1}-1\right)$ | $v_p(H_{p-1})$ | $v_p(\beta)$ |
|---:|---:|---:|---:|---:|
| 7 | 3 | 3 | 2 | 0 |
| 11 | 3 | 3 | 2 | 0 |
| 13 | 3 | 3 | 2 | 0 |
| 17 | 3 | 3 | 2 | 0 |
| 19 | 3 | 3 | 2 | 0 |
| 23 | 3 | 3 | 2 | 0 |
| 29 | 3 | 3 | 2 | 0 |
| 31 | 3 | 3 | 2 | 0 |
| 37 | 3 | 3 | 2 | 0 |
| 41 | 3 | 3 | 2 | 0 |
| 43 | 3 | 3 | 2 | 0 |
| 47 | 3 | 3 | 2 | 0 |

（$v_p(\beta)=0$ 表示 $\beta$ 是 $p$-进单位，直接说明 $p^5\nmid$。）

验证脚本 `verify_formula.py` 对 $p=11,\dots,47$ 核对了：
- 主展开 $\binom{3p}{p}-3\equiv p^3[6(a-b)+p^2(8c-12d)+6p^3(a-b)^2]\pmod{p^7}$（赋值 $\ge7$）；
- Tauraso 的 $H_1$ 模 $p^5$、$H_3$ 模 $p^3$、$H_4$ 模 $p^2$ 公式；
- (3.1),(3.2) 与 (3.9) 的关键恒等式。
`verify_clean.py` 核对 (3.1),(3.2),(3.5) 的 $p^5$/$p^6$ 形式及 $v_p$ 关系（$p=7,\dots,47$；$p=7$ 时 (3.5) 两边甚至完全相等）；`verify_p7.py` 单独核对 $p=7$ 的 Tauraso 公式与 (B.1) 模 $p^6$（见附录 B 说明）。

### 4.2 独立 Wolstenholme 素数扫描（$p\le30000$）

用递推批量求逆计算 $H_{p-1}\bmod p^3$（$p^3\mid H_{p-1}\iff p\mid B_{p-3}$），扫描 $5\le p\le30000$ 的 $3243$ 个素数（脚本 `scan_wolstenholme.py`，耗时 $44.1$ 秒）：

- 命中 $p^3\mid H_{p-1}$ 的素数：仅 $p=16843$。
- 与文献一致：$30000$ 以下唯一 Wolstenholme 素数为 $16843$（$p=2124679$ 是第二个，位于 $10^6$ 量级）。

### 4.3 素数幂表

| $p$ | $a$ | $n=p^a$ | $v_p\!\left(\binom{3p^a}{p^a}-3\right)$ | 需要 $3a$ | 反例? |
|---:|---:|---:|---:|---:|:---:|
| 2 | 1..5 | 2..32 | 2 | 3..15 | 否 |
| 3 | 1 | 3 | 4 | 3 | 是素数（成立） |
| 3 | 2..5 | 9..243 | 4 | 6..15 | 否 |
| 5 | 1 | 5 | 3 | 3 | 是素数（成立） |
| 5 | 2,3 | 25,125 | 3 | 6,9 | 否 |
| 7 | 1 | 7 | 3 | 3 | 是素数（成立） |
| 7 | 2,3 | 49,343 | 3 | 6,9 | 否 |
| 11 | 1,2 | 11,121 | 3 | 3,6 | $a=1$ 成立；$a=2$ 否 |
| 16843 | 1 | 16843 | 4 | 3 | 是素数（成立；$4\ge3$） |
| 16843 | $\ge2$ | $16843^a$ | 4（由定理 D） | $\ge6$ | 否 |
| 2124679 | 1 | 2124679 | 4 | 3 | 是素数（成立） |
| 2124679 | $\ge2$ | $2124679^a$ | 4（由定理 D） | $\ge6$ | 否 |

（$p=2$ 的 $a=1$ 即 $n=2$：$2^3\nmid\binom62-3=12$，$n=2$ 不是奇素数，符合猜想。）

---

## 5. 条件性结论、猜想与开放问题

### 5.1 McIntosh 猜想

**猜想（McIntosh 1995）**：不存在素数 $p$ 满足
$$\binom{2p-1}{p-1}\equiv1\pmod{p^5}.$$
已对 $p<10^{11}$ 验证（只有两个 Wolstenholme 素数 $16843,2124679$ 可能满足，定理 E 证明它们都不满足；亦见 Kumar arXiv:2610.25248 的讨论）。

**定理 B 的等价形式**：
$$\text{McIntosh 猜想}\iff\forall p\ge7,\ p^5\nmid\binom{3p}{p}-3\iff\forall p\ge7,\ v_p\!\left(\binom{3p}{p}-3\right)\in\{3,4\}.$$
（$p=5$：$v_5=3$。）

于是：

- **在 McIntosh 猜想下**，对一切素数 $p$，$v_p\!\left(\binom{3p}{p}-3\right)=3$（非 Wolstenholme 素数）或 $4$（Wolstenholme 素数）；特别地 $p^5,p^6$ 永不整除 $\binom{3p}{p}-3$。
- **在 McIntosh 猜想下**，不存在素数幂反例 $n=p^a$（$a\ge2$）：由定理 D，反例存在 $\iff$ 某 $p$ 满足 $p^6\mid\binom{3p}{p}-3$，而 $p^6\mid\Rightarrow p^5\mid$，与 McIntosh 矛盾。

### 5.2 Boyd 猜想

**猜想（Boyd 1994）**：对任意整数 $n\ge1$ 与素数 $p$，$p^4\nmid\operatorname{num}(H_n)$（即不存在 $p^4\mid H_n$）。Boyd 对许多小素数计算过 $J_p$，并猜想无 $p^4$ 命中；Eswarathasan–Levine–Boyd 的相关猜想见文献。

取 $n=p-1$ 可见 Boyd 猜想 $\Rightarrow$ $p^4\nmid H_{p-1}$ $\Rightarrow$ McIntosh 猜想。故 Boyd 猜想同样蕴含“无素数幂反例”。本报告表 2 精确给出 $\nu_{16843}(H_{16842})=\nu_{2124679}(H_{2124678})=3$（与已有文献中 $\nu_{16843}(H_{16842})=3$、$\nu_{2124679}(H_{2124678})\ge3$ 的记录一致）。

### 5.3 其它猜想 / 开放

- 是否存在无穷多个 Wolstenholme 素数：开放（随机模型/启发式预期有无穷多个，$x$ 以下约 $\log\log x$ 个量级）。
- 是否存在素数 $p$ 使 $p^5\mid\binom{3p}{p}-3$（等价 $p^4\mid H_{p-1}$）：无已知例子；McIntosh 猜想断言不存在。
- 是否存在 $p$ 使 $p^6\mid\binom{3p}{p}-3$：无已知例子；若存在则必先满足 $p^5\mid\binom{3p}{p}-3$，故 McIntosh 猜想排除之。
- 主猜想对一般合数 $n$：开放；本报告的素数幂归约（定理 D）只处理 $n=p^a$。
- $p^6\mid\binom{3p}{p}-3$ 的充要条件已给出；但“对一切素数 $p\ge7$，该条件不成立”目前不能无条件证明。

### 5.4 关于 $p^6\mid\binom{3p}{p}-3$ 的强必要条件总结

综合定理 A–C 与 $p^6\Rightarrow p^5$：

$$p^6\mid\binom{3p}{p}-3
\ \Longrightarrow\
\begin{cases}
p\ \text{为 Wolstenholme 素数}\ (p\mid B_{p-3}),\\
p^4\mid H_{p-1}\ \big(\iff \binom{2p-1}{p-1}\equiv1\pmod{p^5}\iff p^2\mid\beta\big),\\
h:=H_{p-1}/p^4\equiv -6\dfrac{B_{p-5}}{p-5}\pmod p,\\
p^2\mid\alpha,\quad \alpha/p^2\equiv -7\dfrac{B_{p-5}}{p-5}\pmod p,
\end{cases}$$
其中 $\alpha=\frac{B_{3p-5}}{3p-5}-\frac{3B_{2p-4}}{2p-4}+\frac{3B_{p-3}}{p-3}$，$\beta=\frac{2B_{p-3}}{p-3}-\frac{B_{2p-4}}{2p-4}$。等价的纯调和和形式为
$$6H_{p-1}-6pH_{p-1}^{(2)}+8p^2H_{p-1}^{(3)}-12p^3H_{p-1}^{(4)}\equiv0\pmod{p^5}.$$

其中前两条已经足以排除所有已知 Wolstenholme 素数：$16843,2124679$ 的 $v_p(H_{p-1})=3$，故 $p^4\nmid H_{p-1}$，$p^5$ 都不整除，更不用说 $p^6$。

---

## 6. 与已知结果的关系

1. **Wolstenholme 定理的推广**：$p\ge5$ 时 $\binom{np}{mp}\equiv\binom nm\pmod{p^3}$（Jacobsthal–Ljunggren；Meštrović 2012 综述 eq (35)）给出 $\binom{3p}{p}\equiv3\pmod{p^3}$。本报告把 $p^4$ 系数精确为 $-6p^3B_{p-3}$，把 $p^5$/$p^6$ 判定化为调和和与 Bernoulli 同余；$p^4$ 判定正好刻画 Wolstenholme 素数，说明该方向与 Wolstenholme 素数的深刻联系。
2. **与中心二项式系数的关系**：$\binom{2p-1}{p-1}$ 的 $p^4$ 系数为 $-\frac23p^3B_{p-3}$，故
   $$\binom{3p}{p}-3\equiv9\left(\binom{2p-1}{p-1}-1\right)\pmod{p^4},\qquad
   \binom{3p}{p}-3\equiv9\left(\binom{2p-1}{p-1}-1\right)\pmod{p^5};$$
   到模 $p^6$ 出现偏差 $72p^5B_{p-5}/(p-5)$。因此 $p^5\mid\binom{3p}{p}-3$ 恰好等价于 $p^5\mid\binom{2p-1}{p-1}-1$，而后者由 McIntosh 猜想（及 $p<10^{11}$ 计算）主导。这是本报告最直接的“与已知结果的关系”。
3. **McIntosh 1995**：McIntosh 证明了对 $p\ge7$，$\binom{2p-1}{p-1}\equiv1-p^2H_{p-1}^{(2)}\pmod{p^5}$，并猜想不存在 $p$ 使 $\binom{2p-1}{p-1}\equiv1\pmod{p^5}$。本报告的 (3.1) 与 $p^5$ 判据等价于该猜想。
4. **Tauraso 2009 / Sun 2000 / Glaisher 1900**：本报告 §3 的证明直接建立在 Tauraso 的 $H_1$ 模 $p^5$、$H_3,H_4$ 模 $p^3,p^2$ 同余（Tauraso arXiv:0906.5150 的 (i) 与 Theorem 2.1；原始来源含 Sun 2000、Glaisher 1900）之上；这些引理已对 $p=7$ 与 $11\le p\le47$ 精确核验（`verify_p7.py`、`verify_formula.py`；相关幂和的 Faulhaber 同余另对 $p=7,\dots,59$ 核验，见 `check_bernoulli_sums.py`）。
5. **Meštrović 2011/2012/2015**：给出了 Wolstenholme 素数的高阶同余（$\binom{2p-1}{p-1}\bmod p^8$ 等）与 $p$-进展开；本报告的 $p^6$ 判据与之互补：这里处理的是 $\binom{3p}{p}-3$ 而非 $\binom{2p-1}{p-1}-1$，但在 $p^5$ 层重合于 McIntosh 判据。
6. **Kumar 2026（arXiv:2610.25248）**：用调和和刻画 Lucas 同余 $D(p^n)$；其 Corollary 6.1(c) 给出 $(0,0)\in D(p^5)\iff H_{p-1}\equiv0\pmod{p^4}$，与定理 B 的 $p^4\mid H_{p-1}$ 判据一致；其文中指出“仅 $16843,2124679$ 可能，且二者均不满足 $\binom{2p-1}{p-1}\equiv1\pmod{p^5}$”，与定理 E 吻合。
7. **Booker–Hathi–Mossinghoff–Trudgian 2022（arXiv:2101.11157）**：证明 $10^{11}$ 以下无其它 Wolstenholme 素数（仅 $16843,2124679$），这是定理 D 无条件数值结论的关键输入。
8. **Jacobsthal–Kazandzidis / Müller 2021**：$\binom{ap^r}{bp^r}\equiv\binom{ap^{r-1}}{bp^{r-1}}\pmod{p^{3r-\varepsilon_p}}$ 是素数幂归约 (D1) 的核心；$p=3$ 情形用 Müller 的 $\varepsilon_3=1$ 得模 $3^{3a-1}$，从而 $v_3=4$ 对 $a\ge2$。
9. **Boyd 1994 / Eswarathasan–Levine 1991**：$p^4\mid H_n$ 的猜想（Boyd）蕴含 McIntosh 猜想；本报告的表 2 给出 $v_p(H_{p-1})=3$ 对两个 Wolstenholme 素数成立，符合文献中 $\nu_{16843}(H_{16842})=3$、$\nu_{2124679}(H_{2124678})\ge3$ 的记录并加强了后者为等号。
10. **OEIS A005809 / A088164**：$\binom{3n}{n}$ 序列与 Wolstenholme 素数序列；本报告的结果与 A088164 的两个已知项对应。

---

## 7. 下一步建议

1. **$p^5$ 层（McIntosh 方向）**：$p^5\mid\binom{3p}{p}-3\iff p^4\mid H_{p-1}$。若要证明素数幂无例外，等价于证明不存在 $p^4\mid H_{p-1}$。目前 $p<10^{11}$ 已验证；若要扩展搜索，可直接对 Wolstenholme 素数候选使用 $H_{p-1}\bmod p^4$ 或 $\beta\bmod p^2$ 判据（比直接算 $\binom{3p}{p}$ 省很多）。建议沿 Booker et al. 的 Wolstenholme 素数搜索框架检查 $p^4\mid H_{p-1}$。
2. **$p^6$ 层**：即使出现 $p^5$ 命中（$p^4\mid H_{p-1}$），还需验证 $h\equiv-6B_{p-5}/(p-5)\pmod p$（或 $\alpha$ 形式 (3.10)）。这是一个额外的 $\bmod p$ 条件，可并入搜索。
3. **理论**：尝试证明 $\beta$ 对 Wolstenholme 素数不可能是 $p^2$ 的倍数（或找到反例）。本报告在两个 Wolstenholme 素数数据点（$\beta/p=10083,812187$）上对小分子分母系数穷举，未找到 $\beta/p\bmod p$ 与 $B_{p-5}$、$B_{p-3}/p$ 的小系数线性关系，提示它依赖 $B_{2p-4}\bmod p^2$ 的高阶 Kummer 信息，可能需要 $p$-进 $L$-函数/Kummer 同余的新输入。
4. **$p^7$ 及以上**：见附录 B 的模 $p^7$ 主展开；若将来需要 $p^7\mid\binom{3p}{p}-3$（目前对 $16843,2124679$ 已被 $p^5$ 排除），需要 $H_1\bmod p^6$、$H_2\bmod p^5$、$H_3\bmod p^4$、$H_4\bmod p^3$，可从 Tauraso/Meštrović 的更高阶 Bernoulli 同余或直接计算获得。
5. **Lean 形式化**：表 2 的两个素数的 $v_p=4$ 是有限模运算，可在 Lean 中通过 `decide`/`norm_num` 对具体整数验证；一般定理（模 $p^4$ 的 $-6p^3B_{p-3}$、模 $p^6$ 恒等式、素数幂归约）需要 Bernoulli 数与调和和的形式化，可先形式化 (3.1),(3.2) 的模运算版本作为中间目标。
6. **与主证明的分工**：本报告严格处理 $n=p^a$（$a\ge1$，含 $p=2,3$ 的说明）这一分支；对混合素因子 $n=m p^a$，需要结合最大素因子路线/其它子任务的结论。本报告无条件证明了 $p<10^{11}$ 时所有素数幂（$a\ge2$）都不是反例；在 McIntosh 猜想下所有素数幂（任意 $p$）都不是反例。若主报告需要“无条件覆盖全部素数幂”，尚缺的正是 McIntosh 猜想（或至少 $p^4\nmid H_{p-1}$ 对一切 $p$）这一开放命题。

---

## 8. 参考文献

1. R. Meštrović, *Wolstenholme's theorem: Its generalizations and extensions in the last hundred and fifty years (1862–2012)*, arXiv:1111.3057. （综述；§6 eq (35) 为 $\binom{np}{mp}\equiv\binom nm\pmod{p^3}$；§7 为 Wolstenholme 素数）
2. R. Meštrović, *Congruences for Wolstenholme primes*, arXiv:1108.4178；Czechoslovak Math. J. 65 (2015), 237–253.
3. R. Tauraso, *Congruences involving the reciprocals of central binomial coefficients*, arXiv:0906.5150. （§2 (i)、Theorem 2.1）
4. Z. H. Sun, *Congruences concerning Bernoulli numbers and Bernoulli polynomials*, Discrete Appl. Math. 105 (2000), 193–223.
5. J. W. L. Glaisher, *On the residues of the sums of products of the first $p-1$ numbers and their powers, to modulus $p^2$ or $p^3$*, Quart. J. Pure Appl. Math. 31 (1900), 321–353.
6. A. R. Booker, S. Hathi, M. J. Mossinghoff, T. S. Trudgian, *Wolstenholme and Vandiver primes*, arXiv:2101.11157；Ramanujan J. (2022). （$10^{11}$ 以下仅有 $16843,2124679$ 两个 Wolstenholme 素数）
7. L. F. Müller, *Wolstenholme Type Congruences and Framing of Rational 2-Functions*, arXiv:2104.10754, Theorem 6.4（Jacobsthal–Kazandzidis 的 $p^{3r-\varepsilon_p}$ 形式）.
8. R. Meštrović, *Lucas' theorem: its generalizations, extensions and applications (1878–2014)*, arXiv:1409.3820, eq (23),(24). （Jacobsthal–Kazandzidis 同余）
9. S. Kumar, *Lucas' Theorem modulo $p^n$ via Harmonic sums*, arXiv:2610.25248. （$D(p^n)$ 的调和和判据；McIntosh 猜想与 $p<10^{11}$ 验证的讨论）
10. R. J. McIntosh, *On the converse of Wolstenholme's theorem*, Acta Arith. 71 (1995), 381–389. （McIntosh 猜想）
11. D. W. Boyd, *A $p$-adic study of the partial sums of the harmonic series*, Experiment. Math. 3 (1994), 287–302. （Boyd 猜想）
12. A. Eswarathasan, E. Levine, *$p$-divisibility of the harmonic numbers*, Discrete Math. 91 (1991). 
13. OEIS A005809（$\binom{3n}{n}$）, A088164（Wolstenholme primes: 16843, 2124679）.
14. J. W. L. Glaisher / J. Wolstenholme 原始文献，见上述综述；Jacobsthal (1952), Kazandzidis (1968) 原始文献见 Meštrović 综述及 Müller 2021 的引用。

---

## 附录 A：文件与复现

所有文件位于 `D:\数学\.pm\lead\work_2c7\sub2\th-wolstenholme\`：

| 文件 | 作用 |
|---|---|
| `REPORT.md` | 本报告 |
| `verify_formula.py` | 核验主展开（模 $p^7$）与 Tauraso 的 $H_1,H_3,H_4$ 公式，$p=11,\dots,47$ |
| `verify_clean.py` | 核验 (3.1),(3.2),(3.5) 的 $p^5$/$p^6$ 形式与 $v_p$ 关系，$p=7,\dots,47$ |
| `verify_p7.py` | 边界情形 $p=7$：核验引理 2.1 与主展开模 $p^6$（精确有理数） |
| `check_bernoulli_sums.py` | 核验 $S(p-3),S(2p-4),S(p-5),S(p-7)$ 与 Bernoulli 数的 Faulhaber 同余，$p=7,\dots,59$ |
| `wprime_prod.py` | 直接乘积法算 $\binom{3p}{p}\bmod p^{10}$（$p=16843,2124679$） |
| `wprime_extra.py` | 直接乘积 + 调和和 + 幂和/Bernoulli 残数 + 恒等式核验（$K=7$，$H_j\bmod p^5$） |
| `harmonic_mod.py` | 调和和 $H_1,\dots,H_4\bmod p^5$ 与 Bernoulli 残数的独立计算 |
| `scan_wolstenholme.py` | 独立扫描 $5\le p\le30000$ 的 $p^3\mid H_{p-1}$（Wolstenholme 判别） |
| `vscan_small.py` | $5\le p\le2000$ 精确 $v_p(\binom{3p}{p}-3)$ |
| `small_powers.py` | 小素数幂 $p^a$ 的精确赋值表 |
| `collect_results.py` | 表 2 数据的交叉核验与打印 |
| `wprime_2124679.log`, `wprime_extra_16843.log`, `wprime_extra_2124679.log`, `harmonic_2124679.log`, `scan_wolstenholme.log`, `results_summary.txt` | 计算日志与结果 |

**复现建议**：直接运行 `python verify_p7.py`、`python verify_formula.py`、`python verify_clean.py`、`python check_bernoulli_sums.py`、`python small_powers.py`、`python vscan_small.py`、`python collect_results.py`；`python wprime_extra.py 16843 2124679`（约 1 分钟；$p=2124679$ 的幂和部分约 35 秒）；`python wprime_prod.py 16843 2124679`（约 5 秒）；`python scan_wolstenholme.py 30000`（约 45 秒）。所有计算只用 Python 3.11 标准库与 sympy 1.14（仅用于小范围精确 Bernoulli 数核验与素数表）。

---

## 附录 B：模 $p^7$ 的进一步展开（数值核验，备用）

对 $p\ge11$，令 $a=H_1/p^2,\ b=H_2/p,\ c=H_3/p^2,\ d=H_4/p\in\mathbb Z_p$。由 §2 的对数展开（保留到 $p^7$）与 $e^L-1=L+L^2/2\pmod{p^7}$，有
$$\binom{3p}{p}-3\equiv p^3\left[6(a-b)+8p^2c-12p^2d+6p^3(a-b)^2\right]\pmod{p^7}.\tag{B.1}$$
推导：$L=2pH_1-2p^2H_2+\frac83p^3H_3-4p^4H_4+O(p^7)$；$L^2/2$ 中只需 $A_0=2pH_1-2p^2H_2$ 的平方；乘 $3$ 后即得。这里要求 $p\ge11$ 是因为 $j=5,6$ 项：$p\ge11$ 时 $v_p(H_5)\ge2,\ v_p(H_6)\ge1$，故 $\frac{p^5H_5}{5},\frac{p^6H_6}{6}$ 的赋值均 $\ge7$；而 $p=7$ 时 $v_7(H_5)=1,\ v_7(H_6)=0$，这两项赋值恰为 $6$，故 $p=7$ 时 (B.1) 只保证模 $p^6$（`verify_p7.py` 已核验赋值 $\ge6$）。对 $p=11,\dots,47$，(B.1) 已数值核验（赋值 $\ge7$）。它表明：
- $p^7\mid\binom{3p}{p}-3$ 的充要条件为
  $$6(a-b)+p^2(8c-12d)+6p^3(a-b)^2\equiv0\pmod{p^4},$$
  需要 $a,b\bmod p^4$（即 $H_1\bmod p^6,H_2\bmod p^5$）与 $c,d\bmod p^2$（即 $H_3\bmod p^4,H_4\bmod p^3$）。
- 对 $p=16843,2124679$，由于 $p^5$ 已不整除（$a-b$ 赋值为 $1$），(B.1) 的首项 $6p^3(a-b)$ 赋值为 $4<7$，故 $p^7$ 均不整除；无需更高阶数据。

（注：本附录只作备用；主定理 C 的 $p^6$ 判定不依赖 (B.1)。）
