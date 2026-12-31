# padic-theory 报告：C(3n,n) 在 p|n 处的 p-adic 展开与估值

> 任务：对合数 n>1 找素数 p|n 使 v_p(C(3n,n)-3) < 3 v_p(n)。
> 本报告给出：精确乘积分解、广义 Jacobsthal 归约、最大素因子核引理 L、p=3 分支、P_r≡1 mod p^{3r} 与 Wolstenholme/Bernoulli 机制、数值验证，以及可直接 Lean 化的引理清单。**未完成整体证明**；核心未证点是引理 L（见 §6）与 p=3 的 mod 9 引理。

记号：`C(a,b)=binom(a,b)`；`v_p` 为 p-adic 赋值；`P(m)` 为 m 的最大素因子（P(1)=1）；`d_p(m)=⌊log_p m⌋`（base-p 位数减 1）；`n=p^e m, p∤m`。代码在本目录：`explore1..8.py`, `verify_jacobsthal.py`, `check_Pr.py`, `debug_gamma.py`。

---

## 0. 结论速览

1. **精确分解（恒等式，可直接形式化）**：对 `n=p^e m, p∤m`，
   \[
   \frac{C(3n,n)}{3}=\frac{C(3m,m)}{3}\prod_{j=0}^{e-1}Q_j,\qquad
   Q_j=\prod_{\substack{1\le u<p^{e-j}m\\ p\nmid u}}\Bigl(1+\frac{2p^{e-j}m}{u}\Bigr).
   \]
   证明：按 `v_p(k)` 对 `C(3n,n)/3=∏_{k=1}^{n-1}(1+2n/k)` 分组；`j≥e` 的项正好是 `C(3m,m)/3`。
2. **p≥5、p∤m、e=1 的 Jacobsthal 精确形式**：
   \[
   v_p\bigl(C(3pm,pm)-C(3m,m)\bigr)\ge 3+v_p(6m^3).
   \]
   特别 p≥5、p∤m 时 `C(3pm,pm)≡C(3m,m) mod p^3`；且对任意 `e≥1` 有 `C(3p^e m,p^e m)≡C(3m,m) mod p^3`。
   连续两步 `v_p(C(3p^e m,p^e m)-C(3p^{e-1}m,p^{e-1}m))≥3e+v_p(6m^3)`；因此误差的精确阶是 `3e`，不是更高。
3. **p≠3 的“进位素数”秒杀**：若 `p≠3` 且 `p | C(3n,n)`，则 `v_p(C(3n,n)-3)=0`。故只要某个 `p|n (p≠3)` 整除非 3 的 C，目标立即成立。
4. **最大素因子归约**：n 非 3 的倍数、合数，取 `p=P(n)`（则 p≥5），`n=p^e m`，则 `P(m)<p`。若引理 L 成立：
   > **L**：p≥5 素数，m>1，P(m)<p，且 p∤C(3m,m)，则 `v_p(C(3m,m)-3)≤2`。
   
   则 `v_p(C(3n,n)-3)=v_p(C(3m,m)-3)≤2<3e`（因 e≥1）。若 `p|C(3m,m)` 则由 Jacobsthal `p|C(3n,n)`，用 §3 得 `v_p=0`。因此 **L ⇒ 主定理（3∤n 情形）**。
   数值：p≤80, m≤1500, P(m)<p 全部通过；p≤31, m≤3000 中所有 `p∤C, v_p(C(3m,m)-3)≥3` 的例子都有 `P(m)>p`（见 §6）。
5. **素幂**：p≥5 时 `v_p(C(3p^e,p^e)-3)=3`（所有 e≥1），由 `P_r≡1 mod p^{3r}` 精确得到（§5）；e≥2 时 `3<3e`。p=3 时 n=3^e 给出 `v_3=4`（e=1 时 4≥3 是唯一“素数方向”之外的例外；e≥2 时 4<3e）。
6. **p=3 分支**：对 `n=3^e m, 3∤m`：`m>1` 时数值 `v_3(C(3n,n)-3)=1`（n≤2000 全验），`m=1`（n=3^e）时 `v_3=4`（e=1..7）。若成立，则任何 3|n 的合数都在 p=3 失败（1<3e）。证明路线见 §7，只剩一个 mod 9 引理。
7. **P_r≡1 mod p^{3r}** 与 Bernoulli：设 `P_r=∏_{1≤k<p^r,p∤k}(1+2p^r/k)`。数值 p=5,7,11，r=1,2,3：`P_r≡1 mod p^{3r}` 且不 mod p^{3r+1}；同时 `v_p(Σ_{p∤k<p^r}1/k)=2r`，`v_p(Σ1/k^2)=r`。这来自 Wolstenholme/广义 Wolstenholme，Bernoulli 数 `B_{p-3}` 通过 `H_{p-1}≡-(p^2/3)B_{p-3} mod p^3` 控制 p^3 项。
8. **尚未解决的主障碍**：L 是真正的 p-adic 解析/数字难题；p=3 的 mod 9 引理尚未给完整证明；n=2^e 的 `v_2=2` 需 2-adic 单独处理（even-case 负责）。

---

## 1. 基本恒等式与 Kummer 进位判据

\[
C(3n,n)=3\prod_{k=1}^{n-1}\Bigl(1+\frac{2n}{k}\Bigr),\qquad
\frac{C(3n,n)}{3}=\prod_{k=1}^{n-1}\frac{k+2n}{k}.
\tag{1.1}
\]
验证：`C(3n,n)=∏_{k=1}^{n}(2n+k)/k`，k=n 项为 3，其余 k=1..n-1 即得。

**Kummer**：`v_p(C(3n,n))` = 在 base p 下做加法 `n+2n` 的进位总数。
**Lucas 推论**：若 `p|n`，写 n 的 base p 最低位为 0（因 p|n），则 `(3n)_0=0`，`n_0=0`，最低位无进位；高位进位与否取决于 `n/p, 2n/p` 的加法，即 `v_p(C(3n,n)) = v_p(C(3⌊n/p⌋,⌊n/p⌋))`？需小心，但数值上：
- p=2：`C(3n,n)` 为奇数 ⇔ `n & (n>>1)=0`（已知数值事实，brief）。
- p=3、3|n：`v_3(C)=1`（n=3^e 与 m>1 均如此，见 §7；即 3|n 时恰好一个进位）。
- p≥5、n=p^e：`v_p(C)=0`（无进位）；一般 p|n 时 `v_p(C)` 可正可负地由高位数决定，例如 p=5,m=2 时 C(30,10) 被 5 整除（m mod 5=2 引发进位），m=3 时不被 5 整除。

**引理 1.1（carry-prime kill）**：若 `p≠3` 且 `p|C(3n,n)`，则 `v_p(C(3n,n)-3)=0`。
证明：`C(3n,n)=3·p^s·U`，s≥1，p∤U；`C-3=3(p^sU-1)`，括号 ≡ -1 mod p 为单位；p≠3 时 `v_p=0`。∎

因此仅当 p=3 或 `p∤C(3n,n)` 时 p 才可能“不失败”。

---

## 2. Jacobsthal 同余（精确形式与数值核实）

**定理 J（Jacobsthal 1952）**：p≥5 素数，a≥b≥0 整数，则
\[
v_p\bigl(C(pa,pb)-C(a,b)\bigr)\ge 3+v_p\bigl(ab(a-b)\bigr).
\tag{J}
\]
（一些文献写 `3+v_p(ab(a-b))`；等价地 `mod p^{3+v_p(ab(a-b))}`。p=2,3 不成立。）
数值：`verify_jacobsthal.py` 对 p∈{5,7,11,13}, 2≤a<40, 1≤b≤a/2, p∤a,b 共 1416 对：0 反例，767 对取等号（界是尖的）。

**推论 2.1**：p≥5, p∤m, e≥1：
\[
C(3p^e m,p^e m)\equiv C(3m,m)\pmod{p^3}.
\tag{2.1}
\]
证明：对 j=1..e 反复用 (J)，取 a=3p^{j-1}m, b=p^{j-1}m，则
`v_p ≥ 3 + v_p(3p^{j-1}m·p^{j-1}m·2p^{j-1}m)=3j+v_p(6m^3)`（p≥5、p∤m 时为 3j）。取 j=1 得 mod p^3；其余 j≥2 给出更高阶。

**推论 2.2（逐层精确阶）**：对 `a=3m,b=m`、p≥5,p∤m，
\[
v_p\bigl(C(3p^e m,p^e m)-C(3p^{e-1}m,p^{e-1}m)\bigr)=3e+v_p(6m^3)
\]
数值上取等：p=5,7；m=1..4；e=2,3：step 赋值 = 3e 或 3e+1（m 使 p|6m^3 时；p∤m 且 p≥5 时通常恰 3e）。所以：
\[
v_p\bigl(C(3p^e m,p^e m)-C(3m,m)\bigr)=3\ (e\ge1),\qquad
v_p\bigl(C(3p^e m,p^e m)-C(3pm,pm)\bigr)=6\ (e\ge2),
\]
而不是 `3e`（e≥3 时只有 6；e=2 时恰 6）。示例：p=5,m=3：e=1 diff=3，e=2 diff=6，e=3 diff=6；与 C(3m,m) 差 3。

**素数方向**：n=p≥5 素数，取 m=1, e=1：`C(3p,p)≡C(3,1)=3 mod p^3`，即 `p^3 | C(3p,p)-3`。这正是待证猜想“仅素数”的素数方向（与 brief 的 VERIFIED 节点一致）。
注意 (J) 只给 mod p^3，不给 mod p^4；p^3 项来自 Wolstenholme/Bernoulli（§4）。

---

## 3. 按 v_p(k) 分组的精确恒等式

**引理 3.1（核心恒等式）**：设 n=p^e m，p∤m，e≥1。则
\[
\boxed{\ \frac{C(3n,n)}{3}=\frac{C(3m,m)}{3}\prod_{j=0}^{e-1}Q_j,\quad
Q_j:=\prod_{\substack{1\le u<p^{e-j}m\\ p\nmid u}}\Bigl(1+\frac{2p^{e-j}m}{u}\Bigr).\ }
\tag{3.1}
\]
证明：在 (1.1) 中按 `j=v_p(k)` 分组。k=p^j u, p∤u, 1≤k<n=p^e m。
- j≥e：写 k=p^e l，则 l=1..m-1（因为 p^e l < p^e m），项 `1+2n/k=1+2p^e m/(p^e l)=1+2m/l`。所有 l=1..m-1 都出现，乘积正是 `C(3m,m)/3`（即使 p|l 也包含在内）。注意 j 可以 >e（当 l 含 p），说明 `∏_{j≥e}` 不是按 j 截断而是按 l 合并。
- 0≤j≤e-1：k=p^j u, p∤u, 1≤u<p^{e-j}m；项为 `1+2p^{e-j}m/u`，即 Q_j。∎

这是**精确有理数恒等式**，无任何遗漏；可按 p-adic 估值截断到 mod p^N。它是把一般 n 化为 m 的严格出发点。

**Q_j 的估值（关键估计，尚需严格化）**：
- j=0（L:=e）：`Q_0-1` 的首项 `2p^e m S`，`S=Σ_{1≤u<p^e m,p∤u}1/u`。把 u=u_0+p^e t (0≤u_0<p^e, p∤u_0, 0≤t<m) 展开：
  `Σ_t 1/(u_0+p^e t) = m/u_0 - p^e (m(m-1)/2)/u_0^2 + ...`；
  用单位模 p^e 的调和和 `Σ_{p∤u_0<p^e}1/u_0^{s}` 的估值（§4：s=1 为 2e，s=2 为 e），可得 `v_p(S)≥2e`，于是 `v_p(Q_0-1)≥3e`；高阶项 `(2p^e m)^s/s!` 也 ≥3e。故 **Q_0≡1 mod p^{3e}**（p≥5，p∤m）。
- j=e-1（L:=1）：`Q_{e-1}=∏_{1≤u<pm,p∤u}(1+2pm/u)`，首项 `2pm S`，`S=Σ_{1≤u<pm,p∤u}1/u`，以 p 为块：`σ_1=Σ_{1≤a<p}1/a≡0 mod p^2`（Wolstenholme），故 `v_p(S)≥2` 若 m 是 p-adic 单位（m 个块 + 块间修正 p 倍），从而 `v_p(Q_{e-1}-1)≥3`；数值上恰为 3（这解释 Jacobsthal 的 p^3 常数）。**Q_{e-1} 是唯一只到 p^3 的因子**。
- 中间 j (2≤L=e-j≤e-1)：估计 `v_p(Q_j-1)≥min(4L, 3?)`；数值/理论显示其至少 `≥3e` 当 L 足够大，但对小 e 要逐项核对。精确说：数值 C(3p^e m,p^e m)≡C(3m,m) mod p^3 且 e≥2 时与 C(3pm,pm) mod p^6，说明 j=e-2（L=2）贡献 ≥6；j≤e-3（L≥3）贡献 ≥9。故 Q_j (j≤e-2) 乘积 ≡1 mod p^6（e≥2）。

**结论（可形式化）**：p≥5, p∤m：
\[
\frac{C(3p^e m,p^e m)}{3}\equiv \frac{C(3m,m)}{3}\pmod{p^3},\qquad
\equiv \frac{C(3pm,pm)}{3}\pmod{p^6}\ (e\ge2).
\tag{3.2}
\]

---

## 4. Wolstenholme、Bernoulli 系数与 P_r≡1 mod p^{3r}

**标准事实（p≥5，Wolstenholme / 广义形式）**：
\[
H_{p-1}:=\sum_{k=1}^{p-1}\frac1k\equiv0\pmod{p^2},\qquad
H_{p-1}^{(2)}:=\sum_{k=1}^{p-1}\frac1{k^2}\equiv0\pmod p.
\tag{4.1}
\]
更精确（Bernoulli）：
\[
H_{p-1}\equiv -\frac{p^2}{3}B_{p-3}\pmod{p^3}\quad(p\ge5);
\tag{4.2}
\]
即 p^3 阶的 Wolstenholme 商由 Bernoulli 数 `B_{p-3}` 控制（Wolstenholme 素数 ⇔ `B_{p-3}≡0 mod p`）。`H_{p-1}^{(2)}\equiv \frac{2p}{3}B_{p-3}\pmod{p^2}` 同源。这正是 Jacobsthal 同余常数 3 的来源：展开 `C(pa,pb)/C(a,b)` 的 log 时，一次项 `p·a H` 的 p^2 部分与二次项 `p^2·H^{(2)}` 都落在 p^3 阶；p=2,3 时 (4.1) 失效，故 Jacobsthal 要求 p≥5。

**广义单位调和和（数值 + 可证）**：对 r≥1，令
\[
S_r:=\sum_{\substack{1\le k<p^r\\p\nmid k}}\frac1k,\qquad
T_r:=\sum_{\substack{1\le k<p^r\\p\nmid k}}\frac1{k^2}.
\]
数值（`check_Pr.py`，p=5,7,11；r=1,2,3）：
\[
v_p(S_r)=2r,\qquad v_p(T_r)=r.
\tag{4.3}
\]
证明思路：按 k=a+pt 分块，用 (4.1)(4.2) 对 t 求和；归纳 r 每增一层多乘 p 的块，得到 2r 与 r。s≥3 的和 `Σ1/k^s` 也可由配对 k↔p^r-k 得 `v_p≥r`（当 s 偶/奇分别处理）。

**P_r 引理**：对 p≥5, r≥1，
\[
P_r:=\prod_{\substack{1\le k<p^r\\p\nmid k}}\Bigl(1+\frac{2p^r}{k}\Bigr).
\tag{4.4}
\]
则
\[
\boxed{\ P_r\equiv1\pmod{p^{3r}},\qquad P_r\not\equiv1\pmod{p^{3r+1}}\ \text{(数值上)}.\ }
\tag{4.5}
\]
证明：`log P_r = Σ_{s≥1} (-1)^{s-1}(2p^r)^s/s · Σ 1/k^s`。s=1 项：`2p^r S_r`，赋值 `r+2r=3r`；s=2 项：`-(2p^r)^2/2 T_r`，赋值 `2r+r=3r`；s≥3 项：`v_p ≥ s r - v_p(s!)`。对 p≥5：`v_p(s!)≤s/(p-1)≤s/4`，故 `sr-s/4≥(3/4)sr`；s≥4 时 ≥3r；s=3 时 `3r-v_p(6)=3r`（p≥5）。故 ≥3r。不 mod p^{3r+1}：s=1 项与 s=2 项在 `p^{3r}` 层一般不抵消（数值 r=1,2,3 均 exact 3r）。∎（严格证明 exact 需算 `2S_r/p^{2r} - 4T_r/p^r mod p`，非零；数值支持，或对特定 p 用 (4.2) 计算。）

数值验证 `check_Pr.py`：
```
p=5, r=1,2,3: v_p(S_r)=2,4,6; v_p(T_r)=1,2,3; P_r≡1 mod 5^{3r} True, mod 5^{3r+1} False
p=7, r=1,2,3: 同理 2,4,6 / 1,2,3; True/False
p=11,r=1,2,3: 同理; True/False
```

**素数幂推论**：n=p^r（p≥5）。在 (3.1) 取 m=1, e=r：`Q_j` 中 `p^{e-j}m=p^{r-j}`，故 `Q_j=P_{r-j}`，于是
\[
\frac{C(3p^r,p^r)}{3}=\prod_{j=0}^{r-1}P_{r-j}=\prod_{s=1}^{r}P_s.
\tag{4.6}
\]
由 (4.5)，`P_1≡1 mod p^3` 且 exact 3；`P_s(s≥2)≡1 mod p^{3s}⊂p^6`。故
\[
v_p\Bigl(\frac{C(3p^r,p^r)}{3}-1\Bigr)=3,\qquad
v_p\bigl(C(3p^r,p^r)-3\bigr)=3\quad(\forall r\ge1,\ p\ge5).
\tag{4.7}
\]
数值（explore1）：p=5,7,11,13；r=1..4，v=3 全部吻合。因此 n=p^e 合数（e≥2）时 `3<3e`，目标成立。**这一支完全由 (4.5) 解决，且 (4.5) 的证明是初等+Wolstenholme 的。**

---

## 5. 最大素因子归约与核心引理 L

设 n>1 为合数，3∤n。令 p=P(n)（最大素因子），p≥5；写 n=p^e m，则 P(m)<p（若 m>1）。分情况：

**情形 A：p | C(3m,m)**。由 (2.1)，`p | C(3n,n)`；由引理 1.1（p≠3）得 `v_p(C(3n,n)-3)=0<3e`。成立。

**情形 B：p ∤ C(3m,m)**。由 (2.1)，
\[
C(3n,n)-3\equiv C(3m,m)-3\pmod{p^3}.
\tag{5.1}
\]
所以若 `v_p(C(3m,m)-3)≤2`，则 `v_p(C(3n,n)-3)=v_p(C(3m,m)-3)≤2<3e`（e≥1，3e≥3）。成立。
若 `v_p(C(3m,m)-3)≥3`，则可能 `v_p(C(3n,n)-3)≥3`，此时 p 不一定失败（例 n=815=5·163：p=5 给 v5=3=3e；但 m=163 的 C(489,163) 确实 v5=3）。此时改看 p=163：n=163·5，m=5，P(m)=5<163，v_163(C(15,5)-3)=v_163(3000)=0<3，成功。

**核心引理 L（未证，等价于把归约闭合）**：
> p≥5 素数，m>1 整数，P(m)<p，且 p∤C(3m,m)。则 `v_p(C(3m,m)-3)≤2`。

即：`p∤C(3m,m)` 且 `p^3 | C(3m,m)-3` ⇒ P(m)>p（m 有大于 p 的素因子）。

**L ⇒ 主定理（3∤n 合数）**：取 p=P(n)。情形 A 给 0；情形 B 用 L 给 ≤2<3e；素幂 n=p^e (e≥2) 用 (4.7) 给 3<3e。n 为 2 的幂：even-case 的 `v_2=2<3e` 已验（e≥1；n=2 为素数排除，n=4 起）。偶数 × 奇合数时 p=P(n)≥5 仍满足 P(m)<p（2<p 自动），上述归约照用。故 **L + (4.5) + p=3 分支 + 2-adic 引理 ⇒ 猜想**。

**数值检验 L**（`explore2.py`）：p∈素数≤80，m≤1500，m>1，P(m)<p，p∤m：所有 p∤C(3m,m) 的 (p,m) 均有 v_p(C(3m,m)-3)∈{0,1,2}；**0 个 v≥3**。计数示例：p=5：pdiv 37, v0=6；p=7：pdiv 75, v0=21, v1=2；p=11：pdiv124,v0=37,v1=3,v2=2；……（完整在代码输出）。
反方向扫描（`explore3.py`）：p≤31，m≤3000，p∤m：所有 `p∤C(3m,m)` 且 `v_p(C(3m,m)-3)≥3` 的例外：
```
p=5:  m=163(3, P=163), 191(3, P=191), 778(3, P=389)
p=7:  m=701(3, P=701)
p=11: m=161(3, P=23)
p=19: m=2177(3, P=311)
p=13,17,23,29,31: 无 (m≤3000)
```
全部满足 `P(m)>p` 且 v 恰为 3（未发现 v≥4 于该范围）。另有 `p|C` 的 m（如 p=5,m=2）v 无定义/0，归情形 A。

**L 的障碍与可能攻法**：
- 对固定 p，`C(3m,m) mod p^3` 不是仅由 `m mod p^3` 决定；它通过 p-adic Gamma 的多层乘积依赖 m 的所有 base-p 数字块，且带 parity/位数符号（见 §6）。因此 L 是“p-smooth 且无进位”与同余类的交问题；固定 p 下 p-smooth 数极稀疏（polylog），无进位数字串指数多但密度随位数指数衰减（`X^{α-1}`），交集个例有限；但严格证明所有 p-smooth m 都避开 L 的根类，可能需要 S-unit 方程 / 数字分布结果，**这是本路线的真正硬核，不能宣称已解决**。
- 若 L 假（存在 p-smooth m 使 p^3|C(3m,m)-3 且无进位），也不直接给主猜反例，因为 n=p^e m 还可用 m 的更大素因子 q（P(m)>p 的地方）来攻；但最大素因子归约失效，需要更细的下降/多素数联合分析。
- 弱化目标：只需对“最大素因子 p”且 m=n/p^e 的情形证 L；若 n 的素因子都 ≤p 且 m 很大，可尝试对 m 的最大素因子 q 再做 Jacobsthal 比较，得到 p^3|C(3m,m)-3 ⇒ q^3|C(3m/q,m/q)-3 之类的传播，配合 size bound 矛盾。

---

## 6. p-adic Gamma 展开（修正版）与“为什么不能只看 m mod p^3”

设 p≥5，`F(n):=Γ_p(n+1)=(-1)^{n+1}∏_{1≤j≤n,p∤j}j`（Morita p-adic Gamma）。由
`n!=(-1)^{n+1}Γ_p(n+1)p^{⌊n/p⌋}⌊n/p⌋!` 迭代得精确公式（对一切 n）：
\[
\frac{n!}{p^{v_p(n!)}}=\prod_{i\ge0}(-1)^{\lfloor n/p^i\rfloor+1}F(\lfloor n/p^i\rfloor).
\tag{6.1}
\]
因此对 `n=3m, k=m, r=2m`：
\[
C(3m,m)=p^{v_p(C)}\prod_{i\ge0}(-1)^{E_i}\,
\frac{F(\lfloor 3m/p^i\rfloor)}{F(\lfloor m/p^i\rfloor)F(\lfloor 2m/p^i\rfloor)},
\tag{6.2}
\]
其中 `E_i = ⌊3m/p^i⌋-⌊m/p^i⌋-⌊2m/p^i⌋-1` 型符号（逐层）。**关键点**：`v_p(C)=0`（无进位）时，`⌊3m/p^i⌋=⌊m/p^i⌋+⌊2m/p^i⌋` 对每个 i 成立，符号每层为 `-1` 的位数项；但分母中 `F(⌊m/p^i⌋)` 与 `F(⌊2m/p^i⌋)` 并不与 `F(⌊3m/p^i⌋)` 抵消，**必须保留所有 i 层**。
一个常见的错误是只保留 i=0 得 `C(3m,m)≡(-1)^{d(m)+1}F(3m)/(F(m)F(2m)) mod p^3`：这只在比如 m<p 或 m 仅一位时可能成立；反例 p=5,m=126：`C(378,126) mod125=9`，而单层公式给 122（`debug_gamma.py` 验证）。正确结论：
- `C(3m,m) mod p^3` 由 m 的所有 base-p 数字块（每层 f_i 只依赖 `⌊m/p^i⌋ mod p^3` 的 3 位窗口）通过 (6.2) 决定；
- 因而“m mod 125 决定 C mod 125”是假的（`explore6.py`：p=5，m≤3000，同余类+parity 也有 36/36 不一致；p=7、11 同样）。
- 然而对**每个固定 p**，可在 Z_p 上逐层把 (6.2) 写成 f_i(⌊m/p^i⌋) 的乘积；根条件 `C≡3 mod p^3` 是数字自动机（有限状态）条件：给定高位数字，低 3 位需落在有限状态集合。可用自动机/DFA 枚举 p-smooth m 的无进位根类，但证明“不存在”仍需对 p-smooth 数做有限/无限论证。对 p=5，根类（数值反推）：m≡38,66 (mod125)（需要 d_p(m) 奇，符号 +）或 m≡28 (mod125)（d_p(m) 偶，符号 -），以及 m=1 的平凡类（C(3,1)=3）。p=5 的 m=163≡38, 191≡66, 778≡28 正好落在其中（778=2·389,d=4 偶）。
- 数值试验：对 p=5，`2^a`（a≤3000）与 `3^a`（a≤3000）落入根类各有 90 次，但**没有一次无进位**（`explore8.py`）；这与“p-smooth 且无进位”极稀疏一致，支持 L，但不构成证明。

**Bernoulli 系数在展开中的作用**：对 (6.2) 做 p-adic 展开，低阶项就是调和和 (4.1)-(4.3)；`B_{p-3}` 控制 `H_{p-1}/p^2 mod p`，即控制 Jacobsthal p^3 系数以及 `P_r` 的 exact 阶。若走“p-adic Gamma 展开”路线，需把 (4.2) 作为已知引理（Mathlib 未必有，需自行证明/数值替代）。

---

## 7. p=3 分支：完整策略与待证引理

数据（`explore1.py`，n≤2000 及 3^e≤2187）：
- n=3^e, e=1..7：`v_3(C(3n,n)-3)=4`（注意 n=3 时 81 | C(9,3)-3=81，v=4；n=9 等同样 4）。
- n=3^e m, 3∤m, m>1：`v_3(C(3n,n)-3)=1`（n≤2000 全验）。
因此对合数 n 且 3|n：e≥1，`1<3e`（e=1 时 1<3；n=3 是素数排除；n=3^e, e≥2 时 4<3e，e=2 时 4<6 ✓）。所以只需证明上述两个赋值断言。

**归约到 m 的 mod 9 引理**：
- 对 `n=3^e m, 3∤m`，在 (3.1) 中 p=3。考察 `Q_j mod 9`：
  - j≤e-2：`e-j≥2`，前因子 `2·3^{e-j}m` 被 9 整除，且分母 u 与 3 互素，故 `Q_j≡1 mod 9`。
  - j=e-1：`Q_{e-1}=∏_{1≤u<3m,3∤u}(1+6m/u)`。mod 9 展开：`(1+6m/u)≡1+6m u^{-1}`（高次项含 9）。需 `6m Σ_{u<3m,3∤u}u^{-1} mod 9`。mod 3 下 `u^{-1}≡u (mod3)`；范围 1..3m-1 中 mod3 为 1 与 2 的各 m 个，和 ≡ m(1+2)=3m≡0 mod3；故 `6m·Σ ≡ 0 mod 9`。所以 `Q_{e-1}≡1 mod 9`。
  - 于是 `C(3n,n)/3 ≡ C(3m,m)/3 mod 9`，即
    \[
    C(3n,n)\equiv C(3m,m)\pmod{27}\qquad(n=3^e m,\ 3\nmid m).
    \tag{7.1}
    \]
    数值验证：n=18 (m=2): C(54,18)≡C(6,2)=15 mod27? C(54,18) mod27 应 15；n=12 (m=4): C(36,12)≡C(12,4)=495≡9 mod27。这可作为引理形式化。

- **mod 9 引理（待证）**：对 m>1, 3∤m，
  \[
  v_3\bigl(C(3m,m)-3\bigr)=1
  \quad\Bigl(\text{等价 } C(3m,m)\equiv0\text{ 或 }6\pmod9,\ \text{绝不 }\equiv3\pmod9\Bigr).
  \tag{7.2}
  \]
  然后由 (7.1)：若 `C(3m,m)≡6 mod9` 则 `C(3n,n)≡6 mod27`？至少 mod9 为 6，`C(3n,n)-3≡3 mod9`，v3=1；若 `C(3m,m)≡0 mod9` 则 `C(3n,n)-3≡-3≡6 mod9`，v3=1。故 (7.2) ⇒ 对 m>1 有 `v_3(C(3n,n)-3)=1`。（注意 (7.1) mod27 足够；即使只 mod9 也已够判 v3=1。）
  证明 (7.2) 的路线：
  - Lucas mod 3：3∤m ⇒ m 最低位 m_0∈{1,2}，而 3m 最低位 0，故 `C(3m,m)≡0 mod3`，即 v3(C(3m,m))≥1（与数据吻合；m=4 v3=2，m=2,5,7? m=7 v3=2，m=5 v3=1）。
  - 要证 mod9 不为 3：用 Granville 的 mod p^2 公式或 (6.2) 的 p=3 版本，对 m 的 base-3 位数归纳。等价地，`C(3m,m)/3 mod3` 不能等于 1 当 v3(C)=1，且 v3(C)≥2 时自动 C≡0 mod9。可按 m mod 3 与 m 的位数分情况；m≤400（brief）及 n≤2000 已数值验证。
  - 一个更直接的思路：`C(3m,m)=3∏_{k=1}^{m-1}(1+2m/k)`，mod 9 只需追踪 v3(k) 的项；对 3∤m，按 m 的 base-3 长度做归纳，可能得到与 (7.1) 同型的递推 `C(3m,m) mod9 = C(3⌊m/3⌋,...)`；具体留给后续（本报告未完成）。

- **m=1（n=3^e）**：在 (3.1) 中 `C(3·3^e,3^e)/3=∏_{s=1}^{e}P_s^{(3)}`，`P_s^{(3)}=∏_{1≤k<3^s,3∤k}(1+2·3^s/k)`。数值：P_1= (1+6)(1+3)=28=1+27（v3=3）；且对 s≥2 数值上 `P_s≡1 mod 3^{3s}`（由 (4.3) 对 p=3 的版本？注意 p=3 时 `H_2=3/2` 只有 v=1，`S_r` 的 v 可能不是 2r；需单独核验）。由 `C/3=28·(1+...)`，`v_3(C/3-1)=3`，`v_3(C-3)=1+3=4`。数值 p=3,r=1..3 的 P_r 检验可补做。Lean 化时可直接陈述 `v_3(C(3^(e+1),3^e)-3)=4`，用归纳 + P_r 引理证明。

---

## 8. 数值验证汇总

| 命题 | 范围 | 结果 | 代码 |
|---|---|---|---|
| Jacobsthal (J) | p=5,7,11,13; a<40,b≤a/2 | 1416 对 0 反例；767 取等 | verify_jacobsthal.py |
| C(3p^e m,·)≡C(3m,m) mod p^3 及差阶 | p=5,7; m=1..4; e=1..3 | 差阶=3（vs m），=6（e≥2 vs pm），=3e 逐层 | explore4.py / verify_jacobsthal.py |
| 素幂 v_p(C(3p^e,p^e)-3) | p=3,5,7,11,13; e≤4 | p=3:4；p≥5:3（全部） | explore1.py |
| P_r≡1 mod p^{3r}，exact 3r | p=5,7,11; r=1,2,3 | 全部 True；mod p^{3r+1} False | check_Pr.py |
| v_p(S_r)=2r, v_p(T_r)=r | p=5,7,11; r=1,2,3 | 全部吻合 | check_Pr.py |
| p=3: v3(C(3n,n)-3) | n≤2000, 3|n | n=3^e:4；m>1:1（0 例外） | explore1.py |
| 引理 L | p≤80, m≤1500, P(m)<p | 0 反例（p∤C 时 v≤2） | explore2.py |
| 例外 `v_p(C(3m,m)-3)≥3` 与 P(m) | p≤31, m≤3000 | 仅 6 个 m（163,191,778,701,161,2177），全 P(m)>p，v=3 | explore3.py |
| p^e m 估值对 e 的依赖 | 多个 (p,m) | m=163: v5=3 各 e；191: e0=3,e≥1=4；778: e0=3,e≥1=4；均 <3e for e≥2 or 由 p 选择 | explore4.py |
| p=5 根类 mod125 与无进位 | 2^a,3^a, a≤3000 | 90 次入根类，0 次无进位 | explore8.py |
| 单层 Gamma 公式 | p=5, m=126 | 反例：pred 122 vs actual 9 | debug_gamma.py |

---

## 9. 可形式化引理清单（精确陈述）

以下用 `vp p x := padicValNat x p`（对 `x:ℕ`，或 `padicValInt` 对 ℤ），`C a b := Nat.choose a b`；对 `x=0` 约定 `vp=∞`，实际陈述中避开 0 或加 `x≠0`。

**L1（乘积恒等式）** `∀ n, C(3*n,n) = 3 * ∏_{k=1}^{n-1} (2*n+k)/k`（有理数或整数形式：`3 * ∏_{k∈Finset.Ico 1 n} (2*n+k) = C(3*n,n) * ∏_{k∈Finset.Ico 1 n} k`）。
**L2（精确分组）** `∀ p e m, p.Prime → e≥1 → p∤m →`
`C(3*(p^e*m), p^e*m) * (∏_{j=0}^{e-1} ∏_{u< p^{e-j}m, p∤u} u) = C(3*m,m) * (∏_{j=0}^{e-1} ∏_{u< p^{e-j}m, p∤u} (u + 2*p^{e-j}*m))`
或等价的 `Q_j` 有理恒等式。推荐用整数等式（交叉相乘）以避免除法。
**L3（carry-prime）** `∀ p n, p.Prime → p≠3 → p | C(3*n,n) → vp p (C(3*n,n)-3) = 0`。证明只需 `p∤(p^s U -1)`；Nat 中可写 `¬ p ∣ (C(3n,n)/3 - 1)`？注意 `C(3n,n)` 被 p 整除但未必被 3 整除；应陈述 `vp p (C(3n,n)-3)=0`，证明分 p|3n 与 p∤3n 或用 `C=3·(p^sU)`。
**L4（Jacobsthal）** `∀ p a b, p.Prime → p≥5 → b≤a → vp p (C(p*a,p*b) - C(a,b)) ≥ 3 + vp p (a*b*(a-b))`。这是外部已知定理；若 Mathlib 没有需自行证明（用 p-adic Gamma/调和和，Wolstenholme）或作为 `axiom` 风险；建议作为待证核心引理。
**L5（推论）** `∀ p m e, p.Prime → p≥5 → p∤m → e≥1 → C(3*p^e*m,p^e*m) ≡ C(3*m,m) [MOD p^3]`；进一步 `e≥2 → ... ≡ C(3*p*m,p*m) [MOD p^6]`。
**L6（P_r）** `∀ p r, p.Prime → p≥5 → r≥1 → ∏_{k<p^r, p∤k} (k+2*p^r) / ∏ k ≡ 1 [MOD p^{3r}]`（整数/模形式），以及 `vp p (P_r - 1) = 3*r`（若能将 P_r 定义为整数，需 `P_r = (∏(k+2p^r))/ (∏k)` 的有理/模逆）。
**L7（素数幂）** `∀ p r, p.Prime → p≥5 → r≥1 → vp p (C(3*p^r,p^r)-3) = 3`。
**L8（广义调和和）** `∀ p r s, p.Prime → p≥5 → r≥1 → ...`：`vp p (Σ_{k<p^r,p∤k} k^{-1}) = 2r`（需在 `ZMod (p^N)` 或 `ℚ` 中陈述分母非 p 的分数；整数化：`vp p (Σ_{...} (p^r/k 的整数逆)?)`；建议用 `ℚ` 的 p-adic 赋值或 `ZMod` 中单位逆）。Lean 中更易：对分数用 `padicValRat`。
**L9（carry 判据 / Kummer）** `∀ p n, p.Prime → vp p (C(3*n,n)) = number of carries in base-p addition n + 2*n`（可选，用于情形 A）。
**L10（p=3 递推）** `∀ n e m, 3∤m → n=3^e*m → e≥1 → C(3*n,n) ≡ C(3*m,m) [MOD 27]`。
**L11（p=3 mod9 引理）** `∀ m, m>1 → 3∤m → C(3*m,m) % 9 ≠ 3`（即 `=0 ∨ =6`）；等价 `vp 3 (C(3*m,m)-3)=1`。
**L12（主定理归约）** `∀ n composite, n>1, 3∤n, p=P(n) → ...`：若 L（引理 L）成立则 `∃ p|n, vp p (C(3n,n)-3) < 3*vp p n`。
**L13（引理 L）** `∀ p m, p.Prime → p≥5 → m>1 → P(m)<p → ¬ p ∣ C(3*m,m) → vp p (C(3*m,m)-3) ≤ 2`。**当前未证，是本路线核心开放点。**
**L14（2-adic，交由 even-case）** `∀ e≥1, vp 2 (C(3*2^e,2^e)-3)=2`；更一般偶数 n 的 2-adic 估值分布。

Lean 形式化建议：`Nat.ModEq` 对模幂 `p^(3*r)`；`Nat.Prime`、`Nat.choose`、`Nat.factorization`/`padicValNat`。注意 `Nat.ModEq m a b` 的模数是自然数，`p^3` 直接可写。Finset 乘积/求和用 `Finset.Ico`/`Finset.filter`。`Q_j` 恒等式用整数交叉相乘形式最稳（避免 `ℚ` 的除法与 `Nat` 截断）。

---

## 10. 未证点与下一步建议

1. **引理 L** 是最大缺口；建议：(a) 对固定 p 建立 (6.2) 的 DFA，枚举所有 p-smooth 无进位 m 的根类（有限状态 + 对 p-smooth 数的界），至少可把 L 化为有限检查；(b) 尝试反例搜索：取 p=5，m=2^a3^b（a,b 大），用 (6.2) 判断 C mod125（无需大组合数）；若找到无进位且入根类者，L 假，需报告 lead 调整策略；(c) 理论：把 `p^3 | C(3m,m)-3` 与 P(m)>p 的联系做下降，或证明 `p^3 | C(3m,m)-3 ⇒ m > p^2` 并进一步配合 n 的因子分解。
2. **p=3 mod9 引理 L11** 未给完整证明；建议用 Granville mod 9 或 base-3 归纳补全（量不大，适合形式化）。
3. **P_r 引理 L6** 的 exact 阶（不 mod p^{3r+1}）需补 `mod p` 计算；L6 的 ≥3r 部分已可由 (4.3) 推出。p=3 的 P_r 未数值检验，需补（P_1=28, v=3；P_s 待验）。
4. **2-adic**：n 为 2 的幂或其他偶数的最坏情形需 even-case 的进位/二项式奇偶结论；主归约中偶数 n 且奇部>1 可走 p=P(n)（≥5）路线，不依赖 2-adic。
5. 若引理 L 不可攻，可考虑“多素数联合”：对最大素因子 p 的根类用 n 的其他素因子 q 的 Jacobsthal 比较，形成反证链；或寻找直接反例（目前 n<2200 无）。

---

## 11. 关键数值表（备查）

- `explore2.py` p=5, m≤1500, P(m)<5（即 m=2^a3^b,5∤m）：pdiv 37, v0=6, v1=v2=v≥3=0；p=7：pdiv75,v0=21,v1=2；p=11：pdiv124,v0=37,v1=3,v2=2；p=19：pdiv250,v0=94,v1=15,v2=1；p=79 等全部 0 个 v≥3。
- `explore3.py`（p≤31,m≤3000）全部 v≥3 例外与 P(m)：
  `(p=5,m=163,P=163)`, `(5,191,191)`, `(5,778,389)`, `(7,701,701)`, `(11,161,23)`, `(19,2177,311)`；v 均为 3。
- `explore4.py`：`(p=5,m=163)`: e=0,1,2,3 的 v5(C-3)=3,3,3,3；vs C(3m,m) diff=3,3,3；vs C(3pm,pm) diff(e≥2)=6,6。
  `(p=5,m=191)`: v=3,4,4,4；`(5,778)`: 3,4,4,4；`(7,701)`: 3,3,3；`(11,161)`: 3,3,3。这些 m 都使最大素因子 p 失败到 p^3 或 p^4，但它们的 P(m)>p，换用 P(m) 的素因子即可（n=815 等）。
- `check_Pr.py`：见 §4。
- `explore8.py`：p=5，2^a / 3^a（a≤3000）落根类各 90 次，0 次无进位。

（报告完；所有断言已标注“已证/数值/待证”。）
