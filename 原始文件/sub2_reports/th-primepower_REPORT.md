# 纯幂情形 \(n=p^a\ (a\ge 2)\) 研究报告

**日期**：2027-01-01  
**范围**：主猜想（OEIS A005809，Detlefs 2013）的纯幂合数分支  
**目录**：`sub2/th-primepower/`  
**约定**：本文严格区分【已严格证明】、【条件性（在明确假设下）】、【有限数值验证】、【猜想/开放】。本文不调用 ProofMesh，不改动主报告、归档或仓库。

---

## 0. 结论摘要

主猜想为：对整数 \(n>1\)，
\[
n^3\mid \binom{3n}{n}-3 \iff n\text{ 是奇素数}.
\]
本报告研究 \(n=p^a\ (a\ge2)\) 的合数纯幂。核心结论如下。

| 分支 | 状态 | 结论 |
|---|---|---|
| \(p=2\) | 【已严格证明】（引用本项目 Lean 结果 + 数值复核） | 对所有 \(a\ge1\)，\(v_2\!\left(\binom{3\cdot2^a}{2^a}-3\right)=2<3a\)。故 \(n=2^a\ (a\ge2)\) 不满足整除。 |
| \(p=3\) | 【已严格证明】（本报告给出完整初等证明） | 对所有 \(a\ge1\)，\(v_3\!\left(\binom{3^{a+1}}{3^a}-3\right)=4\)。特别地 \(a\ge2\) 时 \(4<6\le3a\)，故 \(n=3^a\ (a\ge2)\) 不满足整除。 |
| \(p\ge5\) | 【已严格证明的归约】 | 对素数 \(p\ge5\)，纯幂分支出现反例当且仅当
\[
c_p:=v_p\!\left(\binom{3p}{p}-3\right)\ge6.
\]
若成立，则 \(n=p^2\) 已经是反例；若 \(c_p<6\)，则所有 \(a\ge2\) 都有 \(v_p(\binom{3p^a}{p^a}-3)=c_p<3a\)，全部不满足。 |
| \(p\ge5\) 的 \(c_p\) | 【已严格证明】 | \(p\nmid B_{p-3}\Rightarrow c_p=3\)；\(p\mid B_{p-3}\)（Wolstenholme 素数）\(\Rightarrow c_p\ge4\)。若 \(c_p\ge6\)，则 \(p\) 必为 super-Wolstenholme 素数（即 \(v_p(\binom{2p-1}{p-1}-1)\ge5\)）。 |
| \(p<10^{11}\) | 【已严格证明】（依赖公开文献定理 + 两个例外素数直接计算） | 对所有素数 \(p<10^{11}\) 及所有 \(a\ge2\)，\(p^{3a}\nmid\binom{3p^a}{p^a}-3\)。故这些纯幂全部不是反例。 |
| 所有 \(p\ge5\)（无条件） | 【条件性 / 开放】 | 在假设
\[
(\mathrm H)\qquad \forall\,\text{素数 }p\ge5,\quad c_p<6
\]
下，所有素数 \(p\) 的所有纯幂 \(p^a\ (a\ge2)\) 均不满足整除。McIntosh 的“无 super-Wolstenholme 素数”猜想蕴含 \((\mathrm H)\)。目前 \((\mathrm H)\) 本身未被无条件证明，也未发现反例；它恰好是公开 OEIS A005809 攻坚中的未解子问题“\(\binom{3p}{p}\not\equiv3\pmod{p^6}\ (\forall p\ge5)\)”。 |
| 反例定位 | 【已严格证明的等价性】 | 若纯幂中存在反例，则必有反例形如 \(n=p^2\)，其中 \(p>10^{11}\) 是 super-Wolstenholme 素数且满足额外的 Bernoulli 同余（见 §4.5）。目前不知道这样的 \(p\) 是否存在。 |

**一句话总结**：\(p=2,3\) 的纯幂分支已完全解决；\(p\ge5\) 的纯幂分支被严格等价地归约到单个算术条件 \(c_p<6\)（对每个 \(p\ge5\)）。该条件对 \(p<10^{11}\) 已由文献与直接计算验证，且由 McIntosh 的 super-Wolstenholme 猜想推出，但无条件地对所有 \(p\) 证明它仍是开放的。因此**无条件地主猜想对所有纯幂成立尚未被证明**，同时**没有找到反例**。

---

## 1. 目标命题与记号

### 1.1 目标命题

设 \(p\) 为素数，\(a\ge2\) 为整数，\(n=p^a\)。要证明（或反驳）：
\[
p^{3a}\nmid \binom{3p^a}{p^a}-3. \tag{1.1}
\]
等价地，令
\[
x_a:=\binom{3p^a}{p^a}\quad(a\ge1),\qquad x_0:=3,
\]
则要证明 \(v_p(x_a-3)<3a\)。已知正向（\(a=1\) 且 \(p\) 为奇素数）由 Wolstenholme 型定理成立：\(p\ge5\) 时 \(x_1\equiv3\pmod{p^3}\)，\(p=3\) 时 \(x_1-3=81\)。故关键是 \(a\ge2\)。

### 1.2 记号

- \(v_p(\cdot)\)：\(p\)-adic 赋值，\(v_p(0)=+\infty\)。
- \(B_k\)：Bernoulli 数（\(B_1=-1/2\)，\(B_2=1/6,\dots\)）。对 \(p\ge5\)，\(p\nmid\operatorname{den}(B_{p-3})\)。
- **Wolstenholme 素数**：素数 \(p\ge5\) 满足 \(p\mid \operatorname{num}(B_{p-3})\)，等价于
  \[
  \binom{2p-1}{p-1}\equiv1\pmod{p^4}.
  \]
  已知的只有 \(16843\) 与 \(2124679\)，且已证明 \(p<10^{11}\) 内没有其他（Booker–Hathi–Mossinghoff–Trudgian 2022）。
- **super-Wolstenholme 素数**（本文用法，与 McIntosh 猜想中的用法一致）：素数 \(p\ge5\) 满足
  \[
  w_p:=v_p\!\left(\binom{2p-1}{p-1}-1\right)\ge5,
  \]
  即 \(\binom{2p-1}{p-1}\equiv1\pmod{p^5}\)。McIntosh (1995) 猜想不存在此类素数；该猜想公开未解。
- 对 \(p\ge5\) 记
  \[
  Q_1:=\binom{3p-1}{p-1}=\frac{1}{3}\binom{3p}{p}=\prod_{u=1}^{p-1}\left(1+\frac{2p}{u}\right),
  \]
  \[
  P_1:=\binom{2p-1}{p-1}=\frac{1}{2}\binom{2p}{p}=\prod_{u=1}^{p-1}\left(1+\frac{p}{u}\right).
  \]
  于是 \(x_1=3Q_1\)，且 \(p\ge5\) 时 \(Q_1,P_1\) 都是 \(p\)-adic 单位。
- 记
  \[
  c_p:=v_p(Q_1-1)=v_p(x_1-3)\quad(p\ge5),\qquad w_p:=v_p(P_1-1).
  \]
  数值上 \(c_p=3\)（绝大多数素数），\(c_p=4\)（两个已知 Wolstenholme 素数）。

---

## 2. 主要结果一览

### 定理 2.1（\(p=2\)，已严格证明）

对任意 \(a\ge1\)，
\[
\binom{3\cdot2^a}{2^a}\equiv7\pmod8,\qquad
v_2\!\left(\binom{3\cdot2^a}{2^a}-3\right)=2<3a.
\]
因此 \(n=2^a\ (a\ge2)\) 不满足 \(n^3\mid\binom{3n}{n}-3\)。

*依据*：本项目已用 Lean 证明 \( \binom{3\cdot2^a}{2^a}\equiv7\pmod8\)（见共享简报 §2.3）。由 \(x\equiv7\pmod8\) 得 \(x-3\equiv4\pmod8\)，故 \(v_2(x-3)=2\)。本报告用精确 `math.comb`（\(a\le12\)）和模 \(2^{12}\) 递推（\(a\le16\)）复核，见 `verification_p2.txt`。

### 定理 2.2（\(p=3\)，本报告核心新证明）

对任意 \(a\ge1\)，
\[
v_3\!\left(\binom{3^{a+1}}{3^a}-3\right)=4.
\]
特别地，对 \(a\ge2\)，\(4<6\le3a\)，故 \(n=3^a\) 不满足整除。（等价地，\(\binom{3^{a+1}}{3^a}\equiv84\pmod{3^5}\)，且事实上模 \(3^7\) 成立。）

完整初等证明见 §3。这是本报告相对共享简报 §2.3“纯 \(3\) 幂分支尚未 Lean 化”的推进：该分支现已严格证明（人工证明 + 可复核脚本），但尚未在 Lean 中形式化。

### 定理 2.3（\(p\ge5\) 的纯幂归约，已严格证明）

设 \(p\ge5\) 为素数，\(x_a=\binom{3p^a}{p^a}\)。则：
1. 对任意 \(a\ge2\)，\(x_a\equiv x_1\pmod{p^6}\)。
2. 以下三条等价：
   - (i) 存在 \(a\ge2\) 使 \(p^{3a}\mid x_a-3\)；
   - (ii) \(p^6\mid x_2-3\)；
   - (iii) \(c_p=v_p(x_1-3)\ge6\)。
3. 若 (iii) 成立，则 \(n=p^2\) 已经是主猜想的反例。
4. 若 \(c_p<6\)，则对一切 \(a\ge2\)，
   \[
   v_p(x_a-3)=c_p<6\le3a,
   \]
   故所有纯幂 \(p^a\) 均不满足整除。

因此，**\(p\ge5\) 的整个纯幂分支完全等价于“对所有素数 \(p\ge5\) 有 \(c_p<6\)”**。特别地，若存在纯幂反例，则 \(p^2\) 一定是反例。

### 定理 2.4（\(c_p\) 的判定，已严格证明；\(p\ge5\)）

1. 若 \(p\nmid B_{p-3}\)（\(p\) 非 Wolstenholme），则 \(c_p=3\)。
2. 若 \(p\mid B_{p-3}\)（\(p\) Wolstenholme），则 \(c_p\ge4\)。
3. 对 \(p\ge7\)，有
   \[
   Q_1\equiv P_1^3-\frac{24}{5}p^5B_{p-5}\pmod{p^6}. \tag{2.1}
   \]
   因而 \(Q_1\equiv P_1^3\pmod{p^5}\)。由此：
   - 若 \(w_p\le4\)，则 \(c_p=w_p\)；
   - \(c_p\ge5\iff w_p\ge5\)（即 \(p\) 为 super-Wolstenholme 素数）；
   - \(c_p\ge6\Rightarrow w_p\ge5\)。
4. \(p=5\) 时直接计算得 \(c_5=w_5=3\)。
5. （更细的 Bernoulli 条件）若 \(p\ge7\) 为 super-Wolstenholme（\(w_p\ge5\)），则由 (2.1) 可写 \(B_*:=B_{p^3-p^2-2}=p^2c\ (c\in\mathbb Z_p)\)，且
   \[
   c_p\ge6\iff 5c+14B_{p-5}\equiv0\pmod p. \tag{2.2}
   \]

证明见 §4.3–§4.5。

### 定理 2.5（无条件范围：\(p<10^{11}\)，已严格证明）

对每个素数 \(p<10^{11}\) 和每个整数 \(a\ge2\)，
\[
p^{3a}\nmid \binom{3p^a}{p^a}-3.
\]
证明见 §4.6。结合定理 2.1、2.2，得到：

> **推论 2.6**：若 \(p\) 是素数且 \(p<10^{11}\)，则对任意 \(a\ge2\)，\(n=p^a\) 不满足 \(n^3\mid\binom{3n}{n}-3\)。

注意这里限制的是底素数 \(p<10^{11}\)，指数 \(a\) 任意大（故 \(n\) 可以任意大）。

### 定理 2.7（条件性结论）

在假设 \((\mathrm H)\)：\(\forall\) 素数 \(p\ge5,\ c_p<6\) 下，对**所有**素数 \(p\) 和**所有** \(a\ge2\)，\(p^a\) 均不满足主猜想的整除条件。因此主猜想在纯幂情形（全部 \(n=p^a,a\ge2\)）下成立。

特别地，McIntosh 猜想（不存在 super-Wolstenholme 素数，即 \(w_p\le4\) 对所有 \(p\ge5\)）蕴含 \((\mathrm H)\)，从而蕴含纯幂情形的完整结论。

> **诚实说明**：本报告**没有**无条件证明 \((\mathrm H)\)。因此“对所有 \(p\ge5\)，所有 \(a\ge2\) 的纯幂都不是反例”目前仍是条件性结论；无条件结论只到 \(p<10^{11}\)，另有 \(p=2,3\) 的无条件结论。我们也没有找到任何反例。

---

## 3. \(p=3\) 的完整初等证明

本节给出定理 2.2 的自洽证明，不使用 \(p\)-adic 对数或外部 \(p=3\) 特例。

### 3.1 分解 \(x_a\)

对整数 \(a\ge1\)，令 \(t=3^a\)，
\[
U_a:=\{u\in\mathbb Z:1\le u<t,\ 3\nmid u\},\qquad
Q_a:=\prod_{u\in U_a}\left(1+\frac{2t}{u}\right).
\]
每个 \(Q_a\in\mathbb Z_3^\times\)（分母与 \(3\) 互素；且 \(Q_a\equiv1\pmod3\)）。

由
\[
x_a=\binom{3t}{t}=\prod_{v=1}^{t}\frac{2t+v}{v}
\]
按 \(3\mid v\) 与否拆分：若 \(v=3w\ (1\le w\le t/3)\)，则
\[
\frac{2t+v}{v}=\frac{2t/3+w}{w}=\frac{2\cdot3^{a-1}+w}{w},
\]
其乘积为 \(x_{a-1}\)（约定 \(x_0=\binom31=3\)）；对 \(3\nmid v\) 的因子乘积为 \(Q_a\)。故
\[
x_a=x_{a-1}Q_a=x_0Q_1Q_2\cdots Q_a=3Q_1Q_2\cdots Q_a. \tag{3.1}
\]
特别地 \(x_1=3Q_1=3\cdot28=84\)，且 \(v_3(x_a)=1\) 对所有 \(a\ge1\)。

令
\[
H_1^{(a)}:=\sum_{u\in U_a}\frac1u\in\mathbb Z_3.
\]

### 3.2 引理 A：\(H_1^{(a)}\equiv0\pmod{3^a}\)（\(a\ge2\)）

**证明**。对 \(a\ge2\)，在 \(U_a=\{1\le u<3^a:3\nmid u\}\) 中，模 \(9\) 的每个单位剩余类
\[
r\in(\mathbb Z/9\mathbb Z)^\times=\{1,2,4,5,7,8\}
\]
恰好出现 \(3^{a-2}\) 次。对 \(u\equiv r\pmod9\)，在 \(\mathbb Z_3\) 中 \(u^{-1}\equiv r^{-1}\pmod9\)。因此
\[
H_1^{(a)}\equiv 3^{a-2}\sum_{r\in(\mathbb Z/9\mathbb Z)^\times}r^{-1}\pmod{9\cdot3^{a-2}=3^a}.
\]
模 \(9\) 的逆元为 \(1^{-1}=1,2^{-1}=5,4^{-1}=7,5^{-1}=2,7^{-1}=4,8^{-1}=8\)，其和为
\[
1+5+7+2+4+8=27\equiv0\pmod9.
\]
于是
\[
H_1^{(a)}\equiv 3^{a-2}\cdot27=3^{a+1}\equiv0\pmod{3^a}.
\]
证毕。\(\square\)

### 3.3 引理 B：\(Q_a\equiv1\pmod{3^{2a}}\)（\(a\ge2\)）

**证明**。写 \(z_u:=2\cdot3^a/u\in3^a\mathbb Z_3\ (u\in U_a)\)。展开有限乘积：
\[
Q_a=\prod_{u\in U_a}(1+z_u)=1+S_1+S_2+\cdots,
\]
其中 \(S_j\) 是 \(j\) 个不同 \(z_u\) 的乘积之和。由引理 A，
\[
v_3(S_1)=v_3(2\cdot3^aH_1^{(a)})\ge a+a=2a.
\]
对 \(j\ge2\)，每一项 \(z_{u_1}\cdots z_{u_j}\) 的赋值为 \(ja\ge2a\)，故 \(v_3(S_j)\ge ja\ge2a\)。因此
\[
Q_a\equiv1\pmod{3^{2a}}.
\]
证毕。\(\square\)

特别地，当 \(a\ge3\) 时，\(2a\ge6\)，故 \(Q_a\equiv1\pmod{3^6}\)。

### 3.4 引理 C：\(a=2\) 的直接计算

由 \(U_2=\{1,2,4,5,7,8\}\)，
\[
Q_2=\prod_{u\in U_2}\frac{u+18}{u}
=\frac{19\cdot20\cdot22\cdot23\cdot25\cdot26}{1\cdot2\cdot4\cdot5\cdot7\cdot8}
=\frac{1562275}{28}.
\]
于是
\[
Q_2-1=\frac{1562247}{28}=\frac{3^6\cdot2143}{28},\qquad 3\nmid2143.
\]
故
\[
v_3(Q_2-1)=6,\qquad
x_2=x_1Q_2,\qquad v_3(x_2-x_1)=v_3(x_1)+v_3(Q_2-1)=1+6=7. \tag{3.2}
\]

### 3.5 引理 D：\(x_a\equiv x_1\pmod{3^7}\)（\(a\ge2\)）

**证明**。对 \(a=2\)，由 (3.2) 得 \(v_3(x_2-x_1)=7\)。对 \(a\ge3\)，由 (3.1) 与引理 B，
\[
x_a-x_{a-1}=x_{a-1}(Q_a-1),\qquad
v_3(x_{a-1})=1,\quad v_3(Q_a-1)\ge2a\ge6,
\]
故
\[
v_3(x_a-x_{a-1})\ge1+6=7.
\]
于是 \(x_a\equiv x_{a-1}\pmod{3^7}\) 对所有 \(a\ge3\) 成立。结合 \(x_2\equiv x_1\pmod{3^7}\)，归纳得
\[
x_a\equiv x_1\pmod{3^7}\qquad(a\ge2).
\]
证毕。\(\square\)

### 3.6 定理 2.2 的证明

\(a=1\) 时
\[
x_1-3=84-3=81=3^4,\qquad v_3(x_1-3)=4.
\]
对 \(a\ge2\)，由引理 D，
\[
x_a\equiv x_1=84\pmod{3^7},
\]
故 \(x_a-3\equiv81\pmod{3^7}\)，从而
\[
v_3(x_a-3)=4.
\]
因此对所有 \(a\ge1\)，\(v_3(\binom{3^{a+1}}{3^a}-3)=4\)。当 \(a\ge2\) 时，\(4<6\le3a\)，所以
\[
3^{3a}\nmid \binom{3^{a+1}}{3^a}-3.
\]
证毕。\(\square\)

### 3.7 数值复核

脚本 `verify_p3_elementary.py`（输出 `verification_p3_elementary.txt`）验证了：
- 引理 A、B 对 \(a=2,\dots,10\)；
- \(Q_2=1562275/28,\ Q_2-1=3^6\cdot2143/28\)；
- 对 \(a=1,\dots,8\)，\(v_3(x_a-3)=4\)，且 \(a\ge2\) 时 \(v_3(x_a-x_1)=7\)。

脚本 `verify_p3.py`（输出 `verification_p3.txt`）进一步做了更强的数值检查：
- 对 \(m=1,\dots,10\)，实际上
  \[
  Q_m\equiv1+3^{3m}\pmod{3^{3m+1}},\qquad v_3(Q_m-1)=3m;
  \]
  （这比证明所需的 \(Q_m\equiv1\pmod{3^{2m}}\) 更强，但本报告未使用它。）
- 对 \(a=1,\dots,10\)，用模 \(3^{40}\) 递推验证 \(v_3(x_a-3)=4\)；
- 对 \(a=1,\dots,8\)，用精确 `math.comb` 复核 \(v_3(x_a-3)=4\)。

---

## 4. \(p\ge5\) 的归约、\(c_p\) 的判定与范围结果

### 4.1 所用文献定理

我们需要以下已发表结果。

**(T1) Ljunggren–Jacobsthal–Kazandzidis 同余。** 对素数 \(p\ge5\) 和非负整数 \(n,m,a,b,c\)（\(c\le b\le a\)），
\[
\binom{np^a}{mp^b}\equiv\binom{np^{a-c}}{mp^{b-c}}\pmod{p^{3+a+2b-3c}}. \tag{4.1}
\]
特别取 \(a=b,\ c=1\)，得
\[
\binom{np^a}{mp^a}\equiv\binom{np^{a-1}}{mp^{a-1}}\pmod{p^{3a}}. \tag{4.2}
\]
来源：Ljunggren/Jacobsthal (1952)，见 Meštrović 综述 arXiv:1111.3057 的 (37)–(39)（其中 (38) 即 (4.1)，(39) 即 (4.2)）。[1]

**(T2) Glaisher 同余。** 对素数 \(p\ge5\) 和正整数 \(h\)，
\[
\binom{hp-1}{p-1}\equiv1-\frac{h(h-1)}{3}p^3B_{p-3}\pmod{p^4}. \tag{4.3}
\]
来源：Glaisher (1900)，见 Booker–Hathi–Mossinghoff–Trudgian 论文的 (1.2)。[2]

**(T3) Helou–Terjanian 的 \(p^6\) 同余。** 对素数 \(p\ge5\) 和正整数 \(n\ge m\)，
\[
\frac{\binom{np}{mp}}{\binom{n}{m}}
\equiv
1-mn(n-m)\left(\frac{p^3}{2}B_{p^3-p^2-2}
-\frac{p^5}{6}B_{p-3}
+\frac{1}{5}(m^2-mn+n^2)p^5B_{p-5}\right)
\pmod{p^6}. \tag{4.4}
\]
来源：Helou–Terjanian, *J. Number Theory* 128 (2008), 475–499, Proposition 2(1)；亦见 Meštrović 综述 (43)。[3][1]

**(T4) Booker–Hathi–Mossinghoff–Trudgian 的 Wolstenholme 素数搜索结果。** 小于 \(10^{11}\) 的 Wolstenholme 素数只有
\[
16843,\qquad 2124679. \tag{4.5}
\]
来源：*Ramanujan J.* 58 (2022), 913–941, Theorem 1.1；arXiv:2101.11157v2。[2]

**(T5) 辅助恒等式（Aidagulov–Alekseyev）。** 对素数 \(p>5\)，
\[
p^5\mid 12-9\binom{2p}{p}+2\binom{3p}{p}. \tag{4.6}
\]
来源：Aidagulov–Alekseyev, *J. Math. Sci.* 233 (2018), 626–634, Corollary 2 (n=2 的情形)；arXiv:1602.02632v2。[4]
（(4.6) 除以 \(6\) 即 \(Q_1\equiv3P_1-2\pmod{p^5}\)；因 \(P_1\equiv1\pmod{p^3}\)，这等价于 \(Q_1\equiv P_1^3\pmod{p^5}\)。这是 (4.4) 的较弱推论，可作为独立复核路径；本报告主要使用 (4.4) 的 \(p^6\) 版本。）

### 4.2 纯幂归约：定理 2.3 的证明

由 (4.2) 取 \(n=3,m=1\)：
\[
x_a=\binom{3p^a}{p^a}\equiv\binom{3p^{a-1}}{p^{a-1}}=x_{a-1}\pmod{p^{3a}}
\qquad(a\ge1). \tag{4.7}
\]
对 \(a\ge2\)，有 \(3a\ge6\)，故 \(x_a\equiv x_{a-1}\pmod{p^6}\)。逐项相加得
\[
x_a\equiv x_1\pmod{p^6}\qquad(a\ge2). \tag{4.8}
\]

现在证明等价性。

**(iii) \(\Rightarrow\) (ii) \(\Rightarrow\) (i)**：若 \(c_p=v_p(x_1-3)\ge6\)，则 \(p^6\mid x_1-3\)。由 (4.8) 取 \(a=2\)，\(p^6\mid x_2-x_1\)，故 \(p^6\mid x_2-3\)，即 (ii)。而 \(n=p^2\) 时 \(n^3=p^6\)，故 (ii) 就是 \(n=p^2\) 满足整除条件，即 (i) 且 \(p^2\) 为反例。

**(i) \(\Rightarrow\) (iii)**：若存在 \(a\ge2\) 使 \(p^{3a}\mid x_a-3\)，则因 \(3a\ge6\)，有 \(p^6\mid x_a-3\)。又由 (4.8) \(p^6\mid x_a-x_1\)，相减得 \(p^6\mid x_1-3\)，即 \(c_p\ge6\)。

最后，若 \(c_p<6\)，由 (4.8) \(x_a-x_1\equiv0\pmod{p^6}\)，而 \(v_p(x_1-3)=c_p<6\)，故
\[
v_p(x_a-3)=v_p\big((x_1-3)+(x_a-x_1)\big)=c_p<6\le3a.
\]
因此所有 \(a\ge2\) 均不满足整除。证毕。\(\square\)

**注 4.2.1**：定理 2.3 表明，研究所有 \(p^a\ (a\ge2)\) 等价于研究单个素数 \(p\) 的“基值” \(c_p\)：只要 \(c_p\ge6\)，平方 \(p^2\) 就已给出反例；只要 \(c_p<6\)，所有更高次幂都安全。特别地，**纯幂反例若存在，则一定存在平方反例 \(p^2\)**。

### 4.3 \(p=5\) 的直接处理

\(p=5\) 时
\[
Q_1=\binom{14}{4}=1001,\qquad Q_1-1=1000=2^3\cdot5^3,\quad c_5=3;
\]
\[
P_1=\binom94=126,\qquad P_1-1=125=5^3,\quad w_5=3.
\]
由定理 2.3，对 \(a\ge2\)，\(v_5(x_a-3)=c_5=3<6\le3a\)。故纯 \(5\) 幂 \(5^a\ (a\ge2)\) 全部不满足整除。这也独立给出了共享简报 §2.3 中纯 \(5\) 幂分支的一个完整结论。

以下讨论 \(p\ge7\)。

### 4.4 \(c_p\) 与 Wolstenholme 素数：Glaisher 同余

在 (4.3) 中取 \(h=3\)。由于
\[
Q_1=\binom{3p}{p}\Big/3=\binom{3p-1}{p-1},
\]
得到
\[
Q_1\equiv1-\frac{3\cdot2}{3}p^3B_{p-3}=1-2p^3B_{p-3}\pmod{p^4}. \tag{4.9}
\]
因此：
- 若 \(p\nmid B_{p-3}\)，则 \(v_p(Q_1-1)=3\)，即 \(c_p=3\)。
- 若 \(p\mid B_{p-3}\)，则 \(Q_1\equiv1\pmod{p^4}\)，故 \(c_p\ge4\)。

在 (4.3) 中取 \(h=2\)，得
\[
P_1=\binom{2p-1}{p-1}\equiv1-\frac{2}{3}p^3B_{p-3}\pmod{p^4}. \tag{4.10}
\]
故 \(p\mid B_{p-3}\iff w_p\ge4\iff p\) 是 Wolstenholme 素数（因为 \(p\ge5\) 时 \(2/3\) 是 \(p\)-adic 单位）。

### 4.5 \(c_p\) 与 \(P_1\)：\(Q_1\equiv P_1^3\pmod{p^5}\)

在 (4.4) 中分别取 \((n,m)=(3,1)\) 和 \((n,m)=(2,1)\)。记 \(B_*:=B_{p^3-p^2-2}\)。

对 \((n,m)=(3,1)\)：\(mn(n-m)=6\)，\(m^2-mn+n^2=7\)，故
\[
Q_1=\frac{\binom{3p}{p}}{\binom31}
\equiv1-6\left(\frac{p^3}{2}B_*-\frac{p^5}{6}B_{p-3}+\frac75p^5B_{p-5}\right)
\]
\[
\equiv1-3p^3B_*+p^5B_{p-3}-\frac{42}{5}p^5B_{p-5}\pmod{p^6}. \tag{4.11}
\]

对 \((n,m)=(2,1)\)：\(mn(n-m)=2\)，\(m^2-mn+n^2=3\)，故
\[
P_1=\frac{\binom{2p}{p}}{\binom21}
\equiv1-\left(p^3B_*-\frac{p^5}{3}B_{p-3}+\frac65p^5B_{p-5}\right)\pmod{p^6}. \tag{4.12}
\]
写 \(P_1=1+u\)，则 \(u\equiv-p^3B_*+\frac{p^5}{3}B_{p-3}-\frac65p^5B_{p-5}\pmod{p^6}\)。因 \(v_p(u)\ge3\)，有 \(v_p(u^2)\ge6\)，故
\[
P_1^3=1+3u+3u^2+u^3\equiv1+3u\pmod{p^6}.
\]
代入得
\[
P_1^3\equiv1-3p^3B_*+p^5B_{p-3}-\frac{18}{5}p^5B_{p-5}\pmod{p^6}. \tag{4.13}
\]
(4.11) 减 (4.13)：
\[
Q_1-P_1^3\equiv-\frac{24}{5}p^5B_{p-5}\pmod{p^6}. \tag{4.14}
\]
这就证明了 (2.1)。对 \(p\ge7\)，\(5\) 是 \(p\)-adic 单位，故 (4.14) 给出
\[
Q_1\equiv P_1^3\pmod{p^5}. \tag{4.15}
\]

**推论 4.5.1**：对 \(p\ge7\)：
1. 若 \(w_p=v_p(P_1-1)\le4\)，则 \(v_p(Q_1-P_1^3)\ge5>w_p=v_p(P_1^3-1)\)（因为 \(P_1^2+P_1+1\equiv3\not\equiv0\pmod p\)），故
   \[
   c_p=v_p(Q_1-1)=v_p(P_1^3-1)=w_p.
   \]
2. \(c_p\ge5\iff w_p\ge5\)。
   - (\(\Leftarrow\)) 若 \(w_p\ge5\)，则 \(P_1^3\equiv1\pmod{p^5}\)，又 \(Q_1\equiv P_1^3\pmod{p^5}\)，故 \(Q_1\equiv1\pmod{p^5}\)。
   - (\(\Rightarrow\)) 若 \(c_p\ge5\)，则 \(Q_1\equiv1\pmod{p^5}\)；由 (4.15) \(P_1^3\equiv1\pmod{p^5}\)；因 \(P_1^2+P_1+1\equiv3\) 是单位，得 \(P_1\equiv1\pmod{p^5}\)，即 \(w_p\ge5\)。
3. 因而 \(c_p\ge6\Rightarrow c_p\ge5\Rightarrow w_p\ge5\)：**任何纯幂反例的底素数必为 super-Wolstenholme 素数**。
4. 若 \(p\) 是 super-Wolstenholme 素数（\(w_p\ge5\)），则由 (4.12) 与 \(P_1\equiv1\pmod{p^5}\) 可知 \(p^2\mid B_*\)。写 \(B_*=p^2c\ (c\in\mathbb Z_p)\)。又 \(w_p\ge4\Rightarrow p\mid B_{p-3}\)，故 \(p^5B_{p-3}/3\) 被 \(p^6\) 整除。于是
   \[
   P_1-1\equiv p^5\left(-c-\frac65B_{p-5}\right)\pmod{p^6}, \tag{4.16}
   \]
   \[
   Q_1-1\equiv p^5\left(-3c-\frac{42}{5}B_{p-5}\right)\pmod{p^6}. \tag{4.17}
   \]
   由 (4.17)，在 \(w_p\ge5\) 的前提下，
   \[
   c_p\ge6\iff -3c-\frac{42}{5}B_{p-5}\equiv0\pmod p
   \iff 5c+14B_{p-5}\equiv0\pmod p. \tag{4.18}
   \]
   这就是 (2.2)。它说明 \(c_p\ge6\) 不仅是“super-Wolstenholme”，还要求一个额外的 Bernoulli 同余；因此 \((\mathrm H)\) 严格弱于“无 super-Wolstenholme 素数”。

**注 4.5.2**：\(p=5\) 时 (4.14) 中的 \(24/5\) 不是 \(5\)-adic 整数，但乘出来 \(\frac{24}{5}\cdot5^5=24\cdot5^4\) 仍是整数；数值上 \(Q_1\equiv P_1^3-\frac{24}{5}5^5B_0\pmod{5^6}\) 也成立（`verification_pge5.txt`），但 \(Q_1\not\equiv P_1^3\pmod{5^5}\)。因此所有用 (4.15) 的结论只对 \(p\ge7\) 陈述，\(p=5\) 单独由 §4.3 处理。

### 4.6 无条件范围 \(p<10^{11}\)：定理 2.5 的证明

设 \(p<10^{11}\) 为素数。

- 若 \(p=2,3\)，已由定理 2.1、2.2 对所有 \(a\) 证明。
- 以下设 \(p\ge5\)。
- 由 (T4)，小于 \(10^{11}\) 的 Wolstenholme 素数只有 \(p=16843\) 和 \(p=2124679\)。
- 对其余所有 \(p<10^{11}\)，\(p\nmid B_{p-3}\)，由 (4.9) 得 \(c_p=3<6\)。
- 对 \(p=16843,2124679\)，我们用模 \(p^8\) 的乘积直接计算 \(Q_1=\binom{3p-1}{p-1}\) 与 \(P_1=\binom{2p-1}{p-1}\)（见 `verify_pge5.py`，输出 `verification_pge5.txt`）：
  \[
  \begin{array}{c|cc|cc}
  p & v_p(Q_1-1)=c_p & v_p(P_1-1)=w_p & (Q_1-1)/p^4\bmod p & (\binom{3p}{p}-3)/p^4\bmod p\\\hline
  16843 & 4 & 4 & 9969 & 13064\\
  2124679 & 4 & 4 & 623764 & 1871292
  \end{array}
  \]
  二者均有 \(c_p=4<6\)，且 \(w_p=4<5\)（不是 super-Wolstenholme）。
- 因此对所有素数 \(p<10^{11}\) 都有 \(c_p<6\)。由定理 2.3(4)，对所有 \(a\ge2\)，\(p^{3a}\nmid x_a-3\)。

证毕。\(\square\)

**数值交叉核对**：脚本 `verify_pge5.py` 还对全部 \(p<25000\) 的 \(2760\) 个素数直接计算了 \(c_p\) 与 \(w_p\)：除 \(p=16843\) 为 \(c_p=w_p=4\) 外，其余全部为 \(3\)；没有发现 \(c_p\ge5\) 的素数。这与 (T4) 及 \(p<25000\) 范围内无其他 Wolstenholme 素数一致。两个例外素数的首项系数 \(13064,1871292\) 也与公开记录一致（见 §7 备注）。

---

## 5. 条件性结论与反例的精确位置

### 5.1 假设 \((\mathrm H)\)

令
\[
(\mathrm H):\qquad \forall\,\text{素数 }p\ge5,\qquad c_p=v_p\!\left(\binom{3p}{p}-3\right)<6.
\]
由定理 2.3，\((\mathrm H)\) 等价于：

> 对每个素数 \(p\ge5\)，不存在任何 \(a\ge2\) 使 \(p^{3a}\mid\binom{3p^a}{p^a}-3\)；等价地，\(p^2\) 不是反例。

因此：
- **若 \((\mathrm H)\) 成立**，则结合 \(p=2,3\) 的定理，主猜想对所有纯幂 \(n=p^a\ (a\ge2)\) 成立。
- **若 \((\mathrm H)\) 不成立**，即存在 \(p\ge5\) 使 \(c_p\ge6\)，则由定理 2.3，\(n=p^2\) 是主猜想的反例。

即：
\[
\boxed{\text{纯幂情形存在反例}\iff\text{存在素数 }p\ge5\text{ 使 }c_p\ge6\iff\text{存在平方反例 }p^2.}
\]

### 5.2 由 McIntosh 猜想推出 \((\mathrm H)\)

McIntosh 的 super-Wolstenholme 素数猜想断言：对所有素数 \(p\ge5\)，\(w_p=v_p(\binom{2p-1}{p-1}-1)\le4\)（不存在 super-Wolstenholme 素数）。由推论 4.5.1(1)，此时 \(c_p=w_p\le4<6\)（\(p=5\) 时 \(c_p=3\)）。故
\[
\text{McIntosh 猜想}\ \Longrightarrow\ (\mathrm H)\ \Longrightarrow\ \text{纯幂情形主猜想}.
\]
注意反向不成立：\((\mathrm H)\) 只要求 \(c_p<6\)，允许 \(w_p=5\) 且 \(c_p=5\) 的 super-Wolstenholme 素数存在（甚至允许 \(w_p\ge5\) 但 \(c_p=5\)）。所以我们的 \((\mathrm H)\) 严格弱于 McIntosh 猜想，是一个更弱的充分条件。

### 5.3 若反例存在，它必须满足什么

由 §4.5，若纯幂反例存在，则存在素数 \(p\) 满足：

1. \(n=p^2\) 是反例（定理 2.3）；
2. \(p>10^{11}\)（定理 2.5）；
3. \(w_p\ge5\)，即 \(p\) 是 super-Wolstenholme 素数（推论 4.5.1(3)）；
4. 若进一步 \(p\ge7\)，令 \(B_*=B_{p^3-p^2-2}=p^2c\ (c\in\mathbb Z_p)\)（这由 \(w_p\ge5\) 自动成立），则
   \[
   5c+14B_{p-5}\equiv0\pmod p. \tag{5.1}
   \]

目前不知道是否存在满足 (2)–(5.1) 的素数 \(p\)。特别地，即使存在 super-Wolstenholme 素数，也未必自动是反例底数；还须满足 (5.1)。

---

## 6. 数值验证汇总

所有脚本与本报告同目录，输出见对应 `.txt` 文件。

| 脚本 | 输出 | 验证内容 | 结果 |
|---|---|---|---|
| `verify_p2.py` | `verification_p2.txt` | \(p=2\)：精确 `math.comb` \(a=1..12\)；模 \(2^{12}\) 递推 \(a=1..16\) | 全部 \(x_a\equiv7\pmod8\)，\(v_2(x_a-3)=2\) |
| `verify_p3_elementary.py` | `verification_p3_elementary.txt` | 引理 A、B（\(a=2..10\)）；\(Q_2\) 精确值；\(x_a\bmod3^{20}\)（\(a=1..8\)） | 全部通过；\(v_3(x_a-3)=4\)，\(v_3(x_a-x_1)=7\ (a\ge2)\) |
| `verify_p3.py` | `verification_p3.txt` | 更强同余 \(Q_m\equiv1+3^{3m}\pmod{3^{3m+1}}\)（\(m=1..10\)）；\(v_3(x_a-3)=4\)（\(a=1..10\)，模 \(3^{40}\)）；精确 `math.comb` \(a=1..8\) | 全部通过 |
| `verify_pge5.py` | `verification_pge5.txt` | (A) (4.14) 对 \(p=5,7,\dots,47\) 模 \(p^6\)；(B) \(p=5,7,11\) 的 Jacobsthal 同余与 \(c_p=3\)（\(a\le5\)）；(C) \(p=16843,2124679\) 的 \(c_p=w_p=4\) 及首项；(D) \(p<25000\) 全素数扫描 \(c_p=w_p\) | 全部通过；仅 \(16843\) 的 \(c_p=w_p=4\)，其余 \(3\) |
| `cprime.py`（继承） | — | 已知 Wolstenholme 素数处 \(v_p(Q_1-1)=4\) 与 \(B_{p-3}\) 关系 | 与 (C) 一致 |
| `verify_ht43.py`（继承） | — | (4.4) 在 \(p=5,7\) 模 \(p^6\) 的直接核对 | `match=True` |

补充说明：
- 共享简报 §2.3 已记录 \(n\le10000\) 精确验证通过；本报告不重复该计算。
- (A) 中 \(p=5\) 的 \(Q_1\equiv P_1^3\pmod{p^5}\) 不成立（实际 \(v_5(Q_1-P_1^3)=4\)），脚本已单独标注；所有使用 (4.15) 的推导只对 \(p\ge7\)。
- 公开的 OEIS A005809 攻坚记录（§7）给出两个 Wolstenholme 素数处 \((\binom{3p}{p}-3)/p^4\bmod p\) 为 \(13064\)、\(1871292\)，与本报告 (C) 的结果一致；其还记录 \(p\le25000\) 无其他素数满足模 \(p^4\) 条件，与本报告 (D) 一致。

---

## 7. 与已知结果的关系

1. **正向（素数）方向**：\(p\ge5\) 时 \(\binom{3p}{p}\equiv3\pmod{p^3}\) 是 Wolstenholme/Glaisher/Ljunggren 型已知结果（Meštrović 综述 (35)）；\(p=3\) 时 \(\binom93-3=81\) 被 \(27\) 整除；\(p=2\) 不是奇素数且 \(12\) 不被 \(8\) 整除。本报告只处理合数纯幂方向。

2. **Jacobsthal–Kazandzidis 同余**是纯幂归约的核心工具：它把 \(x_a\) 模 \(p^{3a}\) 钉在 \(x_{a-1}\) 上，从而把任意 \(a\ge2\) 的纯幂问题归约到 \(x_1\) 模 \(p^6\) 的信息。本报告 §4.2 的归约本质上就是这一同余（对 \(n=3,m=1\)）的直接推论，并与公开 OEIS A005809 攻坚中的“prime-power core”（R2.H1）一致。

3. **Wolstenholme 素数**：由 Glaisher 同余，\(c_p=3\) 对所有非 Wolstenholme 素数成立；只有 Wolstenholme 素数可能使 \(c_p\ge4\)。因此 Booker–Hathi–Mossinghoff–Trudgian 的 \(10^{11}\) 搜索直接给出我们的无条件范围 \(p<10^{11}\)。

4. **Helou–Terjanian (2008)** 的 \(p^6\) 同余给出精确关系 (4.14)，从而给出 \(c_p\ge5\iff w_p\ge5\) 以及反例所需的额外 Bernoulli 条件 (2.2)/(5.1)。这把“纯幂反例”从“Wolstenholme 素数”进一步收紧到“super-Wolstenholme 素数 + 一个额外同余”，但仍不足以无条件排除。

5. **McIntosh (1995)** 的 super-Wolstenholme 素数不存在性猜想（公开未解）严格强于我们的 \((\mathrm H)\)，故本报告的条件性结论可在该猜想下成立。

6. **公开工作记录（非同行评议数据，仅作参考）**：OEIS A005809 的公开攻坚页面（`https://lefttosolve.com/p/oeis-a005809/agent.txt`，2027-01-01 访问）记录：
   - 核心子问题 R2.H1：\(\forall p\ge5\) 素数，\(\binom{3p}{p}\not\equiv3\pmod{p^6}\)，列为 open；
   - 其归约亦为：\(p\) 为 Wolstenholme 且 \(\binom{3p}{p}\equiv3\pmod{p^6}\)；
   - 两个已知 Wolstenholme 素数“fail mod \(p^5\)”，首项系数 \(13064,1871292\)；
   - “\(n=3^k\) gives \(C(3n,n)\equiv84\pmod{243}\)”作为私有/未形式化记录。
   本报告独立严格证明了该 \(p=3\) 结论（定理 2.2），并独立验证了两个首项系数与 \(p<25000\) 扫描。该页面是公开协作记录而非正式文献，其内容不构成本报告证明的依据。

---

## 8. 证明缺口与严格性说明

1. **\(p=2\)**：严格证明。依据共享简报中已完成的 Lean 定理 \(\binom{3\cdot2^a}{2^a}\equiv7\pmod8\)；本报告做了广泛数值复核。若需要完全自包含，可补一个模 \(8\) 的初等证明（未在本报告展开）。
2. **\(p=3\)**：严格证明，见 §3。证明只用到：
   - 模 \(9\) 的单位类求和（引理 A）；
   - 有限乘积展开与赋值估计（引理 B）；
   - \(Q_2\) 的六因子有理数直接计算（引理 C）；
   - 赋值三角形不等式（引理 D）。
   证明中所有“\(\equiv\)”均在 \(\mathbb Z_3\) 中理解（分母与 \(3\) 互素）。无未证引理。尚未 Lean 化；但证明结构是模 \(3^7\)（甚至模 \(3^5=243\)）的有限初等计算，适合形式化。
3. **\(p\ge5\) 的归约与 \(c_p\) 判定**：严格证明，依赖文献定理 (T1)–(T3) 与直接计算。我们对 (T3) 的应用做了数值核对（\(p=5,7,\dots,47\) 模 \(p^6\) 全部吻合；\(p=37\) 处 \(37\mid\operatorname{num}(B_{32})\) 导致 \(v_{37}(Q_1-P_1^3)=6\)，与 (4.14) 一致）。
4. **\(p<10^{11}\) 的无条件范围**：严格证明，依赖公开定理 (T4) 与两个例外素数的直接计算。除文献定理外无其他假设。
5. **所有 \(p\ge5\) 的无条件结论**：**未证明**。缺口精确地是假设 \((\mathrm H)\)：\(\forall p\ge5,\ c_p<6\)。它等价于“所有纯幂不是反例”（定理 2.3），也等价于公开的 R2.H1。已知：
   - \((\mathrm H)\) 对 \(p<10^{11}\) 成立；
   - McIntosh 猜想 \(\Rightarrow(\mathrm H)\)；
   - 若 \((\mathrm H)\) 失败，则 \(p^2\) 是反例，且 \(p\) 必须是 super-Wolstenholme 素数并满足 (5.1)。
   没有找到满足条件的 \(p\)，也没有发现反例。不能把上述条件性结论表述为已证明主猜想的 \(p\ge5\) 纯幂分支。
6. **未考察的方向**：本报告只研究 \(n=p^a\) 纯幂；混合素因子 \(n\) 的合数分支、\(p=3\) 的非纯幂分支、\(q=5\) 的混合分支均不在本报告范围内。

---

## 9. 下一步建议

1. **攻克 \((\mathrm H)\) / R2.H1**：证明对所有素数 \(p\ge5\) 有 \(c_p<6\)，或寻找满足 \(c_p\ge6\) 的素数。由于 \(c_p\ge6\Rightarrow w_p\ge5\)（super-Wolstenholme），可先研究 super-Wolstenholme 素数：
   - 由 (4.12)，\(w_p\ge5\iff p^2\mid B_{p^3-p^2-2}\)（在 \(p\ge7\) 下；注意 \(p\mid B_{p-3}\) 由 Kummer 同余 \(3B_*\equiv2B_{p-3}\pmod p\) 自动得到）；
   - 再结合 (5.1) \(5c+14B_{p-5}\equiv0\pmod p\) 筛选。
   这给出一个纯 Bernoulli 数的判据，可用来设计比直接计算 \(Q_1\bmod p^6\) 更快的搜索/验证。
2. **搜索策略**：\(c_p\ge6\) 首先要求 \(p\) 为 Wolstenholme 素数。可沿用 Booker–Hathi–Mossinghoff–Trudgian 的方法搜索 \(p\mid B_{p-3}\) 到 \(10^{11}\) 以上；一旦找到新的 Wolstenholme 素数 \(p\)，立即计算 \(Q_1\bmod p^6\)（等价于检查 \(c_p\ge6\)）以及 \(P_1\bmod p^5\) 判断是否 super-Wolstenholme。对已知两个 Wolstenholme 素数已确认 \(c_p=w_p=4\)。
3. **Lean 形式化**：
   - \(p=2\) 已有 Lean 证明；
   - 本报告 §3 的 \(p=3\) 证明只涉及模 \(3^7\) 的单位乘积与有限计算，建议在 Lean 中对固定模 \(3^7\)（或 \(3^5=243\)）形式化：定义 \(U_a\)、\(Q_a\) 的模逆乘积，证明 \(H_1^{(a)}\equiv0\pmod{3^a}\)、\(Q_a\equiv1\pmod{3^{2a}}\)、\(Q_2\) 的精确值，归纳得 \(x_a\equiv84\pmod{3^7}\)，从而 \(v_3(x_a-3)=4\)。这可把共享简报中“纯 \(3\) 幂尚未 Lean 化”补齐。
   - \(p\ge5\) 若要形式化，需要先在 Mathlib 中建立 Jacobsthal–Kazandzidis 同余 (4.2) 的 \(n=3,m=1\) 特例（或引用已有项目引理），之后定理 2.3 是纯初等赋值推理，\(( \mathrm H)\) 可作为显式假设保留。
4. **理论方向**：寻找 \(p^2\mid B_{p^3-p^2-2}\) 或 (5.1) 的不可能性（哪怕仅对 super-Wolstenholme 素数），或证明更弱的 \((\mathrm H)\)；这属于 Bernoulli 数高阶不规则对/\(p\)-adic \(L\)-函数零点课题，短期内可能仍开放。
5. **与其他分支合并**：本报告已无条件排除所有 \(p<10^{11}\) 的纯幂以及所有 \(2^a,3^a\)；主报告在讨论合数分支时可将纯幂部分引用本报告，并把剩余开放核心明确写为 \((\mathrm H)\)（或 McIntosh 猜想）。

---

## 10. 文件清单

本目录贡献/使用文件：

| 文件 | 说明 |
|---|---|
| `REPORT.md` | 本报告 |
| `verify_p2.py`, `verification_p2.txt` | \(p=2\) 数值复核 |
| `verify_p3_elementary.py`, `verification_p3_elementary.txt` | §3 初等证明的引理与结论检查 |
| `verify_p3.py`, `verification_p3.txt` | \(p=3\) 更强同余 \(Q_m\equiv1+3^{3m}\pmod{3^{3m+1}}\) 及精确/模检验 |
| `verify_pge5.py`, `verification_pge5.txt` | \(p\ge5\)：(4.14)、Jacobsthal、两个 Wolstenholme 素数、\(p<25000\) 扫描 |
| `cprime.py`, `check_Q2_lead.py`, `exp1.py`, `exp2.py`, `verify_ht43.py`, `verify_all.py`, `verification_log.txt`, `run_verify_all.out` | 前一子智能体留下的分析/核对脚本与日志（本报告使用并复核了其中相关结论） |
| `mestrovic.txt`, `mestrovic.html`, `mestrovic.pdf` | Meštrović 综述（arXiv:1111.3057）[1] |
| `hathi.txt`, `hathi.pdf` | Booker–Hathi–Mossinghoff–Trudgian（arXiv:2101.11157v2）[2] |

---

## 参考文献

[1] R. Meštrović, *Wolstenholme's theorem: Its generalizations and extensions in the last hundred and fifty years (1862–2012)*, arXiv:1111.3057v2, 2011. 特别见 §6，式 (35), (37)–(39), (43), (44)。https://arxiv.org/abs/1111.3057

[2] A. R. Booker, S. Hathi, M. J. Mossinghoff, T. S. Trudgian, *Wolstenholme and Vandiver primes*, Ramanujan J. 58 (2022), 913–941; arXiv:2101.11157v2. 特别见 (1.1), (1.2), Theorem 1.1。https://arxiv.org/abs/2101.11157

[3] C. Helou, G. Terjanian, *On Wolstenholme's theorem and its converse*, J. Number Theory 128 (2008), no. 3, 475–499, doi:10.1016/j.jnt.2007.06.008. Proposition 2(1)（即综述[1]的 (43)）。

[4] R. R. Aidagulov, M. A. Alekseyev, *On p-adic approximation of sums of binomial coefficients*, J. Math. Sci. 233:5 (2018), 626–634; arXiv:1602.02632v2. Corollary 2。https://arxiv.org/abs/1602.02632

[5] V. Brun, J. O. Stubban, J. E. Fjeldstad, R. Tambs Lyche, K. E. Aubert, W. Ljunggren, E. Jacobsthal, *On the divisibility of the difference between two binomial coefficients*, Den 11te Skandinaviske Matematikerkongress, Trondheim, 1949, 42–54, Johan Grundt Tanums Forlag, Oslo, 1952. （Ljunggren–Jacobsthal 同余）

[6] R. J. McIntosh, *On the converse of Wolstenholme's theorem*, Acta Arith. 71 (1995), 381–389. （super-Wolstenholme 素数猜想）

[7] J. W. L. Glaisher, *Congruences relating to the sums of products of the first \(n\) numbers and to other sums of products*, Quart. J. Pure Appl. Math. 31 (1900), 1–35; *On the residues of the sums of products of the first \(p-1\) numbers, and their powers, to modulus \(p^2\) or \(p^3\)*, Quart. J. Pure Appl. Math. 31 (1900), 321–353. （Glaisher 同余；转引自 [2] 的 (1.2)）

[8] OEIS A005809, *a(n) = binomial(3n,n)*；Gary Detlefs 于 2013-03-23 提出的猜想。https://oeis.org/A005809

[9] 公开工作记录（非同行评议数据）：Left to Solve, OEIS A005809 攻坚页面，`https://lefttosolve.com/p/oeis-a005809/agent.txt`（2027-01-01 访问）。仅用于交叉核对归约与数值，不作为证明依据。
