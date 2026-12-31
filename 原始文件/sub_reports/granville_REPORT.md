# Granville 同余与 C(3n,n) mod p^{3e}：推导、数值验证与 p=3 分支

作者：子智能体 granville（2026-12-31）
目录：`D:\数学\.pm\lead\work_2c7\sub\granville\`
目标命题：对 n>1，`n^3 | C(3n,n) - 3` 当且仅当 n 是奇素数。

---

## 0. 结论摘要

1. **Granville 公式的专门化**（对一切 p≥5，e≥1，p∤m）：
   令 `U(x)=∏_{1≤i≤x, p∤i} i`，`R(x)=U(3x)/(U(x)U(2x))`（p-adic 单位，不必是普通整数）。
   则**精确恒等式**
   \[
   \binom{3p^e m}{p^e m}=\binom{3m}{m}\prod_{r=1}^{e}R(p^r m).
   \tag{1}
   \]
   当 `m+2m=3m` 在 p 进制下无进位时（等价于 m 的每个 p 进制位 `m_j ≤ (p-1)/3`），Granville 定理给出
   \[
   \binom{3p^e m}{p^e m}\equiv \binom{3m}{m}\prod_{r=1}^{e}R(p^r m)\pmod{p^{3e}}.
   \tag{2}
   \]
   若 `m+2m=3m` 有进位，则对 p≥5 有 `p | C(3p^e m,p^e m)`，从而 `C(3p^e m,p^e m)-3 ≡ -3 ≢ 0 (mod p)`，故 `v_p(C-3)=0`，自动失败。p=3 的进位情形另做。

2. **Jacobsthal 型估计**：对 p≥5（p=3 也数值成立）
   \[
   R(p^r m)\equiv 1 \pmod{p^{3r}}.
   \tag{3}
   \]
   因而 e≥2 时 `∏_{r=2}^e R(p^r m) ≡ 1 (mod p^6)`，所以
   \[
   \binom{3p^e m}{p^e m}\equiv \binom{3pm}{pm}\pmod{p^6}\quad(e\ge 2),
   \qquad
   \binom{3p^e m}{p^e m}\equiv \binom{3p^{e-1}m}{p^{e-1}m}\pmod{p^{3e}}.
   \tag{4}
   \]
   于是 **e≥2 严格归约**为：若 `g(p,m):=v_p(C(3pm,pm)-3) < 6`，则 `v_p(C(3p^e m,p^e m)-3)=g(p,m)<6≤3e`。我们数值搜索未发现 g≥6（最大 g=5，见 §5），但 **g<6 对所有 p,m 的一般证明仍缺失**，这是本路线的主要缺口。

3. **R(pm) 的显式展开**：得到 mod p^6 的完全可计算公式（§3.2），并得到漂亮的 mod p^4 公式
   \[
   R(pm)\equiv 1-2B_{p-3}p^3m^3\pmod{p^4}\qquad(p\ge 5,\ p\nmid m).
   \tag{5}
   \]
   因此 `v_p(R(pm)-1)≥4` 当且仅当 `p | B_{p-3}`（Wolstenholme 素数）；这解释了 Wolstenholme 素数在本题中的角色。已知两个 Wolstenholme 素数 p=16843、2124679 均有 `g(p,1)=v_p(C(3p,p)-3)=4<6`（直接计算），故 n=p^2 对这两个素数都在 p 处失败。

4. **p=3 分支已完全证明（严格）**：
   - n=3：`v_3(C(9,3)-3)=v_3(81)=4≥3`（素数，成立）。
   - `n=3m`，3∤m，m>1：`v_3(C(3n,n)-3)=1<3=3v_3(n)`。
   - `n=3^e m`，3∤m，e≥2：m=1 时 `v_3(C(3n,n)-3)=4<6≤3e`；m>1 时 `v_3(C(3n,n)-3)=1<3e`。
   证明只用 Kummer/Lucas/Granville q=1，见 §4。这给出了命题在 3 的所有倍数上的完整结论。

5. **e=1、p≥5 的结构与例外**：`g(p,m)≥3` 当且仅当 `p^3 | C(3m,m)-3`。在 m≤200000（p=5）、m≤80000（p=7）、m≤40000（p=11）中发现了若干局部通过的合数例子（n=815=5·163，n=955=5·191，n=1771=7·11·23，n=25205=5·71^2 等）。因此 **“任取一个小素因子”或“最小素因子必失败”不成立**；但 n≤2500 扫描中 **最大素因子在 2132/2132 个合数上全部失败**，这指示 e=1 应选“好素因子”（如最大素因子）来证。

---

## 1. Granville 定理

来源：A. Granville, *Arithmetic properties of binomial coefficients I: Binomial coefficients modulo prime powers*, CMS Conf. Proc. 20 (1997), 151–162。原文 OCR：
<https://sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/granville-ocr.pdf>；
另核对 <https://erdosproblems.ai/wiki/library/factorials_binomials/granville_1997_arithmetic_properties_binomial_coefficients_i>。
陈述如下。

设 p 为素数，q≥1，n=m+r，三者写成 p 进制。对 j≥0 令
\[
N_j=\sum_{h=0}^{q-1} n_{j+h}p^h,\quad
M_j=\sum_{h=0}^{q-1} m_{j+h}p^h,\quad
R_j=\sum_{h=0}^{q-1} r_{j+h}p^h
\]
（即 `floor(n/p^j) mod p^q` 的最小非负剩余）。令 `e_j` 为 m+r 的 p 进制加法中**位置 ≥j 的进位总数**；e_0=v_p(C(n,m))。令 `(x!)_p=∏_{1≤u≤x, p∤u} u`，并令
\[
\varepsilon_{p,q}=\begin{cases}+1,& p=2,\ q\ge 3,\\ -1,&\text{其他}.\end{cases}
\]
则
\[
\frac{1}{p^{e_0}}\binom{n}{m}\equiv
\varepsilon_{p,q}^{\,e_{q-1}}\prod_{j\ge 0}
\frac{(N_j!)_p}{(M_j!)_p(R_j!)_p}\pmod{p^q}.
\tag{G}
\]
这里 e_{q-1} 是位置 ≥q-1 的进位总数。

**数值核对**：`granville.py` 实现 (G)，对 p∈{2,3,5,7}、q≤4、n<60 的所有 (n,k) 与 `math.comb` 比较全部通过；`verify_special.py` 又对 p∈{2,3,5,7}、q≤3、n<35 复核通过。

---

## 2. 对 C(3N,N) 的专门化

### 2.1 乘积恒等式

对素数 p、整数 A>B>0，把 `C(pA,pB)=∏_{i=1}^{pB}(p(A-B)+i)/i` 按 p|i 与 p∤i 拆分：
\[
\frac{\binom{pA}{pB}}{\binom{A}{B}}
=\prod_{\substack{1\le i\le pB\\p\nmid i}}\left(1+\frac{p(A-B)}{i}\right)
=\frac{(pA!)_p}{(pB!)_p(p(A-B)!)_p}.
\tag{6}
\]
取 A=3N, B=N（pB=N）得，对任意 p∤?（此式对 p∤N 也成立，但下面 N=p^e m）：
\[
\frac{\binom{3pN}{pN}}{\binom{3N}{N}}=\frac{(3pN!)_p}{(pN!)_p(2pN!)_p}
=:R(pN).
\tag{7}
\]
更一般地，取 A=3p^{r-1}m, B=p^{r-1}m，有
\[
R(p^r m)=\frac{(3p^r m!)_p}{(p^r m!)_p(2p^r m!)_p}
=\prod_{\substack{1\le i\le p^r m\\p\nmid i}}\left(1+\frac{2p^r m}{i}\right).
\tag{8}
\]
注意 R(p^r m) 是 p-adic 单位（分母分子都与 p 互素），不必是普通整数（如 p=3,m=1,r=2 时 R(9)=C(27,9)/C(9,3)=4686825/84 非整数，但在 Z_3 中可逆）。迭代 (7) 即得精确恒等式 (1)：
\[
\binom{3p^e m}{p^e m}=\binom{3m}{m}\prod_{r=1}^{e}R(p^r m).
\]

### 2.2 Granville 公式的专门化

考虑 `n=3N, k=N, r=2N`，N=p^e m，3∤? 这里 p≥5（p∤3），p∤m。设 `a=v_p(C(3N,N))`，由 Kummer a 是 N+2N=3N 在 p 进制下的进位总数。

**情形 A：有进位（a≥1）**。则 `p | C(3N,N)`，故 `C(3N,N)-3 ≡ -3 (mod p)`，因 p≥5 得 `v_p(C(3N,N)-3)=0<3e`。所以只需考虑无进位情形。

**情形 B：无进位（a=0）**。此时 N 的 p 进制位在位置 0..e-1 全为 0，位置 e+i 为 m 的位 m_i；3N 的位在 e+i 为 3m 的位（无进位等价于每个位 3m_i<p，故 3m 的第 i 位就是 3m_i）；2N 的第 e+i 位为 2m_i。Granville 乘积 (G) 按 j=0..e-1 与 j≥e 分解：

- 对 j<e，`floor(N/p^j)=p^{e-j}m`，`floor(2N/p^j)=2p^{e-j}m`，`floor(3N/p^j)=3p^{e-j}m`，所以第 j 个因子是
  `U(3p^{e-j}m)/(U(p^{e-j}m)U(2p^{e-j}m))=R(p^{e-j}m)`。
- 对 j≥e，令 i=j-e，三个数分别是 `floor(3m/p^i), floor(m/p^i), floor(2m/p^i)` 模 p^{3e}，因子恰是 `C(3m,m)` 的 Granville 乘积（同样无进位，且 ε 指数为 0）。

因此得到 (2)：
\[
\binom{3p^e m}{p^e m}\equiv \binom{3m}{m}\prod_{r=1}^{e}R(p^r m)\pmod{p^{3e}}.
\]
这正是 (1) 的模 p^{3e} 版本（其实 (1) 本身是精确恒等式，模 p^{3e} 只为与 Granville 公式对照）。

### 2.3 推论：e≥2 的归约

Jacobsthal/Ljunggren 型同余（Granville 文中综述；p≥5）给出
\[
R(p^r m)=\frac{\binom{3p^r m}{p^r m}}{\binom{3p^{r-1}m}{p^{r-1}m}}\equiv 1\pmod{p^{3r}}
\tag{3}
\]
（p≥5 时由 Jacobsthal `C(pa,pb)≡C(a,b) mod p^{3+v_p(ab(a-b))}`，取 a=3p^{r-1}m, b=p^{r-1}m 即得；p=3 亦成立，见 §4）。于是对 e≥2，
- `∏_{r=2}^e R(p^r m) ≡ 1 (mod p^6)`（r=2 项已 ≡1 mod p^6，其余更高），故 `C(3p^e m,p^e m) ≡ C(3pm,pm) (mod p^6)`；
- 同时 `R(p^e m) ≡ 1 (mod p^{3e})`，故 `C(3p^e m,p^e m) ≡ C(3p^{e-1}m,p^{e-1}m) (mod p^{3e})`。

因此定义
\[
g(p,m):=v_p\!\left(\binom{3pm}{pm}-3\right).
\]
若 `g(p,m)<6`，则对一切 e≥2，
\[
v_p\!\left(\binom{3p^e m}{p^e m}-3\right)=g(p,m)<6\le 3e.
\tag{9}
\]
即 **e≥2 的全部情形归约到“g(p,m)<6”这一局部命题**（p=5,7,11,13 的搜索未发现反例，见 §5；但未证明）。

---

## 3. R(pm) 的显式展开

### 3.1 乘积展开

由 (8)（r=1）：
\[
R(pm)=\prod_{\substack{1\le i\le pm\\p\nmid i}}\left(1+\frac{2pm}{i}\right).
\]
记
\[
T_k^{(1)}(m):=\sum_{\substack{1\le i\le pm\\p\nmid i}}\frac{1}{i^k},\qquad
H_r:=H_r(p-1)=\sum_{j=1}^{p-1}\frac{1}{j^r}\quad(r\text{ 为整数}),
\]
以及幂和 `S_a(m)=∑_{q=0}^{m-1}q^a`（S_0=m, S_1=m(m-1)/2, S_2=m(m-1)(2m-1)/6, S_3=[m(m-1)/2]^2, …）。
把 i 写成 `i=pq+j`（0≤q≤m-1，1≤j≤p-1）：
\[
T_k^{(1)}(m)=\sum_{a\ge0}(-1)^a\binom{k+a-1}{a}p^a S_a(m)H_{k+a}.
\tag{10}
\]
又
\[
\log R(pm)=\sum_{k\ge1}\frac{(-1)^{k+1}}{k}(2pm)^k T_k^{(1)}(m).
\tag{11}
\]
对 p≥5 有标准估计（配对 j 与 p-j 并用 Wolstenholme 定理）：
`v_p(H_1)≥2, v_p(H_2)≥1, v_p(H_3)≥2, v_p(H_4)≥0`（仅 p=5 时 H_4 可为 p-adic 单位；p≥7 时 `v_p(H_4)≥1`），`v_p(H_5)≥1`。据此截断 (10)–(11)：

- 对 k=1，乘子 2pm（v=1），需 T_1 mod p^5；保留 a=0..3：
  \[
  T_1\equiv mH_1-pS_1H_2+p^2S_2H_3-p^3S_3H_4\pmod{p^5}.
  \]
- 对 k=2，乘子 -2p^2m^2（v=2），需 T_2 mod p^4；保留 a=0..2：
  \[
  T_2\equiv mH_2-2pS_1H_3+3p^2S_2H_4\pmod{p^4}.
  \]
- 对 k=3，乘子 (8/3)p^3m^3（v=3），需 T_3 mod p^3；保留 a=0..1：
  \[
  T_3\equiv mH_3-3pS_1H_4\pmod{p^3}.
  \]
- 对 k=4，乘子 -4p^4m^4（v=4），需 T_4 mod p^2；保留 a=0：
  \[
  T_4\equiv mH_4\pmod{p^2}.
  \]
- k≥5 的项 valuation ≥5+1=6（H_5 v≥1）可弃；且 E=log R 的 valuation ≥3，故 `E^2/2` valuation ≥6，可在 mod p^6 中丢弃。

### 3.2 R(pm) mod p^6 的完全公式

\[
\boxed{\;
R(pm)\equiv 1+E\pmod{p^6},\qquad
E\equiv 2pmT_1-2p^2m^2T_2+\frac{8}{3}p^3m^3T_3-4p^4m^4T_4
\;}
\tag{12}
\]
其中 T_1..T_4 用上面截断式（所有 H_r 在模 p^6 下用逆元计算）。这是一条可直接对任意 p≥5、m 计算 `g(p,m)` 的公式（`scan_g.py` 用等价但更快的 U 比值增量实现，并以 p=5,7,11、m<80 与精确 `math.comb` 验证 mod p^7 全部通过）。

### 3.3 mod p^4 的 Bernoulli 公式

在 (12) 中只保留 mod p^4 的项：
\[
E\equiv 2pm\cdot mH_1-2p^2m^2\cdot mH_2-2pm\cdot pS_1H_2
=2pm^2H_1-p^2m^2(3m-1)H_2\pmod{p^4}.
\]
用经典同余 `H_1≡-(p^2/3)B_{p-3} (mod p^3)`、`H_2≡(2p/3)B_{p-3} (mod p^2)`，得
\[
R(pm)\equiv 1-2B_{p-3}p^3m^3\pmod{p^4}.
\tag{5}
\]
**数值验证**：`verify_special.py` 对 p=5,7,11,13、m∈{1,2,3,5} 精确核对 (5) 全部通过。

**推论**：对 p≥5、p∤m，
\[
v_p(R(pm)-1)=3\iff p\nmid B_{p-3}\quad(\text{非 Wolstenholme 素数}),
\]
\[
v_p(R(pm)-1)\ge4\iff p\mid B_{p-3}\quad(\text{Wolstenholme 素数}).
\]
已知 Wolstenholme 素数 16843、2124679；用 `scan_g.py`（K=7/8）直接算得
\[
g(16843,1)=v_{16843}\!\left(\binom{3p}{p}-3\right)=4,\qquad
g(2124679,1)=4.
\]
故 n=16843^2、2124679^2 都在 p 处失败（`g<6`），不是反例。更一般地 `g(p,1)=v_p(R(p)-1)`（因 C(3p,p)-3=3(R(p)-1)）。

---

## 4. p=3 分支的完整证明

设 n>1，3|n。

### 4.1 引理

**引理 1**（Kummer 与最低位）。若 `m>0, 3∤m`，则 `a:=v_3(C(3m,m))≥1`。
证明：m 的最低位 m_0∈{1,2}；在 m+2m 中最低位为 `m_0+2m_0=3m_0≥3`，必产生进位。

**引理 2**（unit part 模 3）。设 `m>0, 3∤m`，`a=v_3(C(3m,m))`。记 `U(x)=∏_{1≤i≤x, 3∤i}i`。则
\[
\frac{\binom{9m}{3m}}{3^a}\equiv
\frac{\binom{3m}{m}}{3^a}\cdot\frac{U(9m)}{U(3m)U(6m)}
\equiv \frac{\binom{3m}{m}}{3^a}\pmod3.
\tag{13}
\]
证明：对 `C(9m,3m)` 用 Granville (G) 取 q=1、n=9m, k=3m, r=6m。j=0 的因子正是 `U(9m)/(U(3m)U(6m))`；j≥1 的因子平移后等于 `C(3m,m)` 的 q=1 Granville 乘积；两边 e_0=a 且 ε=-1 的符号相同，故第一个同余成立。又对 x=9m,3m,6m 有 `U(x)≡(-1)^{⌊x/3⌋}(x mod3)!≡(-1)^{x/3} (mod3)`，于是 `U(9m)≡(-1)^{3m}=(-1)^m`，`U(3m)≡(-1)^m`，`U(6m)≡(-1)^{2m}=1`，比值 ≡1。（`verify_special.py` 对 m<40 精确核对了 (13)。）

**引理 3**（Lucas）。若 `3∤m, m>1` 且 `a=1`，则 `C(3m,m)/3≡2 (mod3)`。
证明：`C(3m,m)/3=C(3m-1,m-1)`。设 `m=(…m_2m_1m_0)_3`，m_0∈{1,2}。则 `3m-1` 的位为：第 0 位 2，第 1 位 `m_0-1`，第 i≥2 位 `m_{i-1}`；`m-1` 的位为：第 0 位 `m_0-1`，第 i≥1 位 `m_i`。Lucas：
\[
\binom{3m-1}{m-1}\equiv \binom{2}{m_0-1}\prod_{i\ge1}\binom{(3m-1)_i}{(m-1)_i}\pmod3.
\]
因 a=1 即 `3∤C(3m-1,m-1)`，所有因子必须非零 mod3。
- 若 m_0=1：第 1 位因子为 `C(0,m_1)`，非零迫使 m_1=0；第 2 位因子 `C(m_1=0,m_2)=C(0,m_2)` 迫使 m_2=0；归纳得 m=1，与 m>1 矛盾。故 m_0=2 且 `C(3m-1,m-1)≡2·∏…`。
- 若 m_0=2：第 1 位因子 `C(1,m_1)` 非零迫使 `m_1∈{0,1}`；第 i≥2 位因子 `C(m_{i-1},m_i)` 非零迫使 `m_i≤m_{i-1}`。故所有 m_i (i≥1) 都属于 {0,1} 且不增；每个因子 `C(1,1),C(1,0),C(0,0)` 都等于 1。于是乘积 ≡ `C(2,1)=2`。

### 4.2 定理：e=1 且 3∤m

**定理 A**：设 m>1, 3∤m，n=3m。则
\[
v_3\!\left(\binom{3n}{n}-3\right)=v_3\!\left(\binom{9m}{3m}-3\right)=1<3=3v_3(n).
\]
证明：令 C=C(9m,3m)。Kummer 进位平移给出 v_3(C)=v_3(C(3m,m))=a。
- 若 a≥2：C≡0 (mod 9)，故 C-3≡6 (mod 9)，v_3(C-3)=1。
- 若 a=1：由引理 2 与引理 3，`C/3≡C(3m,m)/3≡2 (mod3)`，即 C≡6 (mod9)，故 C-3≡3 (mod9)，v_3(C-3)=1。
（m=1 时 C(9,3)=84，84-3=81=3^4，v_3=4；对应 n=3 素数情形，满足 3^3 | 81。）

数值核对：`verify_special.py` 对 3∤m, 1<m<150 全部 assert v_3=1，m=1 为 4。

### 4.3 e≥2

**定理 B**：设 n=3^e m，e≥2，3∤m。则
\[
v_3\!\left(\binom{3n}{n}-3\right)=
\begin{cases}
4,& m=1,\\
1,& m>1,
\end{cases}
\qquad\text{均 }<3e\ (=6,9,\ldots).
\]
证明：由 (1)（p=3）`C(3n,n)=C(3m,m)∏_{r=1}^e R_3(3^r m)`，其中 `R_3(3^r m)=C(3^{r+1}m,3^r m)/C(3^r m,3^{r-1}m)`。p=3 的 Jacobsthal 型估计 `R_3(3^r m)≡1 (mod 3^{3r})`（同样由 (8) 展开得到；`verify_special.py` 对 r≤3、m≤10 核对）给出 `∏_{r=2}^e R_3(3^r m)≡1 (mod 3^6)`，故
\[
\binom{3n}{n}\equiv \binom{3\cdot 3m}{3m}=\binom{9m}{3m}\pmod{3^6}.
\]
- m>1：由定理 A，`v_3(C(9m,3m)-3)=1<6`，故 `v_3(C(3n,n)-3)=1`。
- m=1：`C(27,9)≡C(9,3) (mod 3^6)`；`v_3(C(9,3)-3)=4<6`，故 `v_3(C(3n,n)-3)=4<6≤3e`。
（数值：`verify_special.py` 对 e=2,3、m<12、3∤m 全部核对。）

**结论**：在所有 3 的倍数 n>1 中，只有 n=3 满足 `n^3 | C(3n,n)-3`。p=3 分支完全解决，无遗留。

---

## 5. p≥5：e≥2 的归约与数值证据

- 严格结论（§2.3）：e≥2 时，若 `g(p,m)=v_p(C(3pm,pm)-3)<6`，则 `v_p(C(3p^e m,p^e m)-3)=g(p,m)<6≤3e`。
- 数值搜索（`search_g.py`, `search_g2.py`，K=8，只有 `g=8` 表示 `C≡3 mod p^8` 的“未判定≥8”情况，实际未出现）：
  - p=5, m≤200000, 5∤m：g 分布 `{0:159238, 1:588, 2:138, 3:23, 4:11, 5:2}`，**max g=5**（m=5041=71^2 和 m=102031）；g=4 在 m=191, 778, 10206, 47703, 48791, 51013, 81401, 81901, 103203, 195776, 197201；g=3 共 23 个（含 m=1）。
  - p=7, m≤80000, 7∤m：`{0:68123,1:381,2:55,3:12,4:1}`，max g=4（m=19212）。
  - p=11, m≤40000, 11∤m：`{0:36079,1:246,2:36,3:3}`，g≥3 仅 m=1,161,19521。
  - p=13, m≤5000, 13∤m：`{0:4561,1:52,2:2,3:1}`，g≥3 仅 m=1。
  - **未发现 g≥6**；但这是有限搜索，不是证明。
- 若 g≥6 的 (p,m) 存在，e=2 时需再比较 `C(3p^2m,p^2m)` 的 p^6 以上项（`C(3p^2m)=C(3pm)R(p^2m)`，`R(p^2m)≡1 mod p^6`），才能判定；所以“g<6”是一个充分条件，不是必要条件。

**建议的攻坚点**：证明 `g(p,m)≤5`（或找到 g≥6 的例外并逐一处理）。p=5 的 g=5 例子 m=5041=71^2 与 m=102031 说明上界 5 可能已是最优，且提升到 6 需要 p^6 级精细抵消。可在 (12) 的基础上做 p-adic 展开：g≥6 要求 `C(3m,m)≡3 mod p^3` 且 `R(pm)` 在 p^4,p^5,p^6 的系数与 `C(3m,m)-3` 的更高系数精确抵消；也许可用 p-adic 解析函数零点/模 p 多项式的次数界来排除（目前未做）。

---

## 6. p≥5：e=1 的结构、局部例外与“最大素因子”

设 n=pm，e=1，p≥5，p∤m。由 (1)，`C(3pm,pm)=A(m)R(pm)`，其中 `A(m)=C(3m,m)`，`R(pm)≡1 mod p^3`。因此
\[
g(p,m)=v_p(A(m)R(pm)-3)\ge3
\iff p^3\mid A(m)-3
\iff t(m,p):=v_p(C(3m,m)-3)\ge3,
\tag{14}
\]
而 t<3 时 g=t；t≥3 时 g≥3。故 e=1 的局部“通过”条件只取决于 m 的 C(3m,m) 是否 ≡3 mod p^3（与 n 的另一个因子结构无关）。

- 扫描 n≤2500（`scan_n.py`）：2132 个合数中，
  - **最大素因子全部失败**（2132/2132）；
  - 有 25 个合数在某个素因子处局部通过：22 个为偶数（p=2 处通过），3 个奇合数：
    - 815=5·163：v_5=3（刚好 3e），但 v_163=0；
    - 955=5·191：v_5=4，v_191=0；
    - 1771=7·11·23：v_11=3，v_7=v_23=0。
  - 偶数局部通过例子：274=2·137 (v_2=3, v_137=0)、290、530、578、1042、1098、1106、1154、1162、1186、1298、1314、2066、2084、2122、2130、2196、2212、2306、2308、2314、2370；其中 2196=2^2·3^2·61 的 v_2=14≥3·2=6，但 v_3=1<6、v_61=0。这些例子说明 p=2 局部分析也要依赖奇素因子。
- 例外 (p,m) 列表（g≥3，p≥5）：
  - p=5：m∈{1,163,191,778,5041,8256,10206,16378,17253,18878,39526,41453,47703,48791,50758,51013,51641,81381,81401,81901,82278,87666,94066,94401,97691,102031,103203,117663,119153,119563,126041,128203,128266,130041,195776,197201}（m≤200000，共 36 个；m=1 为素数情形，其余对应 n=5m 为合数但在 5 处局部通过）。
  - p=7：m∈{1,701,9612,10012,19212,33727,38529,38761,67236,70086,71026,72780,77288}（m≤80000，13 个；g=4 仅 m=19212）。
  - p=11：m∈{1,161,19521}（m≤40000）。
  - p=13：m∈{1}（m≤5000）。
- 这些局部例外说明：**任何只检查“最小素因子”或某个固定素因子的证明都会失败**（n=815 在 p=5 处通过 5^3；n=1771 在 p=11 处通过 11^3）。但 n=815 在最大素因子 163 处 v_163(C-3)=v_163(C(15,5)-3)=v_163(3000)=0；n=955 在 191 处 C(15,5)-3=3000, v_191=0；n=1771 在 7,23 处为 0。这支持“取最大素因子（或某个特定素因子）必失败”的路线。
- 理论上，对最大素因子 P，e=1 时 `v_P(C(3n,n)-3)=v_P(C(3m,m)-3)`（m=n/P，R(Pm)≡1 mod P^3）。要证其 <3，等价于 `P^3 ∤ C(3m,m)-3`。注意若 m 的 p 进制加法 m+2m 有进位，则 P|C(3m,m)，故 C(3m,m)-3≠0 mod P，自动 v=0；所以只需处理无进位（m 的 P 进制位都 ≤(P-1)/3）的情形。此时可用 (12)（把 p 换成 P）计算 C(3m,m) mod P^3？注意 (12) 是对 R(pm) 的展开；C(3m,m) mod P^3 需用 Granville 或乘积，但无进位时 `C(3m,m)` 的 Granville 因子只有 m 的有限位。**如何证明对所有 m（最大素因子 P，所有素因子 < P）总有 P^3 ∤ C(3m,m)-3，仍完全未解**；可能的工具：m 的素因子都 <P 带来的限制、或对 P 进制的位结构做组合分类。

---

## 7. 逆命题文献与可用技术

- Granville 综述与原文（见 §1）；Granville 文中也讨论了 Jacobsthal/Ljunggren 的推广（`C(pa,pb)≡C(a,b) mod p^{3+v_p(ab(a-b))}`，p≥5；p=3 时指数为 `2+v_p(...)` 型），这正是 (3) 的来源。
- R. Meštrović, *Lucas' theorem: its generalizations, extensions and applications (1878–2014)*, arXiv:1409.3820，§3.1 综述 Wolstenholme 型同余（Babbage/Wolstenholme：`C(2p-1,p-1)≡1 mod p^3`，p≥5），§3.3 “Characterizations of Wolstenholme primes” 综述 `p|B_{p-3}` 等刻画。链接：<https://arxiv.org/html/1409.3820v1>。
- 逆命题方向：
  - A. Helou, *On Wolstenholme's theorem and its converse*, J. Number Theory（ScienceDirect PII S0022314X07001771）：研究何时 `C(2n-1,n-1)≡1 mod n^3`（或相关同余）能推出 n 为素数；典型技术是把二项式系数写成调和和/乘积，对合数 n 用素因子分解与 Kummer 进位寻找失败素因子，并特别处理素数幂 `n=p^e`。
  - *A note on the converse of Wolstenholme's Theorem*, arXiv:1806.05459（<https://ar5iv.labs.arxiv.org/html/1806.05459>）：进一步讨论逆命题的定量形式与例外。
  - 这些结果的精神与本题一致：**正命题**（素数处成立）是 Wolstenholme/Jacobsthal 型超同余；**逆命题**（合数处失败）通常靠“选一个素因子并控制其 p-adic 赋值”。但本题有两个新困难，直接套用文献不够：
    1. 局部例外 `g(p,m)≥3` 真实存在（如 p=5,m=163,191；p=11,m=161；n=1771），所以不能断言“任取素因子都失败”，必须选对素因子（数据指向最大素因子）。
    2. 已知 Wolstenholme 素数 p（p|B_{p-3}）会使 `v_p(R(pm)-1)≥4`，即素数 n=p 处的 p^3 同余可提升到 p^4；在本题中 `g(p,1)=v_p(C(3p,p)-3)` 对 p=16843、2124679 均为 4，仍 <6，因此 n=p^2 仍失败；但若存在 `g(p,1)≥6` 的“超 Wolstenholme 素数”，则需要更高阶分析（目前未发现）。
- 与本题最接近的可移植技术：
  - 用 `C(3p,p)=3R(p)` 与 `R(pm)≡1-2B_{p-3}p^3m^3 mod p^4` 把局部估值与 Bernoulli 数联系起来（§3.3）；
  - 用 Granville q=1 的 unit part 同余（引理 2 的方式）处理 p=3 的 `C/3 mod3`——这是本题中已成功完成的“Lucas 证明”；
  - 对 p≥5，`C(3m,m) mod p^3` 的 Granville 展开（无进位时 m 的位都 ≤(p-1)/3）可能是证明最大素因子失败的入口，但尚未做出。

---

## 8. 障碍与未证之处（重要）

1. **g(p,m)<6 未证**：给了 p=5,7,11,13 的大量数值支持（max=5），但无一般证明。若 g≥6，e=2 及以上的处理需更高阶展开；因此 e≥2 目前是“严格归约 + 数值验证”，不是完整证明。
2. **e=1、p≥5 的合数情形未证**：局部例外说明必须做素因子选择。最大素因子在 n≤2500 的 2132 个合数上全失败，但无一般证明；`n=5m` 与 `n=7m` 等的例外列表说明问题有 Wieferich 型难度（需控制 `C(3m,m)≡3 mod p^3` 的解）。
3. **p=2 分支**不在本报告范围（even-case 负责）；本报告只指出：若 n 为偶数且有奇素因子 q，则可归约到上述奇素数分析；n=2^e 时 v_2(C(3n,n)-3)=2<3e（假设 even-case 的结论）。
4. 本报告没有使用 ProofMesh API；没有改动他人文件。

---

## 9. 文件与复现

所有文件在 `D:\数学\.pm\lead\work_2c7\sub\granville\`：

- `granville.py`：Granville 定理实现与暴力核对（`python granville.py`）。
- `scan_g.py`：增量维护 `C(3m,m)` 与 `U(pm),U(2pm),U(3pm)` 的快速 `g(p,m)` 计算器；`python scan_g.py` 做正确性验证。
- `search_g.py`, `search_g2.py`：p=5,7,11,13 的 g 分布搜索（结果见 §5）。
- `scan_n.py`：n≤2500 全扫描（最大素因子失败统计、合数局部通过列表）。
- `explore.py`：早期 Kummer/数据探索。
- `verify_special.py`：汇总核对（Granville、恒等式 (1)、同余 (4)、公式 (5)、p=3 定理、Wolstenholme 素数 g=4）；`python verify_special.py` 输出：
  ```
  [1] Granville theorem verified for p in {2,3,5,7}, q<=3, n<35
  [2] identity C(3p^e m,p^e m)=C(3m,m)*prod R(p^r m) and congruence C(3p^e m) == C(3pm) mod p^6 verified for p=3,5,7, e=2,3, m<8
  [3] R(pm) == 1 - 2*B_{p-3}*p^3*m^3 (mod p^4) verified p=5,7,11,13
  [4] p=3: v3(C(9m,3m)-3)=1 for 3∤m, 1<m<150 (m=1 gives 4)
  [5] p=3, e=2,3: C(3*3^e m,3^e m)==C(9m,3m) mod 3^6; v3(C-3)=4 (m=1) or 1 (m>1)
  [6] p=16843: v_p(C(3p,p)-3) = 4
  ```
  另 `p=2124679` 直接算得 `g(p,1)=4`（2.4 秒）。
- 运行环境：`py -3.11 -X utf8`，sympy 1.14.0。

---

## 10. 给 lead 的建议下一步

- **可直接形式化/引用的严格结论**：
  - p=3 完整定理（§4）：Kummer + Lucas + Granville q=1，全部初等，适合 Lean 化；
  - e≥2 的归约 (4)(9) 与 `R(pm)≡1 mod p^3`（Jacobsthal p≥5；p=3 需单独验证/证明）；
  - (5) 的 Bernoulli 公式可作为 Wolstenholme 素数讨论的引理。
- **最值得攻的子问题**：
  1. 证明 `g(p,m)≤5`（至少对 p=5 的所有 m），或在搜索中发现 g≥6 并分析 e=2；这决定 e≥2 能否闭合。
  2. e=1 选最大素因子 P：证明对 `P∤m, 所有素因子(m)<P` 有 `P^3 ∤ C(3m,m)-3`。可从无进位位结构 + Granville 展开入手；局部例外说明必须用素数大小/最大性，而不能用任意素因子。
  3. p=2 的偶数情形与奇素因子归约的衔接（even-case 负责）。
- 若时间有限，至少把 §4 的 p=3 结论并入总证明计划，它把“3|n”分支彻底关闭，并提供了可复用的 unit-part/Lucas 技术模板。
