# p⁶ 条件与 super-Wolstenholme 素数：精确判据、复核与障碍分析（r2-p6）

**日期**：2027-01-01  
**任务来源**：`sub2/P_ROUND2_BRIEF.md` §2.5（`r2-p6`）；并承接 `th-primepower/REPORT.md`、`th-wolstenholme/REPORT.md`。  
**目录**：`sub2/r2-p6/`。本报告只写入本目录；不修改主报告、归档、仓库；未调用 ProofMesh API。  
**状态约定**：全文严格区分【已证】（含引用已发表定理与直接有限计算）、【条件性】、【有限数值】、【猜想/开放】。数值扫描不当作全称证明。

---

## 0. 结论摘要

本报告研究
\[
c_p:=v_p\!\left(\binom{3p}{p}-3\right),\qquad
w_p:=v_p\!\left(\binom{2p-1}{p-1}-1\right)\qquad(p\ge 5\text{ 素数}),
\]
特别是条件 \(c_p\ge 6\)（等价于 \(p\mid B_{p-3}\) 的“素数幂反例”门槛），并把它与 McIntosh 的 super-Wolstenholme 条件 \(w_p\ge5\) 精确区分。

| 项目 | 状态 | 结论 |
|---|---|---|
| \(p^4\) 层 | 【已证】Glaisher/Wolstenholme | \(c_p\ge4\iff w_p\ge4\iff p\mid B_{p-3}\)；非 Wolstenholme 素数 \(c_p=w_p=3\)。 |
| \(p^5\) 层 | 【已证】Aebi–Cairns/Tauraso/Kehila | \(c_p\ge5\iff w_p\ge5\iff H_1\equiv0\pmod{p^4}\iff p^2\mid B_{p^3-p^2-2}\iff p^2\mid\beta\iff H_2\equiv0\pmod{p^3}\)。 |
| \(p^6\) 层判据 | 【已证】本报告综合与化简 | 对 \(p\ge7\)：\(c_p\ge6\iff 5H_1+3pH_2\equiv0\pmod{p^5}\)；等价地 \(c_p\ge6\iff B_{p^3-p^2-2}+\frac{14}{5}p^2B_{p-5}\equiv0\pmod{p^3}\)。同时 \(w_p\ge6\iff H_1+pH_2\equiv0\pmod{p^5}\)。 |
| 两个已知 Wolstenholme 素数 | 【已证/数值复核】 | \(p=16843,2124679\) 均 \(c_p=w_p=4\)；\(v_p(H_1)=3,\ v_p(B_{p^3-p^2-2})=1\)；不是 super-Wolstenholme，更不满足 \(c_p\ge6\)。 |
| 小素数扫描 | 【有限数值】 | \(5\le p\le25000\)：2760 个素数中仅 \(16843\) 为 \((c_p,w_p)=(4,4)\)，其余 2759 个均为 \((3,3)\)；无 \(c_p\ge6\)、无 \(w_p\ge5\)。 |
| \(p<10^{11}\) | 【已证】（依赖文献定理 + 直接计算） | Booker–Hathi–Mossinghoff–Trudgian 定理给出 \(p<10^{11}\) 只有 16843、2124679 两个 Wolstenholme 素数；加上本报告对二者的 \(c_p=4\) 复核，得所有素数 \(5\le p<10^{11}\) 均 \(c_p\in\{3,4\}\)，故 \(c_p<6\)。 |
| \(c_p\ge6\) 与 McIntosh | 【已证蕴涵】 | 令 \((\mathrm M)\)：无素数 \(p\) 使 \(w_p\ge5\)（McIntosh 猜想）；令 \((\mathrm H)\)：对所有 \(p\ge5\)，\(c_p<6\)。则 \((\mathrm M)\Rightarrow(\mathrm H)\)；且 \(c_p\ge6\Rightarrow w_p\ge5\)。\((\mathrm H)\) 是比 \((\mathrm M)\) 更弱的目标。 |
| 纯幂后果 | 【已证归约；条件性全称】 | 由 `th-primepower`：存在纯幂反例 \(p^a\ (a\ge2)\iff\) 存在 \(p\) 使 \(c_p\ge6\)，且此时 \(p^2\) 已是反例。故 \((\mathrm H)\) 等价于“纯幂情形无合数反例”；\((\mathrm M)\) 推出它，但二者均未无条件证明。 |
| 全称 \(c_p<6\) 与 \((0,0)\in D(p^5)\) | 【猜想/开放】 | 无已知 \(w_p\ge5\) 或 \(c_p\ge6\) 的素数；McIntosh 猜想、Boyd 猜想及 \((\mathrm H)\) 均开放。 |
| 理论障碍 | 【分析】 | \(p^5\)、\(p^6\) 条件涉及 Kummer 类 \(-2\) 的高阶提升和 Kummer 类 \(-4\) 的交叉关系；经典 Kummer 同余只给模 \(p\) 信息，不含模 \(p^2\)、模 \(p^3\) 信息。目前没有已知的无条件排除机制。 |

**核心公式（本报告最重要的新化简）**：对素数 \(p\ge7\)，记 \(H_j=H_{p-1}^{(j)}=\sum_{k=1}^{p-1}k^{-j}\)，则
\[
\boxed{\ c_p\ge6\iff 5H_1+3pH_2\equiv0\pmod{p^5}\ }
\]
\[
\boxed{\ c_p\ge6\iff B_{p^3-p^2-2}+\frac{14}{5}p^2B_{p-5}\equiv0\pmod{p^3}\ }
\]
而对应的 McIntosh 下一级条件为
\[
\boxed{\ w_p\ge6\iff H_1+pH_2\equiv0\pmod{p^5}
\iff B_{p^3-p^2-2}+\frac{6}{5}p^2B_{p-5}\equiv0\pmod{p^3}.\ }
\]
其中前两式也写作 \(5H_1+3pH_2\) 的 \(p^5\) 判据；它与第一轮 `th-wolstenholme` 的四项调和和判据、\(\alpha\) 判据和 Helou–Terjanian 的 Bernoulli 判据全部等价，证明见 §3.3–§3.4。**这些判据只把开放条件改写得更简单，并未证明它。**

**一句话总结**：\(p^6\) 级判据已经可以用两个有限调和和 \(H_1,H_2\) 精确表达；两个已知 Wolstenholme 素数、所有 \(p\le25000\) 的扫描以及文献的 \(p<10^{11}\) 范围都确认没有 \(c_p\ge6\) 的例子；但 \(c_p<6\) 对所有素数 \(p\) 的全称命题仍未证明，且被 McIntosh 猜想严格蕴含。没有找到反例，也没有证明 \((\mathrm H)\)。

---

## 1. 记号、目标与已知归约

### 1.1 目标

对素数 \(p\ge5\)，令
\[
Q:=Q_1=\binom{3p-1}{p-1}=\frac13\binom{3p}{p},\qquad
P:=P_1=\binom{2p-1}{p-1}=\frac12\binom{2p}{p}.
\]
则 \(p\nmid 3Q\)、\(p\nmid 2P\)，且
\[
c_p=v_p\!\left(\binom{3p}{p}-3\right)=v_p(Q-1),\qquad
w_p=v_p\!\left(\binom{2p-1}{p-1}-1\right)=v_p(P-1).
\]
（\(p=5\) 时 \(Q=1001\)、\(P=126\)，直接算得 \(c_5=w_5=3\)。）

本报告的下标约定：\(B_k\) 为 Bernoulli 数（\(B_1=-\frac12\)）；\(B_*=B_{p^3-p^2-2}\)；\(H_j=H_{p-1}^{(j)}\)；\(H(1,1)=H_{p-1}(1,1)=\sum_{1\le i<j\le p-1}\frac1{ij}\)。

### 1.2 为什么关注 \(c_p\ge6\)

第一轮 `th-primepower` 已严格证明：对 \(p\ge5\)，纯幂分支出现反例当且仅当 \(c_p\ge6\)；一旦成立，\(n=p^2\) 已经是反例（因 \(p^6\mid\binom{3p^2}{p^2}-3\)）。若 \(c_p<6\)，则所有 \(a\ge2\) 都有 \(v_p(\binom{3p^a}{p^a}-3)=c_p<6\le3a\)，均不是反例。因此本报告的目标可以等价表述为：

\[
\boxed{\text{纯幂情形无合数反例}\iff \forall\text{ 素数 }p\ge5,\ c_p<6.}
\]

记此命题为 \((\mathrm H)\)。它是主猜想在纯幂分支的精确剩余核心；本报告研究它的 \(p^5/p^6\) 算术内容和当前障碍。

### 1.3 已发表工具与第一轮结果的定位

本报告使用的已发表同余主要有：

1. **Glaisher 同余**（\(p\ge5\)）：
   \[
   H_1\equiv-\frac{p^2}{3}B_{p-3}\pmod{p^3},\qquad
   H_2\equiv\frac{2p}{3}B_{p-3}\pmod{p^2}.
   \tag{1.1}
   \]
2. **Tauraso 的同余**（\(p\ge7\)）：
   \[
   H_1\equiv-\frac p2H_2-\frac{p^2}{6}H_3\pmod{p^5},\qquad
   H_3\equiv6p^2\frac{B_{p-5}}{p-5}\pmod{p^3},\qquad
   H_4\equiv-4p\frac{B_{p-5}}{p-5}\pmod{p^2}.
   \tag{1.2}
   \]
   以及 \(H_1\equiv p^2\alpha+p^4\frac{B_{p-5}}{p-5}\pmod{p^5}\)，其中
   \[
   \alpha:=\frac{B_{3p-5}}{3p-5}-\frac{3B_{2p-4}}{2p-4}+\frac{3B_{p-3}}{p-3}.
   \tag{1.3}
   \]
3. **Helou–Terjanian 的 \(p^6\) 同余**（\(p\ge5\) 的通常形式，\(p\ge7\) 时使用分母可逆的写法）：
   \[
   \frac{\binom{np}{mp}}{\binom nm}
   \equiv1-mn(n-m)\left(\frac{p^3}{2}B_*-\frac{p^5}{6}B_{p-3}
   +\frac15(m^2-mn+n^2)p^5B_{p-5}\right)\pmod{p^6}.
   \tag{1.4}
   \]
   取 \((n,m)=(2,1),(3,1)\) 即得本报告 (3.1)、(3.2)。
4. **Aebi–Cairns Theorem 2**（\(p\ge7\)）：以下等价：
   \[
   \binom{2p-1}{p-1}\equiv1\pmod{p^5},\quad
   H_1\equiv0\pmod{p^4},\quad
   H_2\equiv0\pmod{p^3},\quad
   p^2\mid B_*.
   \tag{1.5}
   \]
5. **Kehila 的 \(p^6/p^7\) 展开**（\(p\ge11\)、\(t\in\mathbb N\)）：
   \[
   \binom{tp}{p}\equiv t+(-t^5+2t^4-t^2)pH_1
   +t^3(t-1)^2p^2H(1,1)\pmod{p^7},
   \tag{1.6a}
   \]
   \[
   \binom{tp}{p}\equiv t+(-t^5+2t^4-t^2)pH_1
   -\frac{t^3(t-1)^2}{2}p^2H_2\pmod{p^6},
   \tag{1.6b}
   \]
   \[
   \binom{tp}{p}\equiv t+t^2(t-1)pH_1\pmod{p^5}.
   \tag{1.6c}
   \]
   取 \(t=2,3\) 即 §3.2 的核心同余。
6. **Booker–Hathi–Mossinghoff–Trudgian**：小于 \(10^{11}\) 的 Wolstenholme 素数只有 \(16843,2124679\)。这是 §5.3 的文献输入。
7. **McIntosh 猜想**（1995）：不存在素数 \(p\ge5\) 使 \(w_p\ge5\)。由 (1.5) 等价于 \(p^4\nmid H_{p-1}\)，也等价于 \(p^2\nmid B_*\)。Kumar (2026) 的 Corollary 6.1(c) 用 \(D(p^5)\) 表述了同一等价：\((0,0)\in D(p^5)\iff H_1\equiv0\pmod{p^4}\)。

第一轮 `th-primepower`、`th-wolstenholme` 已建立 \(p^4/p^5/p^6\) 的 Bernoulli 与调和和形式；本报告的主要增量是：(a) 把 Kehila 的 \(t=2,3\) 特例系统用于 \(c_p,w_p\)，得到两项有限和判据；(b) 证明它与四项调和和、\(H_1\)、\(\alpha\)、Bernoulli 判据的等价；(c) 复核两个已知素数并扩展独立扫描到 \(25000\)；(d) 明确术语与理论障碍。

---

## 2. \(p^4\) 与 \(p^5\) 层：从 Wolstenholme 到 McIntosh

### 2.1 \(p^4\) 层（Wolstenholme 素数）【已证】

由 \(P=\prod_{k=1}^{p-1}(1+p/k)\)、\(Q=\prod_{k=1}^{p-1}(1+2p/k)\) 的对数展开及 Glaisher 同余 (1.1)，有
\[
P-1\equiv-\frac23p^3B_{p-3}\pmod{p^4},\qquad
Q-1\equiv-2p^3B_{p-3}\pmod{p^4}.
\tag{2.1}
\]
因此，对 \(p\ge5\)，
\[
c_p\ge4\iff w_p\ge4\iff p\mid B_{p-3}\iff p\text{ 是 Wolstenholme 素数}.
\tag{2.2}
\]
若 \(p\nmid B_{p-3}\)，则 \(c_p=w_p=3\)。已知的 Wolstenholme 素数只有 \(16843,2124679\)，且 Booker 等证明 \(p<10^{11}\) 没有其他。

### 2.2 \(p^5\) 层（McIntosh 条件）【已证】

从 Kehila 同余 (1.6c) 取 \(t=2,3\)，或等价地由 (1.4) 模 \(p^5\)，得到对 \(p\ge7\)
\[
\binom{2p}{p}\equiv2+4pH_1\pmod{p^5},\qquad
\binom{3p}{p}\equiv3+18pH_1\pmod{p^5}.
\tag{2.3}
\]
由于 \(2P=\binom{2p}{p}\)、\(3Q=\binom{3p}{p}\)，且 \(2,3,4,18\) 均为 \(p\)-进单位，故
\[
w_p\ge5\iff 4pH_1\equiv0\pmod{p^5}\iff H_1\equiv0\pmod{p^4},
\]
\[
c_p\ge5\iff 18pH_1\equiv0\pmod{p^5}\iff H_1\equiv0\pmod{p^4}.
\]
于是
\[
\boxed{\ c_p\ge5\iff w_p\ge5\iff H_1\equiv0\pmod{p^4}.\ }
\tag{2.4}
\]
结合 Aebi–Cairns Theorem 2 (1.5) 与 Helou–Terjanian 的形式，还得到
\[
c_p\ge5\iff w_p\ge5
\iff p^2\mid B_*
\iff p^2\mid\beta
\iff H_2\equiv0\pmod{p^3},
\tag{2.5}
\]
其中
\[
\beta:=\frac{2B_{p-3}}{p-3}-\frac{B_{2p-4}}{2p-4}.
\tag{2.6}
\]
（\(p\ge7\)；\(p=5,7\) 直接算得 \(c_p=w_p=3\)，不满足。）

**与 McIntosh 猜想的关系**。McIntosh 猜想即 \((\mathrm M)\)：对所有 \(p\ge5\)，\(w_p<5\)。由 (2.4)，
\[
(\mathrm M)\iff\forall p\ge7,\ c_p<5
\iff\forall p\ge7,\ p^4\nmid H_{p-1}
\iff\forall p\ge7,\ p^2\nmid B_*.
\tag{2.7}
\]
因此 \((\mathrm M)\) 恰好是“\(p^5\) 层永不命中”。而 \(p^6\) 层要求 \(c_p\ge6\)，比 \(c_p\ge5\) 更深一级。

**当 \(w_p\le4\) 时 \(c_p=w_p\)（\(p\ge7\)）**。由 Helou–Terjanian 同余 (3.1)–(3.2) 有
\[
Q\equiv P^3-\frac{24}{5}p^5B_{p-5}\pmod{p^6},
\tag{2.8}
\]
特别地 \(Q\equiv P^3\pmod{p^5}\)。若 \(w_p\le4\)，则 \(v_p(Q-P^3)\ge5>w_p\)，且
\(P^3-1=(P-1)(P^2+P+1)\)，其中 \(P^2+P+1\equiv3\not\equiv0\pmod p\)，故 \(v_p(P^3-1)=w_p\)，从而 \(c_p=w_p\)。这解释了为什么非 Wolstenholme 素数必 \(c_p=3\)，以及两个 Wolstenholme 素数（\(w_p=4\)）必 \(c_p=4\)。

**交叉核对**：`verify_unified.py` 对 \(7\le p\le300\) 的所有 59 个素数核对了 (2.2)、(2.4)、(2.5)（包括 \(p^2\mid\beta\)、\(p^2\mid B_*\)、\(H_2\equiv0\pmod{p^3}\)）及直接由 \(Q,P\) 定义的 \(c_4,c_5,w_4,w_5\)，0 失败；`verify_small.py` 也独立核对 Glaisher、Tauraso、Helou–Terjanian 的恒等式。

---

## 3. \(p^6\) 层：精确判据与文献对照

### 3.1 Helou–Terjanian 的 \(p^6\) 形式【已证】

在 (1.4) 中分别取 \((n,m)=(2,1)\)、\((3,1)\)，利用
\((n,m)=(2,1)\) 时 \(mn(n-m)=2\)、\(m^2-mn+n^2=3\)；
\((n,m)=(3,1)\) 时 \(mn(n-m)=6\)、\(m^2-mn+n^2=7\)，得到对 \(p\ge7\)：
\[
P-1\equiv-p^3B_*+\frac{p^5}{3}B_{p-3}-\frac65p^5B_{p-5}\pmod{p^6},
\tag{3.1}
\]
\[
Q-1\equiv-3p^3B_*+p^5B_{p-3}-\frac{42}{5}p^5B_{p-5}\pmod{p^6}.
\tag{3.2}
\]
这里 \(B_*=B_{p^3-p^2-2}\)。由 \(2P=\binom{2p}{p}\)、\(3Q=\binom{3p}{p}\)，可写回二项式形式：
\[
\binom{2p-1}{p-1}-1\equiv-p^3B_*+\frac{p^5}{3}B_{p-3}-\frac65p^5B_{p-5}\pmod{p^6},
\tag{3.3}
\]
\[
\binom{3p-1}{p-1}-1\equiv-3p^3B_*+p^5B_{p-3}-\frac{42}{5}p^5B_{p-5}\pmod{p^6}.
\tag{3.4}
\]
这就是第一轮 `th-wolstenholme` 使用的基本形式。

当 \(w_p\ge5\) 时，由 (1.5) 有 \(B_*=p^2c\)（\(c\in\mathbb Z_p\)）；又 \(w_p\ge5\Rightarrow w_p\ge4\Rightarrow p\mid B_{p-3}\)。于是 (3.1)、(3.2) 化为
\[
P-1\equiv p^5\left(-c-\frac65B_{p-5}\right)\pmod{p^6},\qquad
Q-1\equiv p^5\left(-3c-\frac{42}{5}B_{p-5}\right)\pmod{p^6}.
\tag{3.5}
\]
因此，在 \(w_p\ge5\) 的前提下：
\[
w_p\ge6\iff 5c+6B_{p-5}\equiv0\pmod p,\qquad
c_p\ge6\iff 5c+14B_{p-5}\equiv0\pmod p.
\tag{3.6}
\]
进一步，去掉“先假设 \(w_p\ge5\)”的表述可得统一的 Bernoulli 判据：
\[
\boxed{\ c_p\ge6\iff B_*+\frac{14}{5}p^2B_{p-5}\equiv0\pmod{p^3},\ }
\tag{3.7}
\]
\[
\boxed{\ w_p\ge6\iff B_*+\frac{6}{5}p^2B_{p-5}\equiv0\pmod{p^3}.\ }
\tag{3.8}
\]
**理由**：若 \(w_p<5\)，则 \(v_p(B_*)\le1\)，故 (3.7)、(3.8) 左端均有赋值 \(1<3\)，不成立；同时 \(w_p<5\Rightarrow c_p<5<6\)，右边也不成立。若 \(w_p\ge5\)，则 \(B_*=p^2c\)，两端分别等价于 \(5c+14B_{p-5}\equiv0\) 与 \(5c+6B_{p-5}\equiv0\pmod p\)。故 (3.7)、(3.8) 无条件成立（\(p\ge7\)；\(p=5\) 直接验证）。

### 3.2 Kehila 的 \(p^6\) 两项和形式【已证】

Kehila (INTEGERS 26 (2026), A32, Theorem 10) 对 \(p\ge11\)、\(t\in\mathbb N\) 给出 (1.6a)–(1.6c)。其中 (1.6b) 的证明用到
\(H(1,1)=\frac12(H_1^2-H_2)\)，以及 \(v_p(H_1)\ge2\)、\(v_p(H_2)\ge1\)，从而
\(p^2H_1^2\equiv0\pmod{p^6}\) 可弃去，得到
\[
\binom{tp}{p}\equiv t+(-t^5+2t^4-t^2)pH_1-\frac{t^3(t-1)^2}{2}p^2H_2\pmod{p^6}.
\tag{3.9}
\]
取 \(t=2,3\)：
\[
\binom{2p}{p}\equiv2-4pH_1-4p^2H_2\pmod{p^6},
\tag{3.10}
\]
\[
\binom{3p}{p}\equiv3-90pH_1-54p^2H_2\pmod{p^6}.
\tag{3.11}
\]
因为 \(2P=\binom{2p}{p}\)、\(3Q=\binom{3p}{p}\)，且 \(p\ge11\) 时 \(2,3,4,18\) 均为单位：
\[
w_p\ge6\iff \binom{2p}{p}\equiv2\pmod{p^6}
\iff 4p(H_1+pH_2)\equiv0\pmod{p^6}
\iff H_1+pH_2\equiv0\pmod{p^5},
\tag{3.12}
\]
\[
c_p\ge6\iff \binom{3p}{p}\equiv3\pmod{p^6}
\iff 18p(5H_1+3pH_2)\equiv0\pmod{p^6}
\iff 5H_1+3pH_2\equiv0\pmod{p^5}.
\tag{3.13}
\]
即
\[
\boxed{\ w_p\ge6\iff H_1+pH_2\equiv0\pmod{p^5},\qquad
c_p\ge6\iff 5H_1+3pH_2\equiv0\pmod{p^5}.\ }
\tag{3.14}
\]
**适用条件**：Kehila 原文的定理陈述要求 \(p\ge11\)。本报告对 \(p=7\) 直接精确验证了 (3.10)、(3.11) 及 (3.14)（见 `verify_simple_small.log`、`verify_unified_300.log`）；\(p=5\) 单独直接算得 \(c_5=w_5=3\)。因此下文把 (3.14) 作为 \(p\ge7\) 的判据使用，其中 \(p=7\) 是有限的单独核对，\(p\ge11\) 由 Kehila 定理保证。对 \(p=7\)，直接计算得 \(H_1\equiv10927\)、\(H_2\equiv2023\pmod{7^5}\)，从而
\(5H_1+3pH_2\equiv13083\not\equiv0\)、\(H_1+pH_2\equiv8281\not\equiv0\pmod{7^5}\)，与 \(c_7=w_7=3\) 一致。

**为什么 \(p^6\) 只出现 \(H_1,H_2\)**：在 Kehila 的 \(p^6\) 展开中，\(H(1,1)\) 项已由 \(\frac12(H_1^2-H_2)\) 替代；由于 \(H_1\equiv0\pmod{p^2}\)，\(H_1^2\) 在乘 \(p^2\) 后是 \(p^6\) 的倍数，故只剩 \(H_2\)。这也是 (3.14) 比四项调和和判据更简洁的结构性原因。

### 3.3 与四项调和和、\(H_1\)、\(\alpha\) 判据的等价【已证】

第一轮 `th-wolstenholme` 给出的判据为（\(p\ge7\)）：
\[
c_p\ge6
\iff H_1+6p^4\frac{B_{p-5}}{p-5}\equiv0\pmod{p^5}
\tag{3.15}
\]
\[
\iff \alpha+7p^2\frac{B_{p-5}}{p-5}\equiv0\pmod{p^3}
\tag{3.16}
\]
\[
\iff 6H_1-6pH_2+8p^2H_3-12p^3H_4\equiv0\pmod{p^5}.
\tag{3.17}
\]
下面证明它们与两项判据 (3.13) 等价。记
\[
S:=5H_1+3pH_2,\qquad
T:=6H_1-6pH_2+8p^2H_3-12p^3H_4,\qquad
U:=H_1+6p^4\frac{B_{p-5}}{p-5}.
\]
由 Tauraso 关系 (1.2)：
\[
H_1\equiv-\frac p2H_2-\frac{p^2}{6}H_3\pmod{p^5},
\]
\[
H_3\equiv6p^2\frac{B_{p-5}}{p-5}\pmod{p^3}
\Longrightarrow\ p^2H_3\equiv6p^4\frac{B_{p-5}}{p-5}\pmod{p^5},
\]
\[
H_4\equiv-4p\frac{B_{p-5}}{p-5}\pmod{p^2}
\Longrightarrow\ p^3H_4\equiv-4p^4\frac{B_{p-5}}{p-5}\pmod{p^5}.
\]
于是模 \(p^5\)：
\[
S\equiv5\left(-\frac p2H_2-\frac{p^2}{6}H_3\right)+3pH_2
\equiv\frac p2H_2-\frac{5p^2}{6}H_3
\equiv\frac p2\left(H_2-10p^3\frac{B_{p-5}}{p-5}\right),
\tag{3.18}
\]
\[
\begin{aligned}
T&\equiv -9pH_2+7p^2H_3-12p^3H_4\\
&\equiv -9pH_2+42p^4\frac{B_{p-5}}{p-5}+48p^4\frac{B_{p-5}}{p-5}\\
&=-9p\left(H_2-10p^3\frac{B_{p-5}}{p-5}\right),
\end{aligned}
\tag{3.19}
\]
\[
U\equiv -\frac p2H_2-\frac{p^2}{6}H_3+6p^4\frac{B_{p-5}}{p-5}
\equiv-\frac p2H_2+5p^4\frac{B_{p-5}}{p-5}
=-\frac p2\left(H_2-10p^3\frac{B_{p-5}}{p-5}\right).
\tag{3.20}
\]
三个式子的括号内都是
\[
H_2-10p^3\frac{B_{p-5}}{p-5}\pmod{p^4}\quad(\text{乘以 }p\text{ 后模 }p^5).
\]
由于 \(p/2\)、\(-9p\) 的赋值为 1，\(S\equiv0\pmod{p^5}\)、\(T\equiv0\pmod{p^5}\)、\(U\equiv0\pmod{p^5}\) 都等价于
\[
H_2\equiv10p^3\frac{B_{p-5}}{p-5}\pmod{p^4}.
\tag{3.21}
\]
故 (3.13)、(3.17)、(3.15) 等价。再由 Tauraso \(H_1\equiv p^2\alpha+p^4B_{p-5}/(p-5)\pmod{p^5}\)，代入 (3.15)：
\[
p^2\alpha+p^4\frac{B_{p-5}}{p-5}+6p^4\frac{B_{p-5}}{p-5}
=p^2\left(\alpha+7p^2\frac{B_{p-5}}{p-5}\right)\equiv0\pmod{p^5},
\]
即 (3.16)。所有等价关系均在 \(p\ge7\) 下成立（\(p=7\) 的各项分母 \(p-5=2\) 为单位）；`verify_unified_300.log` 对 \(7\le p\le300\) 逐项核对了这些判据的等价性，0 失败。

**结论（已证）**：对 \(p\ge7\)，以下全部等价：
\[
\begin{aligned}
c_p\ge6
&\iff 5H_1+3pH_2\equiv0\pmod{p^5}\\
&\iff 6H_1-6pH_2+8p^2H_3-12p^3H_4\equiv0\pmod{p^5}\\
&\iff H_1+6p^4\frac{B_{p-5}}{p-5}\equiv0\pmod{p^5}\\
&\iff \alpha+7p^2\frac{B_{p-5}}{p-5}\equiv0\pmod{p^3}\\
&\iff B_*+\frac{14}{5}p^2B_{p-5}\equiv0\pmod{p^3}.
\end{aligned}
\tag{3.22}
\]
其中第一种是“两项有限调和和”判据，第二种是“四项有限调和和”判据，第三/四种是 Tauraso–Helou–Terjanian 判据，第五种是 Bernoulli 判据。它们都只是同一个开放条件的精确改写。

### 3.4 有限和与多重调和和形式（\(p^7\) 补充）【已证/数值】

若希望保留“有限多重调和和”，Kehila 的 (1.6a) 给出（\(p\ge11\)）：
\[
\binom{tp}{p}\equiv t+(-t^5+2t^4-t^2)pH_1+t^3(t-1)^2p^2H(1,1)\pmod{p^7}.
\tag{3.23}
\]
取 \(t=3\) 时，系数为 \(-90\)、\(+108\)；取 \(t=2\) 时为 \(-4\)、\(+8\)：
\[
\binom{3p}{p}\equiv3-90pH_1+108p^2H(1,1)\pmod{p^7},\tag{3.24}
\]
\[
\binom{2p}{p}\equiv2-4pH_1+8p^2H(1,1)\pmod{p^7}.\tag{3.25}
\]
但 \(p^6\) 判据只需要 \(H_2\)，因为 \(H(1,1)=\frac12(H_1^2-H_2)\) 且 \(p^2H_1^2\equiv0\pmod{p^6}\)。这份 \(p^7\) 形式可用来复核 \(H(1,1)\) 与 \(H_2\) 的关系，但不改变 \(p^6\) 的难度。

`verify_h11_p7.py` 对 \(p=11,13,17,19,23,29,31,37,41,43,47\) 核对了 (3.23) 的 \(t=2,3\)，全部通过；\(p=7\) 不满足 (3.23)（脚本明确标出“outside theorem range”），符合 Kehila 定理 \(p\ge11\) 的限制。`verify_simple_small.log` 则对 \(7\le p\le300\) 核对了 \(p^6\) 版本 (3.10)、(3.11) 及两项判据，全部通过（\(p=7\) 包含在内，作为有限验证）。

另外，若要求纯“整数幂和”表述，可将 \(k^{-j}\equiv k^{\varphi(p^m)-j}\pmod{p^m}\) 代入 \(H_j\)，再用 Faulhaber 公式换成 \(\sum_{k=1}^{p-1}k^r\)；这正给出上述 Bernoulli 判据。本报告的“有限和”判据即指这些有限调和和/多重调和和。

### 3.5 \(p=5,7\) 与适用边界【已证】

- \(p=5\)：
  \[
  \binom{15}{5}=3003=3+3000,\quad 3000=2^3\cdot3\cdot5^3,\quad c_5=3;
  \]
  \[
  P=126,\quad P-1=125=5^3,\quad w_5=3.
  \]
  \(p^5\)、\(p^6\) 判据不适用（Kehila 要求 \(p\ge11\)，Tauraso 要求 \(p\ge7\)；Helou–Terjanian 的 \(B_{p-5}/(p-5)\) 在 \(p=5\) 时分母为 0）。
- \(p=7\)：
  \[
  \binom{21}{7}=116280,\quad \binom{21}{7}-3=116277=3\cdot7^3\cdot113,\quad c_7=3;
  \]
  \[
  P=\binom{13}{6}=1716,\quad P-1=1715=5\cdot7^3,\quad w_7=3.
  \]
  直接模 \(7^6\) 计算确认 (3.10)、(3.11)、(3.14) 成立；由于 \(7\) 不是 16843 或 2124679，结论不影响全局。

因此本报告的精确判据对 \(p\ge7\) 使用（其中 \(p=7\) 由直接有限计算覆盖，\(p\ge11\) 由 Kehila 定理覆盖），\(p=5\) 单独列值。

---

## 4. 两个已知 Wolstenholme 素数的精确复核【已证/有限数值】

### 4.1 精确数据

`verify_wp.py` 对 \(p=16843\) 与 \(p=2124679\) 用一次遍历同时计算 \(Q,P\bmod p^6\) 和 \(H_j\bmod p^5\)，再用幂和/Faulhaber 计算 \(B_{p-3},B_{2p-4},B_{p-5},B_*\) 的相应残数，并逐项检验 (3.1)、(3.2)、Glaisher、\(Q\equiv P^3\pmod{p^5}\)、\(Q\equiv P^3-\frac{24}{5}p^5B_{p-5}\pmod{p^6}\)、Tauraso \(H_1\) 恒等式、以及 \(p^4,p^5,p^6\) 的全部判据。`verify_wp_16843.log`、`verify_wp_2124679.log` 均显示 `all checks ok = True`；`verify_simple.py` 另行核对了 Kehila 的 \(t=2,3\) 同余与两项判据（`verify_simple_recheck.log`，二者均通过）。

| 量（模相应 \(p^k\)） | \(p=16843\) | \(p=2124679\) |
|---|---:|---:|
| \(v_p(Q-1)=c_p\) | \(4\) | \(4\) |
| \((Q-1)/p^4\bmod p\) | \(9969\) | \(623764\) |
| \(\left(\binom{3p}{p}-3\right)/p^4\bmod p\) | \(13064\) | \(1871292\) |
| \(v_p(P-1)=w_p\) | \(4\) | \(4\) |
| \((P-1)/p^4\bmod p\) | \(3323\) | \(1624374\) |
| \(v_p(H_1)\) | \(3\) | \(3\) |
| \(H_1/p^3\bmod p\) | \(10083\) | \(812187\) |
| \(v_p(H_2)\) | \(2\) | \(2\) |
| \(H_2/p^2\bmod p\) | \(13520\) | \(500305\) |
| \(v_p(B_{p-3})\) | \(1\) | \(1\) |
| \(B_{p-3}/p\bmod p\) | \(7786\) | \(1390423\) |
| \(v_p(B_{2p-4})\) | \(1\) | \(1\) |
| \(B_{2p-4}/p\bmod p\) | \(16180\) | \(1290732\) |
| \(B_{p-5}\bmod p\) | \(14624\) | \(534091\) |
| \(v_p(B_*)\) | \(1\) | \(1\) |
| \(B_*/p\bmod p\) | \(13520\) | \(500305\) |
| \(v_p(\alpha)=v_p(\beta)\) | \(1\) | \(1\) |
| \(\alpha/p\bmod p=\beta/p\bmod p\) | \(10083\) | \(812187\) |
| \(v_p(5H_1+3pH_2)\) | \(3\) | \(3\) |
| \((5H_1+3pH_2)/p^3\bmod p\) | \(6760\) | \(1312492\) |
| \(v_p(H_1+pH_2)\) | \(3\) | \(3\) |
| \((H_1+pH_2)/p^3\bmod p\) | \(6760\) | \(1312492\) |

完整的模 \(p^6\) 残数（\(Q,P\)）和模 \(p^3\) 的 \(B_*\) 残数见日志：

- \(p=16843\)：\(Q\equiv322054100765481498593761\)，\(P\equiv13559262786714963295602253\pmod{p^6}\)；\(B_*\equiv4607015210471\pmod{p^3}\)。
- \(p=2124679\)：\(Q\equiv85242929397271371327779042918717669530\)，\(P\equiv28616684087709270689650326878369160770\pmod{p^6}\)；\(B_*\equiv1796261570499365323\pmod{p^3}\)。

### 4.2 复核要点

1. 两者均 \(c_p=w_p=4\)，即 \(p^4\parallel Q-1\)、\(p^4\parallel P-1\)，而 \(p^5\nmid Q-1\)、\(p^6\nmid Q-1\)。两个已知 Wolstenholme 素数都不是 super-Wolstenholme 素数（按 \(w_p\ge5\) 的定义），更不满足 \(c_p\ge6\)。
2. \(v_p(B_*)=1\) 表明 \(p^2\nmid B_*\)，即 \(w_p<5\)，与 (2.7) 的 McIntosh 判定一致；因此 \(w_p\)（以及 \(c_p\)）甚至没有达到 \(5\)。
3. 关键恒等式（Glaisher、Tauraso、Helou–Terjanian、\(Q\equiv P^3\pmod{p^5}\)、Kehila \(t=2,3\)）均通过；两素数处的单位值 \(13064,1871292\) 与第一轮及公开记录一致。
4. 方法上：直接乘积/调和和一次遍历使用精确整数模运算（Python 大整数，无浮点）；`verify_wp.py` 对 \(p=2124679\) 的完整运行约 \(3\)–\(4\) 分钟（其中幂和/Bernoulli 部分约 \(2\) 分钟），`verify_simple.py` 的快速复核约 \(16\) 秒；所有输出见日志。

**结论【已证】**：\(16843\)、\(2124679\) 的 \(c_p=w_p=4\)，二者及其素数幂 \(p^a\ (a\ge2)\) 均不是主猜想反例。

---

## 5. 小素数扫描与有限范围结论

### 5.1 \(p\le300\)：全判据统一核对【有限数值】

`verify_unified.py 300` 对 \(7\le p\le300\) 的 59 个素数逐项核对：

- Kehila (3.10)、(3.11) 模 \(p^6\) 及 (1.6c) 模 \(p^5\)；
- \(Q,P\) 对数展开（\(H_1,\ldots,H_4\)）；
- Tauraso \(H_1\) 恒等式 (1.2)；
- Helou–Terjanian 的 \(Q,P\) 公式 (3.1)、(3.2)；
- (3.22) 的全部 \(c_p\ge6\) 判据以及 (3.8) 的 \(w_p\ge6\) 判据；
- (2.2)、(2.4)、(2.5) 的 \(p^4,p^5\) 判据。

结果：`Failures: 0`；59 个素数全部 \(c_p=w_p=3\)，无 \(c_p\ge4\)、无 \(c_p\ge5\)、无 \(c_p\ge6\)、无 \(w_p\ge6\)。`verify_simple_small.log` 的独立脚本也得到 59 个素数 0 失败。\(p=5\) 单独 \(c_5=w_5=3\)。详见 `verify_unified_300.log`、`small_primes_table.tsv`。

### 5.2 \(5\le p\le25000\)：直接扫描【有限数值】

`scan_cp.py 25000` 直接由乘积定义计算 \(Q,P\bmod p^6\)，对 \(5\le p\le25000\) 的 2760 个素数扫描 \(c_p,w_p\)（截断到 6）：

- 计数：\((c_p,w_p)=(3,3)\) 有 2759 个；\((4,4)\) 有 1 个，即 \(p=16843\)；
- \(c_p\ge4\) 或 \(w_p\ge4\) 的素数列表：\([16843]\)；
- `any c_p>=6? False`；`any w_p>=5? False`；
- 运行时间约 231 秒，日志 `scan_cp_25000.log`。

这与 `scan_cp_10000.log`（\(5\le p\le10000\)，1227 个素数全部 \((3,3)\)）和第一轮 `th-wolstenholme` 的 \(p\le30000\) 扫描（仅 16843 为 Wolstenholme）一致。**注意**：这只是有限范围计算；不能把“未发现”写成“对所有素数不存在”。

### 5.3 \(p<10^{11}\) 的无条件范围【已证（依赖文献定理 + 直接计算）】

由 Booker–Hathi–Mossinghoff–Trudgian 的 Theorem 1.1：小于 \(10^{11}\) 的 Wolstenholme 素数只有 \(16843\) 与 \(2124679\)。于是：

- 若素数 \(5\le p<10^{11}\) 不是这两个，则 \(p\nmid B_{p-3}\)，由 (2.2) \(c_p=w_p=3\)；
- 对 \(p=16843,2124679\)，由 §4 的直接计算 \(c_p=w_p=4\)；
- 故对所有素数 \(5\le p<10^{11}\)，
  \[
  c_p=w_p\in\{3,4\},\qquad c_p<6.
  \tag{5.1}
  \]

因此 \((\mathrm H)\) 在范围 \(p<10^{11}\) 内成立；结合 `th-primepower` 的归约，对所有素数 \(p<10^{11}\) 和所有 \(a\ge2\)，\(p^a\) 都不是主猜想反例（\(p=2,3\) 由第一轮 Lean/初等证明覆盖）。这是无条件有限范围结论，**不是**对一切素数的证明。

---

## 6. \(c_p\ge6\)、McIntosh 猜想与 \((\mathrm H)\) 的逻辑关系

### 6.1 定义汇总

- **Wolstenholme 素数**：\(w_p\ge4\iff p\mid B_{p-3}\)。
- **super-Wolstenholme 条件（本报告简称）**：\(w_p\ge5\iff C(2p-1,p-1)\equiv1\pmod{p^5}\iff p^4\mid H_{p-1}\iff p^2\mid B_*\)。等价性见 (1.5)。
- **McIntosh 猜想 \((\mathrm M)\)**：不存在 \(p\) 使 \(w_p\ge5\)。
- **\((\mathrm H)\)**：对所有素数 \(p\ge5\)，\(c_p<6\)。
- **\(p^5\) 命中**：\(c_p\ge5\)；由 (2.4) 等价于 \(w_p\ge5\)。
- **\(p^6\) 命中**：\(c_p\ge6\)。

### 6.2 蕴涵关系【已证】

\[
\boxed{(\mathrm M)\ \Longrightarrow\ (\mathrm H)\ \Longleftrightarrow\ \text{纯幂情形无合数反例}.}
\]

证明：若 \((\mathrm M)\) 成立，则对任意 \(p\ge5\)，\(w_p\le4\)；若 \(p\ge7\)，由 §2.2 有 \(c_p=w_p\le4<6\)；\(p=5\) 直接 \(c_5=3\)。故 \((\mathrm H)\)。反之，若 \((\mathrm H)\) 失败，即存在 \(p\) 使 \(c_p\ge6\)，则由 (2.4) \(c_p\ge5\iff w_p\ge5\)，故 \(w_p\ge5\)，\((\mathrm M)\) 失败。因此
\[
c_p\ge6\Longrightarrow w_p\ge5.
\tag{6.1}
\]
再用 `th-primepower` 的等价性：存在 \(a\ge2\) 使 \(p^{3a}\mid\binom{3p^a}{p^a}-3\) 当且仅当 \(c_p\ge6\)，且此时 \(p^2\) 是反例。故 \((\mathrm H)\) 与“纯幂情形无合数反例”等价。

**\((\mathrm H)\) 严格弱于 \((\mathrm M)\)（按条件内容）**：\((\mathrm H)\) 不禁止 \(w_p\ge5\)，只要 \(c_p=5\)。事实上由 (2.4)，每个 \(w_p\ge5\) 的素数都有 \(c_p\ge5\)；它可能满足 \(c_p=5\)（此时 \((\mathrm M)\) 失败但 \((\mathrm H)\) 仍成立），也可能满足 \(c_p\ge6\)（此时两者都失败）。由 §3.1 可进一步区分：若 \(w_p=5\)，则 \(c_p\ge6\) 由额外同余 \(5c+14B_{p-5}\equiv0\pmod p\) 决定；若此同余不成立，\(c_p=5\)。因此 \((\mathrm H)\) 只排除“super-Wolstenholme 素数中恰好还满足额外同余”的子集，它是一个比 McIntosh 猜想更弱的开放目标。

**注意**：这并不表示 \((\mathrm H)\) 容易。它仍要求排除所有 \(c_p\ge6\)，包括所有 \(w_p\ge6\) 及一部分 \(w_p=5\) 的素数；目前连 \(w_p\ge5\) 是否存在都不知道。

### 6.3 联合条件与边界情形【已证】

在 \(w_p\ge5\) 的前提下写 \(B_*=p^2c\)，由 (3.6)：

| 条件 | 等价于（模 \(p\)） |
|---|---|
| \(w_p\ge6\) | \(5c+6B_{p-5}\equiv0\) |
| \(c_p\ge6\) | \(5c+14B_{p-5}\equiv0\) |
| 二者同时成立 | \(B_{p-5}\equiv0\) 且 \(c\equiv0\)（即 \(p\mid B_{p-5}\) 且 \(p^3\mid B_*\)） |

证明：两式相减得 \(8B_{p-5}\equiv0\)；因 \(p\ge7\)，\(8\) 是单位，故 \(p\mid B_{p-5}\)；代回得 \(5c\equiv0\)，故 \(c\equiv0\)。反之显然。于是：

\[
(c_p\ge6\ \text{且}\ w_p\ge6)\iff (w_p\ge6\ \text{且}\ p\mid B_{p-5})
\iff (c_p\ge6\ \text{且}\ p\mid B_{p-5}).
\tag{6.2}
\]

等价地：

- 若 \(w_p\ge6\) 且 \(p\nmid B_{p-5}\)，则 \(c_p=5\)（不是 6）；
- 若 \(c_p\ge6\) 且 \(w_p=5\)，则必有 \(p\nmid B_{p-5}\)；
- 若 \(c_p\ge6\) 且 \(p\mid B_{p-5}\)，则自动 \(w_p\ge6\)（且 \(B_*\equiv0\pmod{p^3}\)）。

这说明 \(c_p\ge6\) 与 \(w_p\ge6\) 不是同一个条件；\(c_p\ge6\) 只强迫 \(w_p\ge5\)，并不强迫 \(w_p\ge6\)。

### 6.4 启发式与猜想【明确标注：非定理】

把 Bernoulli 残数视为随机，粗略概率模型为：

- \(p\mid B_{p-3}\) 约 \(1/p\)；
- 在 Wolstenholme 条件下，\(p^2\mid B_*\) 约 \(1/p\)（即 \(w_p\ge5\) 的无条件概率约 \(1/p^2\)）；
- 给定 \(w_p\ge5\)，额外条件 \(5c+14B_{p-5}\equiv0\pmod p\) 约 \(1/p\)。

因此 \(c_p\ge6\) 的启发式概率约 \(1/p^3\)，且 \(\sum_p 1/p^3=P(3)\approx0.1748\)（素数 zeta 值）。这只说明“在随机模型下预期极少甚至没有”，**不是证明**；实际存在性仍完全开放。已知两个 Wolstenholme 素数的数据点也符合“没有 \(w_p\ge5\)”的预期，但两个点不能构成统计证据。

**猜想/开放**：

- 不存在 \(w_p\ge5\)（McIntosh）；
- 不存在 \(c_p\ge6\)（\((\mathrm H)\)，更弱）；
- 是否存在无穷多个 Wolstenholme 素数；
- 是否存在 \(p^6\mid\binom{3p}{p}-3\)（即本报告核心问题）；目前无已知例子。

---

## 7. 术语警告：super-Wolstenholme 与“order 2”

这一节专门澄清本轮文献检索中发现的术语风险。**不要把“阶（order）”与 \(p\)-进赋值 \(v_p\) 混用。**

### 7.1 “super-Wolstenholme prime”不是统一标准术语

在经典文献中，通常只定义“Wolstenholme prime”为 \(w_p\ge4\)（等价于 \(p\mid B_{p-3}\)）。McIntosh (1995) 猜想不存在 \(p\) 使 \(C(2p-1,p-1)\equiv1\pmod{p^5}\)，即不存在 \(w_p\ge5\) 的素数；Aebi–Cairns (2015) 的 Theorem 2 把这些条件列为等价。英文文献中并未普遍使用“super-Wolstenholme prime”这一名称（本报告检索中未见作为标准定义的广泛使用）。本报告只在**明确说明**“\(w_p\ge5\)”的意义下使用该简称；正式表述时建议直接写
\[
w_p\ge5\quad\text{或}\quad p^2\mid B_{p^3-p^2-2}\quad\text{或}\quad p^4\mid H_{p-1}.
\]

### 7.2 “order 2”的标准用法（Aebi–Morley 2013）与本报告无关

Aebi 在 *Wolstenholme and Morley, primes and pseudoprimes*（arXiv:1306.2005）中定义：对奇合数 \(n\)，若
\[
\binom{2n-1}{n-1}\equiv1\pmod{n^k},
\]
则称 \(n\) 为 **Wolstenholme pseudoprime of order \(k\)**（\(k=1,2,3\)）。这里的“order”是模 \(n^k\) 的指数 \(k\)，不是 \(v_p\) 的阶数，也不是“Bernoulli 数被 \(p\) 的几次方整除”。该文证明：
\[
p^2\text{ 是 Wolstenholme 伪素数 of order 2}
\iff p\text{ 是通常的 Wolstenholme 素数}
\iff w_p\ge4.
\tag{7.1}
\]
因为对 \(n=p^2\)，\(k=2\) 给出的是模 \((p^2)^2=p^4\) 的同余，恰好是通常 Wolstenholme 素数的模 \(p^4\) 条件。也就是说：

- “order 2”对应 \(w_p\ge4\)（普通 Wolstenholme），**不是** \(w_p\ge5\)；
- 它更不表示 \(p^2\mid B_{p-3}\)（后者按本报告记号是 \(w_p\ge5\)，是另一个 \(p\)-进层级）；
- “\(p^2\) 是 order-2 伪素数”与“\(p\) 是 super-Wolstenholme 素数”是两件不同的事，不能混为一谈。

### 7.3 建议的精确写法

| 说法 | 精确含义 | 备注 |
|---|---|---|
| Wolstenholme prime | \(w_p\ge4\)，即 \(p\mid B_{p-3}\) | 标准 |
| super-Wolstenholme（本报告简称） | \(w_p\ge5\)，即 \(p^2\mid B_{p^3-p^2-2}\) | 非标准名称；使用前须定义 |
| Wolstenholme pseudoprime of order \(k\) | 合数 \(n\)，\(\binom{2n-1}{n-1}\equiv1\pmod{n^k}\) | Aebi–Morley 定义；\(n=p^2,k=2\iff w_p\ge4\) |
| “Wolstenholme prime of order 2” | 非标准、歧义 | 不建议使用；应写成 \(p^2\mid B_{p-3}\) 或 \(w_p\ge5\)，并说明是哪一个 |
| \(c_p\ge6\) | \(\binom{3p}{p}\equiv3\pmod{p^6}\) | 与 \(w_p\ge6\) 不同；只蕴含 \(w_p\ge5\) |

因此，本报告一律使用显式符号 \(c_p,w_p\) 与 \(p^k\mid\cdots\)；遇到“order 2”时，按 Aebi–Morley 的伪素数阶理解，避免与 \(p^2\mid B_{p-3}\) 混淆。

---

## 8. 理论障碍分析：为什么现有工具停在 \(p^6\)

### 8.1 问题的算术核心

由 (3.22)，\(c_p\ge6\) 要求同时满足：
\[
p\mid B_{p-3}\quad(\text{Wolstenholme}),\qquad
p^2\mid B_{p^3-p^2-2}\quad(\text{McIntosh 级}),\qquad
5c+14B_{p-5}\equiv0\pmod p
\tag{8.1}
\]
（\(B_*=p^2c\)）。第一项是“\(p\) 是 Wolstenholme 素数”；第二项是“再高一阶的 \(p\)-进整除”；第三项跨到 \(B_{p-5}\)。目前三项都没有已知的无条件排除机制。

### 8.2 Kummer 类结构：经典同余只到模 \(p\)

Kummer 同余说：若 \(n\equiv m\pmod{(p-1)p^{r-1}}\) 且 \(p-1\nmid n,m\)，则
\[
\frac{B_n}{n}\equiv\frac{B_m}{m}\pmod{p^r}.
\]
考虑本报告出现的指标：
\[
n_*=p^3-p^2-2,\quad n_2=2p-4,\quad n_3=3p-5,\quad n_0=p-3,\quad n_4=p-5.
\]
模 \(p-1\)：
\[
n_*\equiv n_2\equiv n_3\equiv n_0\equiv-2\pmod{p-1},\qquad
n_4\equiv-4\pmod{p-1}.
\]
所以 \(B_*,B_{2p-4},B_{3p-5},B_{p-3}\) 属于同一个 Kummer 类（类 \(-2\)）；\(B_{p-5}\) 属于另一个类（类 \(-4\)）。更精确地：
\[
\begin{aligned}
n_*-n_0&=(p-1)^2(p+1)=p^3-p^2-p+1,\\
n_*-n_2&=(p-1)(p^2-2)=p^3-p^2-2p+2,\\
n_*-n_3&=(p-1)(p^2-3)=p^3-p^2-3p+3.
\end{aligned}
\]
这些差都被 \(p-1\) 整除，但**都不被 \(p(p-1)\) 整除**（因为 \(p\nmid p+1,p^2-2,p^2-3\)，对 \(p\ge7\)）。因此 Kummer 同余只能给出（注意 \(B_n/n\) 中的指标因子，模 \(p\) 不是简单相等）：
\[
B_*\equiv\frac23B_{p-3},\qquad
B_{2p-4}\equiv\frac43B_{p-3},\qquad
B_{3p-5}\equiv\frac53B_{p-3}\pmod p,
\]
其中 \(2/3,4/3,5/3\) 都是模 \(p\) 单位。特别地，它们模 \(p\) 同时为零当且仅当 \(p\mid B_{p-3}\)，但 Kummer 同余**不能**给出 \(B_*\equiv B_{p-3}\pmod{p^2}\) 或更高。这正是为什么从 Glaisher 的 \(B_{p-3}\bmod p\)（\(p^4\) 层）到 \(B_*\bmod p^2\)（\(p^5\) 层）已经是一次真正的提升，不能用经典 Kummer 同余推出。

此外，\(B_{p-5}\) 的类 \(-4\) 与 \(B_*\) 的类 \(-2\) 在模 \(p-1\) 意义下不同，故 \(B_{p-5}\bmod p\) 与 \(B_*\bmod p\) 之间连模 \(p\) 的 Kummer 同余都没有；第三项 \(5c+14B_{p-5}\equiv0\) 是两个不同 Kummer 类之间的新关系，不能由单一类内的 Kummer 理论得到。

### 8.3 现有文献工具的边界

1. **Glaisher (1900)**：只到模 \(p^4\) 的 \(B_{p-3}\) 项，解释 \(p^4\) 层。
2. **Tauraso / Sun / Glaisher 的 \(H_1\) 模 \(p^5\)、\(H_3\) 模 \(p^3\)、\(H_4\) 模 \(p^2\)**：给出 \(p^5\)、\(p^6\) 的调和和形式，但其中 \(B_{p-5}\) 项只是模 \(p\)；\(p^5\) 判据仍需 \(H_1\bmod p^4\)，\(p^6\) 需要 \(H_2\bmod p^4\) 或 \(B_*\bmod p^3\)。
3. **Helou–Terjanian (2008)**：给出完整的模 \(p^6\) 恒等式；但 \(B_*\) 的模 \(p^2\) 部分仍是独立的 \(p\)-进信息，未被化成低阶 Bernoulli 数。
4. **Kehila (2026)**：给出 \(p^6\) 的极简两项和形式及 \(p^7\) 的多重调和和形式；这是对“\(p^6\) 判据表述”的简化，**不是**对 \(B_*\) 高阶整除性的证明。其 \(p^7\) 形式引入 \(H(1,1)\) 或更高阶和，难度只增不减。
5. **McIntosh / Boyd / Kumar**：McIntosh 猜想本身开放；Boyd 猜想 \(p^4\nmid\operatorname{num}(H_n)\) 是更强的开放猜想；Kumar (2026) 的 \(D(p^n)\) 框架把 \(w_p\ge5\) 等价地写成 \((0,0)\in D(p^5)\)，并指出 \(p<10^{11}\) 已排除，但没有证明全称。

因此，**目前没有一条已知定理能排除 \(w_p\ge5\)**；\(c_p\ge6\) 是比它更弱的命题，但仍包含“\(p^2\mid B_*\) 且额外同余”的高阶信息，现有工具不足以处理。

### 8.4 为什么这不是简单的“再算一个数”

- 计算上，要判断 \(c_p\ge6\)，只需对候选 \(p\)（必须是 Wolstenholme 素数）计算 \(H_1\bmod p^5\)、\(H_2\bmod p^4\)，或 \(B_*\bmod p^3\)。这是 \(O(p)\)（或 \(O(p\log p)\) 级）的模运算，远比搜索 Wolstenholme 素数本身容易。对 \(p<10^{11}\) 只有两个候选，已经检查。
- 但 \(p\) 无上界时，必须证明对所有素数 \(p\) 不存在，或找到反例；计算不能代替全称证明。
- 若要搜索更多候选，需要把 Wolstenholme 素数搜索推进到 \(10^{11}\) 以上（Booker 等的 GPU/同余方法）；找到新 Wolstenholme 素数后立刻用 (3.14) 或 (3.7) 检查即可。这是可行的计算路线，但只能给出更大的有限范围。
- 理论上，McIntosh 猜想蕴含 \((\mathrm H)\)，所以证明 McIntosh 足以推出本报告目标；但 \((\mathrm H)\) 本身不蕴含 McIntosh，直接证明 \((\mathrm H)\) 只需排除 \(c_p\ge6\) 的子集，不必排除所有 \(w_p\ge5\) 的素数。然而目前连 \(w_p\ge5\) 都无排除方法，直接证明 \((\mathrm H)\) 亦无已知路径。

### 8.5 与 Boyd 猜想、\(p\)-进高阶不规则对的比较

- Boyd 猜想（1994）：对任意 \(n\ge1\)，\(p^4\nmid\operatorname{num}(H_n)\)；取 \(n=p-1\) 即得 \(w_p<5\)（McIntosh）。Boyd 猜想比 McIntosh 强，二者均开放。本报告的 \(c_p\ge6\) 涉及 \(p^6\mid\binom{3p}{p}-3\)，其 Bernoulli 形式 (8.1) 包含高阶整除 \(p^2\mid B_*\) 和跨类同余；它与 Boyd 猜想不属于同一条件，但同属“高阶 \(p\)-进不规则性”现象。
- 可将 \(p\mid B_{p-3}\) 视为一阶 irregular pair \((p,p-3)\)；\(p^2\mid B_*\) 与 \(w_p\ge5\) 可视为同一 Kummer 类中的“二阶提升”，而 \(B_{p-5}\) 项来自另一 Kummer 类。现有 \(p\)-进 \(L\)-函数/Kummer 理论能描述一阶同余，但对“给定素数 \(p\) 时高阶 Bernoulli 数能否被 \(p^2,p^3\) 整除”没有一般性定理；这与 Boyd 猜想、McIntosh 猜想同属公开难题。

### 8.6 失败/未奏效的路线（诚实记录）

- 仅靠 \(H_1\) 或 \(B_{p-3}\bmod p\) 不可能判定 \(c_p\ge6\)：两个 Wolstenholme 素数的 \(B_{p-3}/p\) 与 \(B_*/p\) 不同，\(B_*\) 需要独立的模 \(p^2\) 数据（§8.2）。
- 仅靠 \(B_{p-5}\bmod p\) 也不能判定：\(\beta\) 的模 \(p^2\) 部分和 \(\alpha-\beta\) 的模 \(p^2\) 部分包含 \(B_*\) 的高阶信息；第一轮 `th-wolstenholme` 已指出 \(\beta/p\bmod p\) 与 \(B_{p-5},B_{p-3}/p\) 之间未找到小系数线性关系。
- 直接寻找 \(p^6\mid\binom{3p}{p}-3\) 的反例：在 \(p<25000\) 扫描无果；\(p<10^{11}\) 由两个候选排除；更大范围未搜索。
- 将 \(p^6\) 判据归约为“\(p\mid\) 某个低阶 Bernoulli 数”的尝试：Kummer 类分析表明 \(B_*\) 的模 \(p^2\) 内容不由同类的低阶指标决定，这一归约没有理论依据。

---

## 9. 诚实结论、缺口与后续方向

### 9.1 已严格证明（本报告范围内）

1. 对 \(p\ge7\)，\(p^4,p^5,p^6\) 的精确判据 (2.2)、(2.4)、(2.5)、(3.22) 已证，其中 (3.22) 包括两项有限和、四项有限和、\(H_1\)、\(\alpha\)、Bernoulli 五种形式。（§3.4 的 \(p^7\) 形式 (3.23) 只在 \(p=11,13,\ldots,47\) 做了数值核对，不计入全称定理。）
2. \(c_p\ge5\iff w_p\ge5\)；\(c_p\ge6\Rightarrow w_p\ge5\)；\((\mathrm M)\Rightarrow(\mathrm H)\)；联合条件 (6.2)。
3. \(p=16843,2124679\) 均 \(c_p=w_p=4\)；不是 super-Wolstenholme，也不是 \(p^6\) 命中。
4. 所有素数 \(5\le p<10^{11}\) 均 \(c_p\in\{3,4\}\)（依赖 Booker 等的文献定理与两个素数的直接计算）。

### 9.2 条件性结论

- 若 McIntosh 猜想 \((\mathrm M)\) 成立，则对所有素数 \(p\ge5\)，\(c_p\le4<6\)，从而 \((\mathrm H)\) 成立，所有纯幂 \(p^a\ (a\ge2)\) 都不是主猜想反例。
- 若 Boyd 猜想成立，则 McIntosh 猜想成立，从而同样得到上述结论。
- 若存在 \(p\) 使 \(c_p\ge6\)，则 \(p^2\) 是主猜想反例，且 \(p\) 必为 super-Wolstenholme 素数（\(w_p\ge5\)），并满足 (8.1) 的额外同余；此时 McIntosh 猜想失败。

### 9.3 有限数值结论（不可外推）

- \(p\le25000\)：2760 个素数，仅 16843 为 \((4,4)\)，其余 \((3,3)\)；
- \(p=16843,2124679\)：完整模 \(p^6\) 计算和所有等价判据通过；
- \(p<10^{11}\)：在文献定理下 \(c_p\in\{3,4\}\)，无 \(c_p\ge6\)；这不是对所有 \(p\) 的证明。

### 9.4 尚未证明/开放

- 是否存在 super-Wolstenholme 素数（\(w_p\ge5\)）——McIntosh 猜想，开放；
- 是否存在 \(c_p\ge6\)（\((\mathrm H)\)）——本报告目标，开放，且严格弱于 McIntosh；
- 是否存在无穷多个 Wolstenholme 素数——开放；
- 是否有 \(p\ge10^{11}\) 的纯幂反例——未知；若存在，必为 \(p^2\) 且 \(p>10^{11}\) 满足 (8.1)。

### 9.5 下一步建议

1. **计算**：用 Booker 等的同余/GPU 方法把 Wolstenholme 素数搜索推进到 \(10^{11}\) 以上；每发现一个新候选，立即用 (3.14)（\(H_1,H_2\bmod p^5\)）或 (3.7)（\(B_*,B_{p-5}\bmod p^3\)）检查，成本很低。也可把现有 \(p\le25000\) 扫描扩展到更大范围（但意义有限，因 \(10^{11}\) 已由文献覆盖）。
2. **理论**：目标应是证明“若 \(p\mid B_{p-3}\) 且 \(p^2\mid B_*\)，则 \(5c+14B_{p-5}\not\equiv0\)”或更强的“不存在 \(w_p\ge5\)”。后者即 McIntosh 猜想；前者弱于 McIntosh 但仍是高阶不规则对问题。可探索的方向包括高阶 Kummer 同余、\(p\)-进 \(L\)-函数在类 \(-2\) 与类 \(-4\) 的值的关系、以及 \(\beta\) 的结构，但本报告未找到可行证明路线。
3. **Lean 形式化**：本报告的 $p^4,p^5,p^6$ 数值判据和两个大素数的有限验证适合用 `decide`/`norm_num` 做具体模运算形式化；全称 \((\mathrm H)\) 需要先形式化 Tauraso/Helou–Terjanian/Kehila 的 Bernoulli/调和和同余，当前投入大且核心命题仍开放。
4. **术语**：在后续报告和主报告中，统一写 \(c_p,w_p\) 及显式同余，避免“order 2”和“super-Wolstenholme”的歧义。

---

## 10. 文件清单与复现

所有文件位于 `D:\数学\.pm\lead\work_2c7\sub2\r2-p6\`（`refs/` 为文献保存目录）。

| 文件 | 说明 |
|---|---|
| `REPORT.md` | 本报告 |
| `criteria.py` | 精确模运算工具：模逆、Harmonic sums、Faulhaber/Bernoulli 残数、\(p\)-进赋值 |
| `verify_unified.py`，`verify_unified_300.log` | \(7\le p\le300\)：Kehila \(t=2,3\)、全部 \(p^4/p^5/p^6\) 判据等价性、恒等式核验；0 失败 |
| `verify_small.py`，`verify_small_300.log`，`small_primes_table.tsv` | 早期版全面核验（Helou–Terjanian、Tauraso、Glaisher、\(\alpha,\beta,B_*\)）；0 失败 |
| `verify_simple.py`，`verify_simple_16843.log`，`verify_simple_2124679.log`，`verify_simple_recheck.log` | Kehila \(t=2,3\) 与两项判据在 16843、2124679 的独立检查 |
| `verify_simple_small.py`，`verify_simple_small.log` | Kehila \(t=2,3\) 与两项判据在 \(7\le p\le300\) 的检查；0 失败 |
| `verify_wp.py`，`verify_wp_16843.log`，`verify_wp_2124679.log` | 两个大素数的完整模 \(p^6\) 乘积/调和和/Bernoulli/恒等式/判据检查；`all checks ok=True` |
| `verify_h11_p7.py`，`verify_h11_p7.log` | Kehila \(p^7\) 多重调和和 \(H(1,1)\) 公式在 \(p=11,\ldots,47\) 的核对 |
| `scan_cp.py`，`scan_cp_10000.log`，`scan_cp_25000.log` | 直接扫描 \(c_p,w_p\)（截断到 6）；25000 内仅 16843 为 (4,4) |
| `refs/kehila_aa32.pdf`，`refs/kehila_aa32.txt` | Kehila (INTEGERS 26 (2026), A32) 原文与新文本提取 |
| `refs/` 其余文件 | Aebi–Cairns、Aebi–Morley、Booker 等、Kumar、Tauraso、OEIS 等参考文献与摘录 |

**复现命令**（在 `r2-p6` 目录下，Python 3.11 标准库；无需外部包）：

```bash
python verify_unified.py 300
python verify_simple_small.py
python verify_simple.py 16843 2124679
python verify_wp.py 16843
python verify_wp.py 2124679
python verify_h11_p7.py
python scan_cp.py 25000
```

运行时间参考：`verify_unified.py 300` 约数秒；`verify_simple.py 16843 2124679` 约 16 秒（本机复核）；`verify_wp.py 2124679` 约 3–4 分钟（含约 \(p^3\) 指数的幂和）；`scan_cp.py 25000` 约 231 秒。`verify_wp_2124679.log` 和 `scan_cp_25000.log` 中分别有 `DONE_RC=0`。

---

## 11. 参考文献

1. W. Kehila, *An Extension of Wolstenholme's Theorem by Binomial Coefficients*, INTEGERS 26 (2026), Article #A32. 特别见 Theorem 10（\(p\ge11\)，\(p^6/p^7\) 的广义调和和形式）。<https://math.colgate.edu/~integers/aa32/aa32.pdf>
2. C. Helou, G. Terjanian, *On Wolstenholme's theorem and its converse*, J. Number Theory 128 (2008), no. 3, 475–499. Proposition 2(1).
3. C. Aebi, G. Cairns, *Wolstenholme again*, Elem. Math. 70 (2015), 125–130; arXiv:1502.05750. Theorem 2（\(p^5\) 层等价条件与 McIntosh 猜想）。
4. C. Aebi, *Wolstenholme and Morley, primes and pseudoprimes*, arXiv:1306.2005. 定义“Wolstenholme pseudoprime of order \(k\)”及 Theorem 4（\(p^2\) 为 order 2 伪素数 \(\iff p\) 为 Wolstenholme 素数）。
5. R. Tauraso, *New harmonic number identities with applications*, Sém. Lothar. Combin. 63 (2010), Art. B63g; arXiv:0906.5150. \(H_1\) 模 \(p^5\)、\(H_3\) 模 \(p^3\)、\(H_4\) 模 \(p^2\) 的同余。
6. R. Meštrović, *Wolstenholme's theorem: Its generalizations and extensions in the last hundred and fifty years (1862–2012)*, arXiv:1111.3057. Glaisher 同余、Wolstenholme 素数综述。
7. A. R. Booker, S. Hathi, M. J. Mossinghoff, T. S. Trudgian, *Wolstenholme and Vandiver primes*, Ramanujan J. 58 (2022), 913–941; arXiv:2101.11157v2. Theorem 1.1（\(p<10^{11}\) 仅两个 Wolstenholme 素数）。
8. R. J. McIntosh, *On the converse of Wolstenholme's theorem*, Acta Arith. 71 (1995), 381–389. McIntosh 猜想。
9. S. Kumar, *Lucas' Theorem modulo \(p^n\) via Harmonic sums*, arXiv:2610.25248v1 (2026). Corollary 6.1(c) 及 \(D(p^5)\) 的 McIntosh 等价表述。
10. L. F. Müller, *Wolstenholme Type Congruences and Framing of Rational 2-Functions*, arXiv:2104.10754. Jacobsthal–Kazandzidis 同余的 \(p^{3r-\varepsilon_p}\) 形式（纯幂归约使用）。
11. D. W. Boyd, *A \(p\)-adic study of the partial sums of the harmonic series*, Experiment. Math. 3 (1994), 287–302. Boyd 猜想。
12. OEIS A005809（\(\binom{3n}{n}\)）、A088164（Wolstenholme primes: 16843, 2124679）、A242473（\(\binom{2p-1}{p-1}\bmod p^4\)）。
13. J. W. L. Glaisher (1900), *On the residues of the sums of products of the first \(p-1\) numbers, and their powers, to modulus \(p^2\) or \(p^3\)*, Quart. J. Pure Appl. Math. 31, 321–353.
14. 第一轮内部报告：`th-primepower/REPORT.md`（纯幂归约、\(p=2,3\) 与 \(p<10^{11}\) 结论）、`th-wolstenholme/REPORT.md`（\(p^4/p^5/p^6\) Bernoulli 与调和和形式、两个素数精确数据）。

---

### 附：本报告新增/修改的文件说明

本报告只新增或写入如下文件（均在 `r2-p6/` 内）：`REPORT.md`、`verify_unified.py`、`verify_unified_300.log`、`verify_h11_p7.py`、`verify_h11_p7.log`、`verify_simple_recheck.log`、`verify_simple_small.log`、`scan_cp_25000.log`、`refs/kehila_aa32.pdf`、`refs/kehila_aa32.txt`。其余脚本、日志、参考文献为前一子智能体已完成工作，本报告使用并复核了其中结果。
