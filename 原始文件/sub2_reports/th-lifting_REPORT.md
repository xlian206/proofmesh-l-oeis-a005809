# th-lifting 报告：p-adic 提升/展开、正确条件与局部命中审计

子智能体：th-lifting  
日期：2027-01-01（Asia/Shanghai）  
目录：`D:\数学\.pm\lead\work_2c7\sub2\th-lifting\`  
边界：**未调用 ProofMesh；未修改 lead 文件、主报告、归档、`github_repo/`；只写本目录。**  
状态约定：**[已证]**＝给出完整证明；**[有限精确计算]**＝有限范围内精确整数/模运算；**[数值观察]**＝有限样本但未证一般；**[条件性]**＝依赖明确假设；**[未证/猜想]**＝无证明。

---

## 0. 结论速览

1. **[已证] 精确塔式分解。** 对任意素数 \(r\)、\(a\ge1\)、\(r\nmid M\)，令
   \[
   F_k(M):=\binom{3r^kM}{r^kM}\quad(k\ge0),\qquad
   R_k(M):=\frac{F_k(M)}{F_{k-1}(M)}.
   \]
   则恒有
   \[
   F_a(M)=F_0(M)\prod_{k=1}^a R_k(M),\qquad
   R_k(M)=\prod_{\substack{1\le n\le r^kM\\ r\nmid n}}\left(1+\frac{2r^kM}{n}\right).
   \]
   这是 **精确有理数恒等式**（对 r=2,3 也成立）。

2. **[已证] \(r\ge5\) 的塔式同余（填上主报告 §2.1 的证明缺口）。**
   \[
   R_k(M)\equiv1\pmod{r^{3k}}\qquad(k\ge1).
   \]
   因而对所有 \(a\ge1\)：
   \[
   F_a\equiv F_0\pmod{r^3},\qquad
   F_a\equiv F_1=\binom{3rM}{rM}\pmod{r^6},\qquad
   F_a\equiv F_{a-1}\pmod{r^{3a}}.
   \]
   若 \(r\) 不是 Wolstenholme 素数（\(r\nmid \mathrm{num}(B_{r-3})\)），则赋值是精确的：
   \[
   v_r(R_k(M)-1)=3k,\qquad
   \frac{R_k(M)-1}{r^{3k}}\equiv -3\tau_2 M^3\pmod r,\quad
   \tau_2:=\frac{T_2}{r}\bmod r\ne0.
   \]

3. **[已证] 正确的一步提升与旧错误更正。** 对 \(r\ge5\)、\(e\ge1\)：
   - \(F_e(m)\equiv C(3m,m)\pmod{r^3}\)（所有 \(e\ge1\)）——经典 Jacobsthal/Ljunggren。
   - \(F_e(m)\equiv C(3rm,rm)\pmod{r^6}\)（所有 \(e\ge1\)；\(e=1\) 平凡）。
   - **错误写法** \(C(3r^e m,r^e m)\equiv C(3r,r)\pmod{r^6}\) 对一般 \(m>1\) **不成立**：
     \(p=5,e=2,m=2\) 时两边模 \(5\) 都不同（差的 \(5\)-进赋值为 \(0\)）；\(p=7,m=2\) 同样失败。
   - **错误写法** \(C(3r^e m,r^e m)\equiv C(3m,m)\pmod{r^{3e}}\) 对 \(e\ge2\) **不成立**：
     \(p=5,e=2,m=1\) 差 \(v_5=3<6\)。正确恒等式是 **逐级** \(F_e\equiv F_{e-1}\pmod{r^{3e}}\)，以及 \(F_e\equiv F_1\pmod{r^6}\)。

4. **[已证] \(R_1(M)\bmod r^6\) 的显式展开。** 对素数 \(r\ge5\)，令
   \(T_j=\sum_{s=1}^{r-1}s^{-j}\)（在 \(\mathbf Z_r\) 中）。则
   \[
   R_1(M)-1\equiv L_r(M)\pmod{r^6},
   \]
   \[
   L_r(M)=2rM^2T_1-r^2M^2(3M-1)T_2
   +\frac{r^3}{3}M^2(16M^2-9M+1)T_3
   -\frac{r^4}{2}M^3(21M^2-16M+3)T_4+E_r(M),
   \]
   其中 \(E_r(M)=0\)（\(r\ge7\)）；\(r=5\) 时
   \(E_5(M)=(32/5)5^5M^5S_5=32\cdot5^4M^5S_5\)，
   \(S_5=\sum_{1\le n\le5M,\,5\nmid n}n^{-5}\bmod25\)。
   该公式在 \(r=5,7,11,13,17,19\)、\(M\le20\) 上逐项精确核验，0 失配。

5. **[已证] 模 \(r^6\) 时的精确条件（\(a=2\) 的核心）。** 设 \(r\ge5\)，\(F_0\equiv3\pmod{r^3}\)，写
   \[
   F_0=3+r^3u,\qquad R_1(M)=1+r^3c+O(r^6)\quad(u,c\in\mathbf Z_r).
   \]
   则
   \[
   F_1(M)\equiv3+r^3(u+3c)\pmod{r^6},
   \]
   从而
   \[
   r^6\mid F_1(M)-3\iff u+3c\equiv0\pmod{r^3}.
   \]
   这里 \(c=L_r(M)/r^3\bmod r^3\) 由上述显式公式给出，而 \(u=(F_0(M)-3)/r^3\bmod r^3\) 是 \(C(3M,M)\) 的更高位。**因此**
   \[
   C(3M,M)\equiv3\pmod{r^3}\ \text{只是}\ a=2\ \text{时的必要条件，不是充分条件}
   \]
   （充分条件还含 \(u+3c\equiv0\)；只检查 \(C(3M,M)\equiv3\pmod{r^6}\) 也不对，因为正确条件是 \(u+3c\equiv0\) 而不是 \(u\equiv0\)）。
   更一般地，对 \(r\ge5\)：
   \[
   r^{3a}\mid F_a(M)-3\iff r^{3a}\mid F_{a-1}(M)-3.
   \]

6. **[有限精确计算，对全部 5≤r≤151 的素数]** 对 \(r\in\{5,7,\ldots,151\}\)（34 个素数）逐类计算得
   \[
   c_r(M)\equiv -3\tau_2 M^3\not\equiv0\pmod r\qquad(\forall\,1\le M\le r-1),\quad r\nmid M.
   \]
   （等价地 \(v_r(R_1(M)-1)=3\)，故 \(R_1(M)\not\equiv1\pmod{r^6}\)。）
   因而对这些素数、对任意 \(r\nmid M\)：
   \[
   F_a(M)\equiv F_0(M)\pmod{r^3},\qquad
   v_r(F_a(M)-F_0(M))=3+v_r(F_0(M)).
   \]
   特别地，若 \(F_0\equiv3\pmod{r^3}\)（局部命中情形），则对一切 \(a\ge1\)
   \[
   F_a(M)\not\equiv F_0(M)\pmod{r^4},
   \]
   所以 \(a\ge2\) 时 **\(F_a(M)\equiv F_0(M)\pmod{r^{3a}}\) 必然失败**；只能使用 \(F_a\equiv F_1\pmod{r^6}\) 与逐级条件。

7. **[已证] 小素数的例外形式。**
   - \(r=3\)：同样有 \(R_k(M)\equiv1\pmod{3^{3k}}\)，且 \(v_3(R_k(M)-1)=3k\)、\((R_k-1)/3^{3k}\equiv M^3\pmod3\)。因此 \(F_a\equiv F_0\pmod{27}\)，且因 \(3\mid F_0\) 更强有 \(F_a\equiv F_0\pmod{81}\)。逐级归约 \(3^{3a}\mid F_a-3\iff3^{3a}\mid F_{a-1}-3\) 成立。
   - \(r=2\)：**少一位**。\(v_2(R_a(M)-1)=3a-1\)，故
     \[
     R_a(M)\equiv1+2^{3a-1}\pmod{2^{3a}},\qquad F_a\equiv F_{a-1}\pmod{2^{3a-1}}.
     \]
     精确提升条件为
     \[
     2^{3a}\mid F_a(M)-3\iff F_{a-1}(M)\equiv3+2^{3a-1}\pmod{2^{3a}}.
     \]
     等价地：\(a=1\) 时 \(\iff F_0\equiv7\pmod8\)；\(a=2\) 时 \(\iff F_1\equiv35\pmod{64}\)；\(a=3\) 时 \(\iff F_2\equiv259\pmod{512}\)。且 \(F_a\equiv5F_0\pmod8\)（所有 \(a\ge1\)）。

8. **[已证/审计] 全部 417 个已知局部命中（\(q=53..151\) 的 397 个 3-free 命中 + \(q\le47\) 的 20 个命中）都不是主猜想反例。** 用上述精确条件逐条给出失败证书：
   - 330 个偶数命中在 \(r=2\) 处失败（其中 \(q=53..151\) 的 313 个：\(F_0\equiv0\pmod8\Rightarrow F_a\equiv5F_0\equiv0\pmod8\Rightarrow v_2(F_a-3)=0<3a\)）；
   - 3 个含 3 的奇数命中在 \(r=3\) 处直接 \(v_3=1<3e\)；
   - 其余 84 个奇数且 3-free 的命中在某个 \(r\ge5\) 处 \(C(3M,M)\not\equiv3\pmod{r^3}\)，由 \(F_a\equiv F_0\pmod{r^3}\) 严格推出 \(r^3\nmid F_a-3\)，故失败。
   审计同时指出：数据中“逐素因子检查 \(C(3M,M)\bmod r^3=3\)”在 \(r\ge5\) 或 \(r=3\) 且指数为 1 时是精确判据；指数 \(\ge2\) 时只是必要条件；在 \(r=2\) 处该写法**不是正确判据**，正确判据是 \(F_0\equiv7\pmod8\)（\(a=1\)）及上述一位偏移公式。数据里 \(r=2\) 的残留均为 0，故结论仍严格成立，但脚本判据若复用需修正。

9. **[未证/开放]** 主猜想仍开放；Wolstenholme 素数处 \(R_k\) 的精确赋值、\(a\ge2\) 时局部提升解的存在性、以及 \(C(3M,M)\equiv3\pmod{r^3}\) 在 \(a=2\) 时是否可能满足 \(u+3c\equiv0\) 的一般规律，留作后续。

---

## 1. 目标命题与记号

主猜想（Gary Detlefs 2013；OEIS A005809；TheoremDB P11704）：对整数 \(n>1\)，
\[
n^3\mid \binom{3n}{n}-3\iff n\ \text{是奇素数}.
\]

若 \(n\) 是反例，写 \(n=\prod_i r_i^{a_i}\)。对每个 \(r=r_i\)，令 \(M=n/r^a\)（\(r\nmid M\)）。必要条件为
\[
r^{3a}\mid F_a(M)-3,\qquad F_k(M)=\binom{3r^kM}{r^kM}.
\tag{1.1}
\]
反过来，若对所有 \(r^a\parallel n\) 都有 (1.1)，则 \(n\) 满足主猜想结论，是反例。因此主猜想等价于：不存在 \(n>1\) 合数使 (1.1) 对所有 \(r^a\parallel n\) 成立。

局部命中（P/P′ 语境）：素数 \(q\ge5\)，\(q\nmid m\)，\(m>1\)，且
\[
\binom{3m}{m}\equiv3\pmod{q^3}.
\tag{1.2}
\]
取 \(n=qm\) 时，(1.1) 在 \(r=q\) 处为 \(q^3\mid F_1(m)-3\)。由下文 \(F_1(m)\equiv F_0(m)=C(3m,m)\pmod{q^3}\)（\(q\ge5\)），(1.2) 与 \(r=q\) 处 (1.1) **精确等价**。其余素因子 \(r\mid m\) 处还需要 (1.1)，且当 \(r^e\parallel m\) 且 \(e\ge2\) 时仅查 \(C(3M,M)\bmod r^3\) 不够。

与主报告的关系：主报告记 \(F(n)=C(3n,n)/3\)、\(P_r=F(p^rm)/F(p^{r-1}m)\)；本文的 \(F_k(M)=3F(r^kM)\)（\(M\) 对应主报告的 \(m\)），\(R_k(M)=P_k\)。常数因子 \(3\) 在比值中相消；在加法同余 \(F_a\equiv F_{a-1}\) 中乘 3 不影响 \(r\ge5\) 及 \(r=3\) 的赋值（3 是单位或已单独处理），对 \(r=2\) 也不影响整除 2 的幂。

---

## 2. 精确塔式分解（恒等式）

**命题 2.1（塔式分解，[已证]）.** 对任意素数 \(r\)、\(a\ge1\)、\(r\nmid M\)，有
\[
F_a(M)=F_0(M)\prod_{k=1}^a R_k(M),\qquad
R_k(M)=\frac{F_k(M)}{F_{k-1}(M)}
=\prod_{\substack{1\le n\le r^kM\\ r\nmid n}}
\left(1+\frac{2r^kM}{n}\right).
\tag{2.1}
\]

**证明.** 写
\[
F_k(M)=\binom{3r^kM}{r^kM}
=\prod_{n=1}^{r^kM}\frac{2r^kM+n}{n}.
\]
把 \(1\le n\le r^kM\) 分成 \(r\mid n\) 与 \(r\nmid n\) 两类。

- 若 \(n=rt\)，则因子为
  \[
  \frac{2r^kM+rt}{rt}=\frac{2r^{k-1}M+t}{t},
  \]
  其中 \(1\le t\le r^{k-1}M\)；这些因子的乘积正是 \(F_{k-1}(M)\)。
- 若 \(r\nmid n\)，保留因子 \(1+\dfrac{2r^kM}{n}\)。

两类相乘即得 \(F_k=F_{k-1}R_k\)。逐级相乘即 (2.1)。∎

注意：\(R_k\) 是有理数，但其分母都与 \(r\) 互素（\(n\) 被 \(r\nmid n\) 限制），所以 \(R_k\in\mathbf Z_r^\times\)，可在 \(\mathbf Z_r\) 中讨论同余。对 \(r=2\)，\(s=1\) 只有一个剩余类，\(R_k=\prod_{i=0}^{2^{k-1}M-1}(1+2^{k+1}M/(2i+1))\)，与上式一致（不要漏掉分子中的因子 2）。

**推论 2.2（[已证]）.** 对任意素数 \(r\)：
- \(F_a/F_0=\prod_{k=1}^aR_k\)，故任何关于 \(F_a/F_0\) 的赋值/同余都化为一维局部因子 \(R_k\) 的估计；
- 若已知 \(R_k\equiv1\pmod{r^{m_k}}\)，则
  \[
  F_a\equiv F_0\pmod{r^{\min(m_1,\ldots,m_a)}},\qquad
  F_a\equiv F_1\pmod{r^{\min_{2\le k\le a}m_k}},
  \]
  \[
  F_a\equiv F_{a-1}\pmod{r^{m_a}}.
  \]

---

## 3. 主定理：\(r\ge5\)

### 3.1 调和和引理

设 \(Q=r^k\)（\(k\ge1\)），定义
\[
T_j^{(Q)}:=\sum_{\substack{1\le c\le Q\\ r\nmid c}}c^{-j}\in\mathbf Z_r,\qquad
S_j:=\sum_{\substack{1\le n\le QM\\ r\nmid n}}n^{-j}=\sum_{\substack{1\le n\le QM\\ r\nmid n}}\frac1{n^j}.
\]

**引理 3.1（[已证]）.** 设 \(r\ge5\) 为素数，\(Q=r^k\)，\(M\ge1\)，\(r\nmid M\)。
1. \(T_1^{(Q)}\equiv0\pmod{r^{2k}}\)，\(T_2^{(Q)}\equiv0\pmod{r^k}\)。
2. 写
   \[
   T_1^{(Q)}\equiv-\frac Q2T_2^{(Q)}\pmod{r^{2k+1}},\qquad
   T_2^{(Q)}\equiv r^{k-1}T_2\pmod{r^{k+1}},
   \]
   其中 \(T_j:=T_j^{(r)}=\sum_{s=1}^{r-1}s^{-j}\)。并且
   \[
   T_1\equiv-\frac{r^2}{3}B_{r-3}\pmod{r^3},\qquad
   T_2\equiv\frac{2r}{3}B_{r-3}\pmod{r^2}.
   \tag{3.1}
   \]
3. 对 \(j\ge1\)，
   \[
   S_1\equiv0\pmod{r^{2k}},\qquad S_2\equiv0\pmod{r^k}.
   \tag{3.2}
   \]

**证明要点.** 记 \(H=\{c:1\le c<Q/2,\ r\nmid c\}\)，对每个 \(c\in H\) 配对 \(Q-c\)。在 \(\mathbf Z_r\) 中
\[
c^{-1}+(Q-c)^{-1}=-\sum_{m\ge1}Q^mc^{-m-1},
\]
\[
c^{-2}+(Q-c)^{-2}=2c^{-2}+2Qc^{-3}+3Q^2c^{-4}+\cdots.
\]
设 \(U_j=\sum_{c\in H}c^{-j}\)。由第一式
\[
T_1^{(Q)}=-QU_2-Q^2U_3-Q^3U_4-\cdots,
\tag{3.3}
\]
由第二式
\[
T_2^{(Q)}=2U_2+2QU_3+3Q^2U_4+\cdots.
\tag{3.4}
\]
把 (3.4) 代入 (3.3)：\(U_2=T_2^{(Q)}/2-QU_3+O(Q^2)\)，故
\[
T_1^{(Q)}=-Q\frac{T_2^{(Q)}}2+Q^2U_3-Q^2U_3+O(Q^3)
=-\frac Q2T_2^{(Q)}+O(Q^3).
\]
因 \(Q^3=r^{3k}\subseteq r^{2k+1}\)，第二式给出 \(T_1^{(Q)}\equiv-\frac Q2T_2^{(Q)}\pmod{r^{2k+1}}\)。

对 \(T_2^{(Q)}\)，把 \(c=s+rt\)（\(1\le s\le r-1\)，\(0\le t\le r^{k-1}-1\)）展开：
\[
c^{-2}=s^{-2}-2rt\,s^{-3}+3r^2t^2s^{-4}-\cdots.
\]
对 \(t\) 求和。首项给出 \(r^{k-1}T_2\)；含 \(s^{-3}\) 的项为
\(-r^k(r^{k-1}-1)\sum_{s=1}^{r-1}s^{-3}\)，而 \(\sum_{s=1}^{r-1}s^{-3}\equiv0\pmod r\)（\(r\ge5\) 时 \(r-1\nmid3\)），故该项被 \(r^{k+1}\) 整除；更高项次数更高。于是 \(T_2^{(Q)}\equiv r^{k-1}T_2\pmod{r^{k+1}}\)。

\(T_1,T_2\) 的 Bernoulli 同余 (3.1) 是经典 Wolstenholme 同余（可由配对展开或 Kummer 同余得到；见 Meštrović/Helou–Terjanian 及主报告 §2.3）。由 (3.1)：
\(T_2^{(Q)}/r^k\equiv T_2/r\equiv\frac23B_{r-3}\pmod r\)，故
\[
T_2^{(Q)}\equiv0\pmod{r^k},\qquad
T_2^{(Q)}\equiv r^k\tau_2\pmod{r^{k+1}},\quad
\tau_2:=\frac{T_2}{r}\bmod r\equiv\frac23B_{r-3}\pmod r.
\tag{3.5}
\]
又 \(T_1\equiv-\frac{r^2}3B\equiv-\frac r2T_2\pmod{r^3}\)，且由 (3.3) 同理有 \(T_1^{(Q)}\equiv-\frac Q2T_2^{(Q)}\pmod{r^{2k+1}}\)；特别 \(T_1^{(Q)}\equiv0\pmod{r^{2k}}\)。

最后处理 \(S_j\)。按 \(n=c+Qt\)（\(1\le c\le Q,\ r\nmid c\)，\(0\le t<M\)）分组：
\[
S_j=\sum_{c,t}(c+Qt)^{-j}
=\sum_{m\ge0}(-1)^m\binom{j+m-1}{m}Q^mP_m(M)\,T_{j+m}^{(Q)},
\tag{3.6}
\]
其中 \(P_m(M)=\sum_{t=0}^{M-1}t^m\in\mathbf Z\)。对 \(S_1\)：
- \(m=0\) 项为 \(MT_1^{(Q)}\equiv0\pmod{r^{2k}}\)；
- \(m=1\) 项为 \(-QP_1T_2^{(Q)}\)，由 \(T_2^{(Q)}\equiv0\pmod{r^k}\) 得被 \(r^{2k}\) 整除；
- \(m\ge2\) 项含 \(Q^m\)，被 \(r^{2k}\) 整除。
故 \(S_1\equiv0\pmod{r^{2k}}\)。对 \(S_2\)：\(m=0\) 项 \(MT_2^{(Q)}\equiv0\pmod{r^k}\)；\(m\ge1\) 项含 \(Q^m\)，被 \(r^k\) 整除。故 \(S_2\equiv0\pmod{r^k}\)。∎

### 3.2 主定理与精确赋值

**定理 3.2（\(r\ge5\) 的塔式提升，[已证]）.** 设 \(r\ge5\) 为素数，\(k\ge1\)，\(r\nmid M\)。则
\[
R_k(M)\equiv1\pmod{r^{3k}}.
\tag{3.7}
\]
更精确地，若 \(r\nmid\mathrm{num}(B_{r-3})\)（\(r\) 不是 Wolstenholme 素数），则
\[
v_r\bigl(R_k(M)-1\bigr)=3k,\qquad
\frac{R_k(M)-1}{r^{3k}}\equiv -3\tau_2M^3\equiv-2B_{r-3}M^3\pmod r,
\tag{3.8}
\]
其中 \(\tau_2\equiv\frac23B_{r-3}\pmod r\)。

**证明.** 写
\[
\mathcal L_k:=\log R_k(M)
=\sum_{\ell\ge1}\frac{(-1)^{\ell+1}}{\ell}(2QM)^\ell S_\ell.
\tag{3.9}
\]
因 \(S_\ell\in\mathbf Z_r\)（分母均与 \(r\) 互素），且 \(Q=r^k\)。

- \(\ell=1\)：\((2QM)S_1=2r^kM\,S_1\)，由 (3.2) 被 \(r^{3k}\) 整除。
- \(\ell=2\)：\(-\frac12(2QM)^2S_2=-2r^{2k}M^2S_2\)，被 \(r^{3k}\) 整除。
- \(\ell\ge3\)：该项赋值至少 \(\ell k-v_r(\ell)\)。对 \(k\ge1\)，\(\ell k-v_r(\ell)\ge3k\)：
  - \(\ell=3,4\)：\(3k,4k\ge3k\)；
  - \(\ell\ge5\)：若 \(r=5,\ell=5\)，则 \(5k-1\ge3k\)（\(2k\ge1\)）；其余情形 \(\ell k-v_r(\ell)\ge\ell k-\log_r\ell\ge3k\)（直接检查 \(\ell=5\) 及 \(\ell\ge6\)：\(\ell-\log_5\ell\ge3\)）。

故 \(\mathcal L_k\equiv0\pmod{r^{3k}}\)。由于 \(r\ge5\)，\(\log\) 与 \(\exp\) 在 \(1+r\mathbf Z_r\) 上互逆；\(\mathcal L_k\in r^{3k}\mathbf Z_r\) 得
\(R_k=\exp(\mathcal L_k)\equiv1\pmod{r^{3k}}\)，即 (3.7)。

下面求精确赋值。需要把 \(S_1\) 保留到模 \(r^{2k+1}\)、\(S_2\) 保留到模 \(r^{k+1}\)。由 (3.6)：
\(S_1=MT_1^{(Q)}-QP_1T_2^{(Q)}+Q^2P_2T_3^{(Q)}+\cdots\)。其中 \(Q^2T_3^{(Q)}\) 的赋值至少 \(2k+(2k-1)=4k-1\ge2k+1\)（\(k\ge1\)），更高项含 \(Q^m\)（\(m\ge3\)）的赋值至少 \(3k\ge2k+1\)；故
\[
S_1\equiv MT_1^{(Q)}-QP_1T_2^{(Q)}\pmod{r^{2k+1}}.
\]
类似地 \(S_2=MT_2^{(Q)}-2QP_1T_3^{(Q)}+\cdots\)，而 \(QT_3^{(Q)}\) 的赋值至少 \(k+(2k-1)=3k-1\ge k+1\)（\(k\ge1\)），故
\[
S_2\equiv MT_2^{(Q)}\pmod{r^{k+1}}.
\]
于是 \(\ell=1,2\) 两项在模 \(r^{3k+1}\) 下为
\[
\mathcal L_k\equiv 2r^kM\bigl(MT_1^{(Q)}-QP_1T_2^{(Q)}\bigr)-2r^{2k}M^2\bigl(MT_2^{(Q)}\bigr)\pmod{r^{3k+1}}.
\tag{3.10}
\]
其余 \(\ell\ge3\) 项不贡献 \(r^{3k+1}\) 系数：\(\ell=3\) 项为 \(\frac83Q^3M^3S_3\)，\(S_3=MT_3^{(Q)}+\cdots\)，\(T_3^{(Q)}\) 的赋值至少 \(2k-1\)，故该项赋值至少 \(3k+2k-1=5k-1\ge3k+1\)；\(\ell=4\) 项赋值至少 \(4k+(k-1)=5k-1\ge3k+1\)（\(T_4^{(Q)}\) 的赋值至少 \(k-1\)）；\(\ell=5\) 项含 \(S_5\)，其赋值至少 \(k\)（\(T_5^{(Q)}\equiv0\pmod{r^k}\)），且分母 5 至多使 \(r=5\) 时降 1，故赋值至少 \(5k-1+k=6k-1\ge3k+1\)；\(\ell\ge6\) 项赋值至少 \(\ell k-v_r(\ell)\ge3k+1\)。

由引理 3.1(2)，\(T_1^{(Q)}=-\frac Q2T_2^{(Q)}+O(r^{2k+1})\)；因 \(2\) 是单位，
\[
2r^kM^2T_1^{(Q)}=-r^{2k}M^2T_2^{(Q)}+O(r^{3k+1}).
\]
代入 (3.10)：
\[
\mathcal L_k\equiv
-r^{2k}M^2T_2^{(Q)}
-2r^{2k}MP_1T_2^{(Q)}
-2r^{2k}M^3T_2^{(Q)}
+O(r^{3k+1}).
\]
注意 \(P_1=M(M-1)/2\)，故
\[
M^2+2MP_1+2M^3=M^2+M^2(M-1)+2M^3=3M^3.
\]
于是
\[
\mathcal L_k\equiv -3r^{2k}M^3T_2^{(Q)}\pmod{r^{3k+1}}.
\tag{3.11}
\]
由 (3.5)，\(T_2^{(Q)}\equiv r^k\tau_2\pmod{r^{k+1}}\)，故
\[
\mathcal L_k\equiv-3r^{3k}\tau_2M^3\pmod{r^{3k+1}}.
\]
当 \(r\ne3\) 且 \(\tau_2\not\equiv0\pmod r\) 时，\(-3\tau_2M^3\not\equiv0\pmod r\)；因此
\(v_r(\mathcal L_k)=3k\)。又 \(R_k=\exp(\mathcal L_k)\) 且
\(\mathcal L_k^2/2\) 的赋值至少 \(6k\ge3k+1\)，故
\(R_k-1\equiv\mathcal L_k\pmod{r^{3k+1}}\)，得 (3.8)。∎

**注 3.3（Wolstenholme 素数）.** 若 \(r\mid\mathrm{num}(B_{r-3})\)（Wolstenholme 素数，已知 \(16843,2124679\)），则 \(\tau_2\equiv0\pmod r\)，上面的 \(r^{3k}\) 系数消失，精确赋值可能大于 \(3k\)（例如主报告记录 \(r=16843\) 时 \(k=1,m=1\) 的 \(v_r(R_1-1)=4\)）。但**同余 (3.7) 仍成立**（证明中只用了 \(T_1^{(Q)}\equiv0\pmod{r^{2k}}\)、\(T_2^{(Q)}\equiv0\pmod{r^k}\)，未用非零性），且所有逐级归约仍成立。**[条件性：精确赋值公式 (3.8) 需 \(r\nmid\mathrm{num}(B_{r-3})\)。]**


**数值核对（[有限精确计算]）.** `check_leading_coeff.py`（输出 `leading_coeff_summary.json`）用精确有理数直接计算 \(k\ge2\) 的首项：对 \((r,k,M)=(5,2,1),(5,3,1),(7,2,1),(7,3,1),(11,2,1)\)，均得 \(v_r(R_k-1)=3k\)，且 \((R_k-1)/r^{3k}\bmod r\) 分别等于 \(3,3,1,1,3\)，与 (3.8) 的 \(-3\tau_2M^3\)（对应 \(\tau_2=4,4,2,2,10\)）一致；对 \(r=3\)、\((k,M)=(2,1),(2,2),(3,1),(3,2)\)，得 \(v_3(R_k-1)=6,6,9,9\)，首项系数 \(1,2,1,2\)，与 §4.1 的 \(M^3\bmod3\) 一致。

### 3.3 直接推论：模 \(r^3\)、模 \(r^6\)、模 \(r^{3a}\)

**推论 3.4（[已证]）.** 设 \(r\ge5\)，\(a\ge1\)，\(r\nmid M\)。则
\[
F_a(M)\equiv F_0(M)\pmod{r^3},\qquad
F_a(M)\equiv F_1(M)\pmod{r^6},\qquad
F_a(M)\equiv F_{a-1}(M)\pmod{r^{3a}}.
\tag{3.12}
\]
因此：
1. **（\(a=1\) 精确判据）** \(r^3\mid F_1(M)-3\iff r^3\mid F_0(M)-3\)。
2. **（一般 \(a\) 精确判据）**
   \[
   r^{3a}\mid F_a(M)-3\iff r^{3a}\mid F_{a-1}(M)-3.
   \tag{3.13}
   \]
3. **（旧错误的正确版本）** 对 \(e\ge1\)，
   \[
   \binom{3r^em}{r^em}\equiv\binom{3rm}{rm}\pmod{r^6},
   \qquad
   \binom{3r^em}{r^em}\equiv\binom{3m}{m}\pmod{r^3}.
   \tag{3.14}
   \]
   但一般
   \[
   \binom{3r^em}{r^em}\not\equiv\binom{3r}{r}\pmod{r^6}\quad(m>1),
   \qquad
   \binom{3r^em}{r^em}\not\equiv\binom{3m}{m}\pmod{r^{3e}}\quad(e\ge2).
   \tag{3.15}
   \]

**证明.** (3.12) 直接由 (2.1) 与 (3.7)：\(R_k\equiv1\pmod{r^{3k}}\)，\(k\ge2\) 时 \(3k\ge6\)。逐条：
- \(a=1\) 时 \(F_1=F_0R_1\)，\(R_1\equiv1\pmod{r^3}\)，故 \(F_1\equiv F_0\pmod{r^3}\)；
- \(F_a\equiv F_{a-1}\) 取 \(k=a\)；迭代关系 (3.13) 是把 \(F_a-F_{a-1}=F_{a-1}(R_a-1)\) 代入 \(r^{3a}\mid F_a-3\) 与 \(r^{3a}\mid F_{a-1}-3\) 的等价性（两者之差被 \(r^{3a}\) 整除）；
- \(F_a\equiv F_1\pmod{r^6}\) 取 \(k\ge2\) 的乘积；对 \(e=1\) 两边相同。

最后给出 (3.15) 的显式反例：
- \(p=5,e=2,m=2\)：
  \[
  F_2(2)=\binom{150}{50}\equiv13765\pmod{15625},\quad
  \binom{15}{5}=3003,\quad
  \binom{30}{10}\equiv13765\pmod{15625}.
  \]
  \(13765-3003=10762\)，\(v_5=0\)；而 \(F_2(2)\equiv C(30,10)\pmod{5^6}\)，故 (3.14) 正确而把 \(m\) 换成 1 的旧写法在模 5 即失败。\(p=7,e=2,m=2\) 同样：\(C(147,49)\equiv62784\pmod{7^6}\)，\(C(21,7)=116280\)，两者模 7 不等。
- \(p=5,e=2,m=1\)：\(F_2(1)=C(75,25)\)，\(F_0(1)=3\)，\(v_5(F_2-F_0)=3<6\)（也 \(<3e=6\)），故 \(F_e\not\equiv F_0\pmod{p^{3e}}\)。∎

**数值核对（[有限精确计算]）.** 对 \(p=5,7,11,13,17,19\)，\(e=1,2,3,4\)，\(1\le m\le30\)，\(p\nmid m\)（共 96+104+112+112+116+116=656 组）用 `modbin.binom_mod_prime_power` 检验：
- \(F_e(m)\equiv F_0(m)\pmod{p^3}\)：0 失配；
- \(F_e(m)\equiv F_1(m)\pmod{p^6}\)：0 失配。

### 3.4 \(R_1(M)\bmod r^6\) 的显式公式与 \(a=2\) 精确判据

**定理 3.5（\(R_1\bmod r^6\) 展开，[已证]）.** 设 \(r\ge5\) 为素数，\(r\nmid M\)，\(T_j=\sum_{s=1}^{r-1}s^{-j}\)，\(S_5=\sum_{1\le n\le5M,\,5\nmid n}n^{-5}\)。则
\[
R_1(M)-1\equiv L_r(M)\pmod{r^6},
\tag{3.16}
\]
其中
\[
\begin{aligned}
L_r(M)={}&2rM^2T_1-r^2M^2(3M-1)T_2
+\frac{r^3}{3}M^2(16M^2-9M+1)T_3\\
&-\frac{r^4}{2}M^3(21M^2-16M+3)T_4+E_r(M),
\end{aligned}
\tag{3.17}
\]
\[
E_r(M)=
\begin{cases}
0,&r\ge7,\\[2mm]
\dfrac{32}{5}\,r^5M^5S_5=32\cdot5^4M^5S_5,&r=5.
\end{cases}
\tag{3.18}
\]
（\(S_5\) 只需模 \(r^2\)；对 \(r=5\) 即模 25。）

**证明.** 由 (3.9) 取 \(k=1\)，\(Q=r\)，\(S_\ell=\sum_{n\le rM,\,r\nmid n}n^{-\ell}\)：
\[
\log R_1=2rM S_1-2r^2M^2S_2+\frac83r^3M^3S_3-4r^4M^4S_4+\frac{32}{5}r^5M^5S_5+O(r^6).
\tag{3.19}
\]
这里 \(\ell\ge6\) 项被 \(r^6\) 整除（赋值至少 \(\ell-v_r(\ell)\ge6\)；\(r=5,\ell=10\) 时为 \(10-1=9\)）。

把 (3.6) 逐项代入并按 \(T_j\) 收集。由引理 3.1，\(T_5\equiv0\pmod r\)，故所有含 \(T_5\) 的项（除 \(\ell=5\) 的 \(S_5\) 外）乘 \(r^5\) 后被 \(r^6\) 整除；在模 \(r^6\) 下保留 \(T_1,\dots,T_4\)。具体：
\[
\begin{aligned}
S_1&=MT_1-rP_1T_2+r^2P_2T_3-r^3P_3T_4+O(r^4),\\
S_2&=MT_2-2rP_1T_3+3r^2P_2T_4+O(r^3),\\
S_3&=MT_3-3rP_1T_4+O(r^2),\\
S_4&=MT_4+O(r),
\end{aligned}
\]
其中 \(P_m=P_m(M)\)，\(P_1=\frac{M(M-1)}2\)，\(P_2=\frac{M(M-1)(2M-1)}6\)，\(P_3=\frac{M^2(M-1)^2}4\)，\(P_4=O(M^5)\)（只进入被 \(r^6\) 整除的项）。代入 (3.19)：
\[
\begin{aligned}
T_1:{}& 2rM\cdot M=2rM^2;\\
T_2:{}& 2rM(-rP_1)-2r^2M^2\cdot M
=-r^2M\bigl[2P_1+2M^2\bigr]\\
&=-r^2M\bigl[M(M-1)+2M^2\bigr]
=-r^2M^2(3M-1);\\
T_3:{}& 2rM(r^2P_2)-2r^2M^2(-2rP_1)+\frac83r^3M^3\cdot M\\
&=r^3\Bigl[2MP_2+4M^2P_1+\frac83M^4\Bigr]\\
&=\frac{r^3}{3}M^2(16M^2-9M+1);\\
T_4:{}& 2rM(-r^3P_3)-2r^2M^2(3r^2P_2)+\frac83r^3M^3(-3rP_1)-4r^4M^4\cdot M\\
&=-r^4\Bigl[2MP_3+6M^2P_2+8M^3P_1+4M^5\Bigr]\\
&=-\frac{r^4}{2}M^3(21M^2-16M+3).
\end{aligned}
\]
（上面 \(T_3,T_4\) 的代数：\(2MP_2+4M^2P_1+\frac83M^4=\frac13M^2(16M^2-9M+1)\)；
\(2MP_3+6M^2P_2+8M^3P_1+4M^5=\frac12M^3(21M^2-16M+3)\)，可直接展开验证。）

最后 \(\ell=5\) 项给出
\[
\frac{32}{5}r^5M^5S_5.
\]
当 \(r\ge7\) 时分母 5 是单位，且 \(S_5=MT_5+O(rT_6)\)，\(T_5\equiv0\pmod r\)（因 \(r-1\nmid5\)），故 \(S_5\equiv0\pmod r\)，该项被 \(r^6\) 整除；当 \(r=5\) 时 \(r^5/5=5^4\)，整项保留为 \(32\cdot5^4M^5S_5\)，只需 \(S_5\bmod25\)。

最后，因 \(L_r(M)=\log R_1\equiv0\pmod{r^3}\)，\(\exp\) 展开给出
\(R_1-1\equiv L_r+L_r^2/2+\cdots\equiv L_r\pmod{r^6}\)（\(L_r^2/2\) 被 \(r^6\) 整除）。∎

**数值核验（[有限精确计算]）.** `verify_lifting.py` 对 \(r=5,7,11,13,17,19\)、\(1\le M\le20\)（共 114 组）直接乘出 \(R_1(M)\bmod r^6\)，与 \(L_r(M)\) 比较：全部相等，0 失配（`lifting_summary.json` 的 `L_formula_bad` 全为 0）。

**推论 3.6（局部提升的精确判据，[已证]）.** 设 \(r\ge5\)，\(r\nmid M\)，且 \(F_0(M)\equiv3\pmod{r^3}\)。写
\[
F_0(M)=3+r^3u,\qquad R_1(M)=1+r^3c+O(r^6),
\]
其中 \(u=(F_0(M)-3)/r^3\bmod r^3\in\mathbf Z/r^3\mathbf Z\)，\(c=L_r(M)/r^3\bmod r^3\)。则
\[
F_1(M)\equiv3+r^3(u+3c)\pmod{r^6},
\tag{3.20}
\]
故
\[
r^6\mid F_1(M)-3\iff u+3c\equiv0\pmod{r^3}.
\tag{3.21}
\]
等价地，以下三条**互不等价**：
\[
\underbrace{r^3\mid F_0(M)-3}_{\text{必要，}a\ge1\text{ 时均由 }(3.12)\text{ 必要}}
\ \not\Longrightarrow\ 
\underbrace{r^6\mid F_0(M)-3}_{\text{错误地把它当 }a=2\text{ 条件}}
\ \not\Longleftrightarrow\ 
\underbrace{r^6\mid F_1(M)-3}_{\text{精确的 }a=2\text{ 条件}}.
\]
对 \(a\ge2\)，由 (3.12) \(F_a\equiv F_1\pmod{r^6}\)，故 \(r^6\mid F_a-3\iff r^6\mid F_1-3\iff u+3c\equiv0\)。

**证明.** \(F_1=F_0R_1=(3+r^3u)(1+r^3c+O(r^6))
=3+r^3(u+3c)+O(r^6)\)。两边减 3 得 (3.20)，除以 \(r^3\) 即 (3.21)。∎

**系 3.7（\(c\bmod r\) 与“\(R_1\not\equiv1\pmod{r^6}\)”，[已证]）.** 设 \(r\ge5\) 为素数。则
\[
c_r(M)\equiv -3\tau_2M^3\equiv -2B_{r-3}M^3\pmod r,\qquad
\tau_2\equiv\frac23B_{r-3}\pmod r.
\tag{3.22}
\]
因此：
- 若 \(r\nmid\mathrm{num}(B_{r-3})\)（非 Wolstenholme 素数），则对一切 \(r\nmid M\)，
  \[
  c_r(M)\not\equiv0\pmod r,\qquad v_r(R_1(M)-1)=3,\qquad R_1(M)\not\equiv1\pmod{r^6}.
  \]
  特别地，
  \[
  v_r\bigl(F_a(M)-F_0(M)\bigr)=3+v_r(F_0(M))\quad(\forall a\ge1).
  \tag{3.23}
  \]
  从而 \(F_a(M)\equiv F_0(M)\pmod{r^6}\iff r^3\mid F_0(M)\)；若 \(F_0\) 是单位（特别地若 \(F_0\equiv3\pmod{r^3}\)），则 **\(F_a\not\equiv F_0\pmod{r^4}\)**，更不可能 \(\pmod{r^{3a}}\)（\(a\ge2\)）。
- 若 \(r\) 是 Wolstenholme 素数，则 \(c_r(M)\equiv0\pmod r\)，上述非零性失效；精确值需更高阶计算（见注 3.3）。

**证明.** 把 (3.17) 除以 \(r^3\) 并模 \(r\)。由 (3.1)，
\(T_1=r^2\tau_1\)，\(T_2=r\tau_2\)，且
\(\tau_1\equiv-\frac12\tau_2\pmod r\)（因为 \(T_1\equiv-\frac r2T_2\pmod{r^3}\) 除以 \(r^2\)）。又 \(T_3\equiv T_4\equiv0\pmod r\)（\(r\ge5\) 时 \(r-1\nmid3,4\)，除非 \(r=5\) 且 \(r-1\mid4\)，此时 \(T_4\not\equiv0\pmod5\)，但该项乘 \(r^4\) 除以 \(r^3\) 后仍带因子 \(r\)，模 \(r\) 消失），所以模 \(r\) 只有前两项：
\[
c_r(M)\equiv2M^2\tau_1-M^2(3M-1)\tau_2
\equiv M^2\bigl(-\tau_2-(3M-1)\tau_2\bigr)
=-3\tau_2M^3\pmod r.
\]
（对 \(r=5\)，\(E_5/r^3=32\cdot5M^5S_5\equiv0\pmod5\)，不影响。）再由 (3.1) \(\tau_2\equiv\frac23B_{r-3}\)，得 (3.22)。非零时 \(v_r(R_1-1)=3\)。最后
\[
F_a-F_0=F_0(R_1\cdots R_a-1),\qquad
R_1\cdots R_a-1\equiv R_1-1\pmod{r^6}
\]
（因 \(R_k-1\in r^{3k}\mathbf Z_r\subseteq r^6\mathbf Z_r\)，\(k\ge2\)），故 \(v_r(R_1\cdots R_a-1)=3\)，得 (3.23)。∎

**有限精确计算（[有限精确计算]）.** 对全部 34 个素数 \(5\le r\le151\)，逐 \(M=1,\dots,r-1\) 计算
\(c_r(M)\bmod r\)：**全部非零**（`cmodr_all_hit_primes.json`；例如 \(\tau_2\) 对 \(r=5,7,11,13,17,19\) 分别 4,2,10,12,14,10，均非零）。因此 (3.22) 的非零结论对这 34 个素数、对一切 \(M\) 成立；结合 (3.23) 得到本文摘要第 6 条。这个验证是精确有限计算，不外推为所有素数（Wolstenholme 素数处会失效）。

**例 3.8（\(a=2\) 时 \(r^3\) 条件不充分的具体数值）.** 取 \(r=5\)。
- \(M=1\)：\(F_0=3\equiv3\pmod{125}\)，但 \(F_1=C(15,5)=3003\)，\(F_1-3=3000\)，\(v_5=3<6\)；所以 \(M=1\) 过 \(r^3\) 必要检查却不过 \(a=2\) 的 \(r^6\) 条件。
- 在 \(1\le M\le10^6\)、\(5\nmid M\) 中，共 90 个 \(M\) 满足 \(C(3M,M)\equiv3\pmod{125}\)（(1.2) 型局部根），但**没有一个**满足 \(C(15M,5M)\equiv3\pmod{15625}\)（`[数值观察]`；见 §6）。这些根中 \(u+3c\bmod5=0\) 者有若干（例如 \(M=191,778,5041,10206\)，把 \(v_5(F_1-3)\) 提到 4），但模 125 仍不为 0。
- 类似地 \(r=7\)（\(M\le2\cdot10^5\) 共 25 个根）、\(r=11\)（\(M\le10^5\) 共 5 个根）、\(r=13\)（\(M\le5\cdot10^4\) 共 3 个根）均未发现 \(a=2\) 提升；此为数值观察，非定理。

---

## 4. 小素数的精确形式

### 4.1 \(r=3\)

**定理 4.1（[已证]）.** 设 \(M\ge1\)，\(3\nmid M\)，\(k\ge1\)。则
\[
R_k(M)\equiv1\pmod{3^{3k}},\qquad
v_3\bigl(R_k(M)-1\bigr)=3k,\qquad
\frac{R_k(M)-1}{3^{3k}}\equiv M^3\pmod3.
\tag{4.1}
\]
因而 \(F_a(M)\equiv F_0(M)\pmod{27}\)，且更强地
\[
F_a(M)\equiv F_0(M)\pmod{81}\quad(\forall a\ge1),
\tag{4.2}
\]
以及
\[
F_a(M)\equiv F_1(M)\pmod{3^6}\ (a\ge1),\qquad
F_a(M)\equiv F_{a-1}(M)\pmod{3^{3a}}.
\tag{4.3}
\]
逐级精确归约仍成立：
\[
3^{3a}\mid F_a(M)-3\iff3^{3a}\mid F_{a-1}(M)-3.
\tag{4.4}
\]

**证明要点（完整计算）.** 令 \(Q=3^k\)，重复 §3 的 \(T_j^{(Q)}\) 记号。注意 \(r=3\) 是特殊情形：单位模 \(Q\) 的个数为 \(2\cdot3^{k-1}\)，且对每个 \(3\nmid c\)，\(c^{-2}\equiv1\pmod3\)，故
\[
T_2^{(Q)}\equiv2\cdot3^{k-1}\equiv-3^{k-1}\equiv3^{k-1}t\pmod{3^k},\quad t\equiv2\pmod3.
\tag{4.5}
\]
配对 \(c\leftrightarrow Q-c\) 给 \(T_1^{(Q)}=-QU_2-Q^2U_3-\cdots\)，
\(T_2^{(Q)}=2U_2+2QU_3+\cdots\)，故
\[
T_1^{(Q)}\equiv-\frac Q2T_2^{(Q)}\pmod{Q^2=3^{2k}}.
\]
（这里模 \(3^{2k}\)，因为下一个未抵消项为 \(Q^3U_4\)，赋值 \(3k\ge2k\)。）

由 (3.6)：
\[
S_1=MT_1^{(Q)}-QP_1T_2^{(Q)}+O(Q^2),\qquad
S_2=MT_2^{(Q)}+O(QT_3^{(Q)}).
\]
其中 \(T_3^{(Q)}\equiv0\pmod{3^{2k}}\)：配对 \(c\leftrightarrow Q-c\) 给 \(c^{-3}+(Q-c)^{-3}=-3Qc^{-4}-6Q^2c^{-5}-\cdots\)，故 \(T_3^{(Q)}=-3QU_4-6Q^2U_5-\cdots\)，而 \(U_4=\sum_{c\in H}c^{-4}\equiv3^{k-1}\pmod{3^k}\)（每项 \(c^{-4}\equiv1\pmod3\)，\(H\) 有 \(3^{k-1}\) 个元素），于是 \(v_3(T_3^{(Q)})\ge1+k+(k-1)=2k\)。因此 \(S_2\equiv MT_2^{(Q)}\pmod{3^k}\)（\(QT_3^{(Q)}\) 的赋值至少 \(3k\ge k+1\)）；而 \(S_1\equiv-QT_2^{(Q)}(M/2+P_1)=-Q T_2^{(Q)}M^2/2\pmod{3^{2k}}\)（\(Q^2T_3^{(Q)}\) 的赋值至少 \(4k\ge2k\)）。

考察 \(\log R_k\) 的 \(\ell\) 项。注意 \(M/2+P_1=M/2+M(M-1)/2=M^2/2\)。
- \(\ell=1\)：由上面的 \(S_1\) 同余，
  \[
  2QM S_1\equiv2QM\cdot\left(-Q T_2^{(Q)}\frac{M^2}{2}\right)
  =-Q^2M^3T_2^{(Q)}\pmod{3^{3k}}.
  \]
- \(\ell=2\)：\(-2Q^2M^2S_2\equiv-2Q^2M^3T_2^{(Q)}\pmod{3^{3k}}\)。
- 两项相加：
  \[
  \log R_k\equiv-3Q^2M^3T_2^{(Q)}\pmod{3^{3k}}.
  \]
  由 (4.5)，\(Q^2T_2^{(Q)}\) 的赋值为 \(2k+(k-1)=3k-1\)，乘以 3 后为 \(3k\)。因此 \(\log R_k\) 的赋值为 \(3k\)，除以 \(3^{3k}\) 的系数为
  \[
  -3\cdot3^{2k}M^3\cdot3^{k-1}t/3^{3k}=-tM^3\equiv M^3\pmod3
  \]
  （因 \(t\equiv2\pmod3\)，\(-t\equiv1\)）。
- \(\ell\ge3\)：\(\ell=3\) 项赋值 \(3k-1+v_3(S_3)\)；\(S_3=MT_3^{(Q)}+O(QT_4^{(Q)})\)，\(T_3^{(Q)}\equiv0\pmod{3^{2k}}\)，故 \(\ge3k-1+2k=5k-1\ge3k\)；\(\ell=4\)：\(4k+v_3(S_4)\ge4k+(k-1)\ge3k\)；更高项同理。它们不改变 \(3k\) 阶系数。

所以 \(v_3(\log R_k)=3k\) 且系数为 \(M^3\not\equiv0\pmod3\)。因 \(\log R_k\in3^{3k}\mathbf Z_3\)，
\(R_k-1\equiv\log R_k\pmod{3^{3k+1}}\)，得 (4.1)。

由 (4.1)，\(R_1\equiv1+27M^3\pmod{81}\)。又 \(3\mid F_0(M)\)（Kummer：计算 \(M+2M\) 的三进制进位；\(M\) 的个位非零，\(2M\) 个位为 \(2\) 或 \(1\) 产生进位），于是
\[
F_1-F_0=F_0(R_1-1)\equiv0\pmod{3\cdot27=81}.
\]
对 \(k\ge2\)，\(R_k-1\) 被 \(3^6\) 整除，故 \(F_a\equiv F_1\pmod{3^6}\)，且 \(F_a\equiv F_0\pmod{81}\)。逐级归约同 §3.3。∎

**注 4.2.** 主报告 §2.4 曾指出“窗口估计 \(R_3(3^rm)\equiv1\pmod{3^{3r}}\) 仅在 \(r\le3,m\le10\) 数值核对”；定理 4.1 正是该估计的完整证明（对一切 \(k\ge1\)、\(3\nmid M\)）。另外数值核对（`verify_lifting.py`）对 \(M\le200\)、\(3\nmid M\)、\(k=1,2,3,4\)：\(v_3(R_k-1)=3k\)、\(F_k\equiv F_0\pmod{27}\) 全部一致；对 \(a=1,2,3\)、\(M\le40\) 的精确归约 (4.4) 全部一致。

### 4.2 \(r=2\)

**定理 4.3（[已证]）.** 设 \(M\ge1\) 为奇数，\(a\ge1\)，\(F_a(M)=C(3\cdot2^aM,2^aM)\)。则
\[
v_2\bigl(R_a(M)-1\bigr)=3a-1,
\tag{4.6}
\]
故
\[
R_a(M)\equiv1+2^{3a-1}\pmod{2^{3a}},\qquad
F_a(M)\equiv F_{a-1}(M)\pmod{2^{3a-1}}.
\tag{4.7}
\]
进一步：
\[
F_a(M)\equiv5F_0(M)\pmod8\quad(\forall a\ge1),
\tag{4.8}
\]
以及**精确提升判据**：
\[
2^{3a}\mid F_a(M)-3\iff
F_{a-1}(M)\equiv3+2^{3a-1}\pmod{2^{3a}}.
\tag{4.9}
\]
显式地：
\[
2^3\mid F_1-3\iff F_0\equiv7\pmod8;
\tag{4.10}
\]
\[
2^6\mid F_2-3\iff F_1\equiv35\pmod{64};
\tag{4.11}
\]
\[
2^9\mid F_3-3\iff F_2\equiv259\pmod{512}.
\tag{4.12}
\]

**证明.** 由 (2.1)，取 \(k=a\)，并注意 \(r=2\) 时 \(s=1\)：
\[
R_a(M)=\prod_{i=0}^{2^{a-1}M-1}\left(1+\frac{2^{a+1}M}{2i+1}\right).
\tag{4.13}
\]
记 \(x_i=\dfrac{2^{a+1}M}{2i+1}\)，则 \(v_2(x_i)=a+1\ge2\)。故 \(\log\) 在 \(1+4\mathbf Z_2\) 上收敛，且 \(R_a\equiv1\pmod4\)（每个因子 \(\equiv1\pmod4\)），\(\log\) 与 \(\exp\) 互逆。写
\[
\log R_a=\sum_{\ell\ge1}\frac{(-1)^{\ell+1}}{\ell}(2^{a+1}M)^\ell S_\ell,\qquad
S_\ell=\sum_{i=0}^{2^{a-1}M-1}(2i+1)^{-\ell}.
\tag{4.14}
\]

**\(\ell=1\) 项。** 先求 \(v_2(S_1)\)。

- \(a=1\)：\(S_1=\sum_{i=0}^{M-1}(2i+1)^{-1}\)，共 \(M\) 个奇数项，每项为奇数，\(M\) 为奇数，故 \(S_1\equiv1\pmod2\)，\(v_2(S_1)=0=2a-2\)。
- \(a\ge2\)：共 \(2^{a-1}M\) 项，配对 \(j=2i+1\) 与 \(2^aM-j\)（两者都是奇数）。每一对：
  \[
  \frac1j+\frac1{2^aM-j}=\frac{2^aM}{j(2^aM-j)},
  \]
  分母为奇数，故每对赋值恰为 \(a\)。对数为 \(2^{a-2}M\)，是奇数（\(a\ge2\)）。于是
  \[
  S_1=2^aM\sum_{\text{pairs}}\frac1{j(2^aM-j)}
  =2^{2a-2}\cdot(\text{奇数}),
  \]
  即 \(v_2(S_1)=2a-2\)（对 \(a\ge2\)；也涵盖 \(a=2\)：2 对中的 1 对）。

于是 \(\ell=1\) 项 \(2^{a+1}M S_1\) 的赋值为
\[
(a+1)+0=2=3\cdot1-1\quad(a=1),\qquad
(a+1)+(2a-2)=3a-1\quad(a\ge2).
\]
统一为 \(3a-1\)。

**\(\ell=2\) 项。** 系数为 \(-2^{2a+1}M^2\)（赋值 \(2a+1\)）。\(S_2=\sum(2i+1)^{-2}\)；每个奇数平方的逆 \(\equiv1\pmod8\)，共 \(2^{a-1}M\) 项。若 \(a\le3\)，则 \(S_2\equiv2^{a-1}M\not\equiv0\pmod{2^a}\)，故 \(v_2(S_2)=a-1\)；若 \(a\ge4\)，每项 \(\equiv1\pmod8\)，项数被 8 整除，故 \(S_2\equiv0\pmod8\)，仍有 \(v_2(S_2)\ge3=a-1\)。故 \(v_2(S_2)\ge a-1\)，于是 \(\ell=2\) 项赋值至少
\[
(2a+1)+(a-1)=3a\ge3a-1.
\]

**\(\ell\ge3\) 项。** 赋值至少
\[
(a+1)\ell-v_2(\ell).
\]
对 \(a\ge1,\ell\ge3\)，有 \((a+1)\ell-v_2(\ell)-(3a-1)=a(\ell-3)+\ell+1-v_2(\ell)\ge0\)（\(\ell\ge3\) 时 \(\ell+1\ge4>v_2(\ell)\)）。故这些项赋值严格大于 \(3a-1\)。

因此 \(v_2(\log R_a)=3a-1\)，且 \(\ell=1\) 项唯一决定首项系数；\(\log R_a\in2^{3a-1}\mathbf Z_2\) 且 \(R_a-\exp(\log R_a)\in2^{6a-1}\mathbf Z_2\subseteq2^{3a}\mathbf Z_2\)，得
\(v_2(R_a-1)=3a-1\) 及 \(R_a\equiv1+2^{3a-1}\pmod{2^{3a}}\)（因为 \(v_2(R_a-1)=3a-1\) 意味着商为奇数）。

(4.8)：由 (4.7) \(R_1\equiv1+4=5\pmod8\)；\(k\ge2\) 时 \(3k-1\ge5\)，\(R_k\equiv1\pmod8\)。故
\(F_a=F_0\prod_{k=1}^aR_k\equiv5F_0\pmod8\)。

(4.9)：若 \(F_{a-1}\) 为偶，则 \(F_a\) 为偶（\(R_a\) 为奇数），\(F_a-3\) 为奇，左边不成立；右边要求偶数 \(F_{a-1}\equiv\) 奇数 \(3+2^{3a-1}\pmod{2^{3a}}\)，也不成立。若 \(F_{a-1}\) 为奇，则
\[
F_a=F_{a-1}R_a\equiv F_{a-1}(1+2^{3a-1})
=F_{a-1}+2^{3a-1}F_{a-1}
\equiv F_{a-1}+2^{3a-1}\pmod{2^{3a}},
\]
因为 \(F_{a-1}\) 为奇数。于是
\(F_a\equiv3\pmod{2^{3a}}\iff F_{a-1}\equiv3-2^{3a-1}\equiv3+2^{3a-1}\pmod{2^{3a}}\)。∎

**与 p-induction 引理 A 的关系.** 该报告证明了 \(A_a\equiv A_{a-1}\pmod{2^{a+1}}\) 与 \(A_a\equiv5A_0\pmod8\)。定理 4.3 给出
\(A_a\equiv A_{a-1}\pmod{2^{3a-1}}\)（\(3a-1\ge a+1\) 对 \(a\ge1\)），严格强于前者；并给出精确提升公式 (4.9)，说明为何 \(2\)-进不能像 \(r\ge5\) 那样写成 \(F_a\equiv F_{a-1}\pmod{2^{3a}}\)：**总是少一位**。

**数值核对（[有限精确计算]）.** `verify_lifting.py`：
- \(M\) 奇、\(1\le M\le15\)、\(a=1,2,3,4\)：\(v_2(R_a-1)=2,5,8,11=3a-1\)，0 失配；
- \(M\) 奇、\(M\le41\)、\(a=1,2,3,4\)：精确提升等价 (4.9) 全部成立（21 组/每个 a，0 失配）；
- 例：\(M=1\) 时 \(F_0=3,F_1=15,F_2=495\)；\(F_0\equiv3\pmod8\) 不过 \(a=1\)（\(v_2(F_1-3)=2\)）；\(F_1=15\not\equiv35\pmod{64}\) 不过 \(a=2\)（\(v_2(F_2-3)=2\)）。\(M=9\) 时 \(F_0\equiv1\pmod8\)，\(v_2(F_1-3)=1\)。

---

## 5. 局部命中/反例的精确约束与数据审计

### 5.1 哪些条件是精确的、哪些只是必要

设 \(n\) 的分解中 \(r^a\parallel n\)，\(M=n/r^a\)，\(r\nmid M\)。主猜想的 \(r\)-局部必要条件为
\[
\tag{N} \qquad r^{3a}\mid F_a(M)-3.
\]
记“朴素检查”为
\[
\tag{C} \qquad C(3M,M)=F_0(M)\equiv3\pmod{r^3}.
\]

| 素数 \(r\) | 指数 \(a\) | (C) 与 (N) 的逻辑关系 | 精确判据 |
|---|---:|---|---|
| \(r\ge5\) | \(a=1\) | **等价** | \(r^3\mid F_0-3\iff r^3\mid F_1-3\)（推论 3.4） |
| \(r\ge5\) | \(a=2\) | (C) 只是**必要**；(C) 非充分；(C) 非必要于更强形式 \(F_0\equiv3\bmod r^6\) | \(r^6\mid F_1-3\)；若 (C) 成立，写 \(F_0=3+r^3u,\ R_1=1+r^3c+\cdots\)，精确条件为 \(u+3c\equiv0\pmod{r^3}\)（式 (3.21)） |
| \(r\ge5\) | \(a\ge3\) | (C) 只是**必要** | \(r^{3a}\mid F_{a-1}-3\)（逐级，(3.13)）；等价于 \(r^{3a}\mid F_a-3\) |
| \(r=3\) | \(a=1\) | **等价** | \(3^3\mid F_0-3\iff3^3\mid F_1-3\)（定理 4.1） |
| \(r=3\) | \(a\ge2\) | (C) 只是**必要**；且 \(F_a\equiv F_0\pmod{81}\)，故 \(a\ge2\) 时若 \(F_0-3\) 仅被 \(3^3\) 整除则失败 | \(3^{3a}\mid F_{a-1}-3\)（逐级） |
| \(r=2\) | \(a=1\) | **(C) 不是正确判据**；正确判据是 \(F_0\equiv7\pmod8\)（奇 \(M\)）；若 \(F_0\) 偶则直接失败 | \(2^3\mid F_1-3\iff F_0\equiv7\pmod8\)；\(F_1\equiv5F_0\pmod8\) |
| \(r=2\) | \(a\ge2\) | (C) 不是正确判据；即使 \(F_{a-1}\equiv3\pmod{2^{3a}}\) 也**不够** | 一位偏移：\(2^{3a}\mid F_a-3\iff F_{a-1}\equiv3+2^{3a-1}\pmod{2^{3a}}\)（定理 4.3） |

说明：

- 对 \(r\ge5\)，由 \(F_a\equiv F_{a-1}\pmod{r^{3a}}\)，若 (C) 不成立（即 \(r^3\nmid F_0-3\)），则由 \(F_a\equiv F_0\pmod{r^3}\) 得 \(r^3\nmid F_a-3\)，从而 \(r^{3a}\nmid F_a-3\)——**这是精确的失败证书**，与指数 \(a\) 多大无关。数据中所有 \(r\ge5\) 的失败证书都属于这一类。
- 对 \(r\ge5\)，若 (C) 成立，只说明 \(F_a\equiv3\pmod{r^3}\)；要过 \(r^{3a}\) 必须逐级满足更强条件。特别地 \(a=2\) 时需 \(F_1\equiv3\pmod{r^6}\)，其表达式由 (3.21) 给出，涉及 \(F_0\) 的 \(r^3\)-以上位数 \(u\) 与 \(R_1\) 的 \(r^3\)-位数 \(c\) 的抵消。单看 \(C(3M,M)\bmod r^3\) 无法判定。
- 对 \(r=2\)，由于 \(2^{3a}\mid F_a-3\) 与 \(2^{3a}\mid F_{a-1}-3\) 不等价（差一位），朴素检查 (C) 既不充分也不必要；正确的 \(a=1\) 必要条件是 \(F_0\equiv7\pmod8\)（若 \(F_0\) 为奇数）或直接要求 \(F_0\) 奇，而数据中 \(r=2\) 的残留均为 0，实际上 \(F_a\) 偶，故 \(v_2(F_a-3)=0\)，仍严格失败。
- 对 \(r=3\)，因 \(3\mid F_0\) 总成立且 \(R_1\equiv1+27M^3\pmod{81}\)，有 \(F_a\equiv F_0\pmod{81}\)；所以 \(a\ge2\) 时 \(F_0\equiv3\pmod{27}\) 只保证模 27 通过，离 \(3^{3a}\) 尚远。由于 \(3^3\mid F_0-3\) 时 \(F_0\equiv3\pmod{27}\)（\(v_3(F_0)=1\)），而 \(F_a\equiv F_0\pmod{81}\) 只到 81；若 \(F_0\equiv3+27u\pmod{81}\)，则 \(F_a\equiv3+27u\pmod{81}\)，\(u\not\equiv0\pmod3\) 时甚至 \(3^4\nmid F_a-3\)，更不用说 \(3^{3a}\)。精确逐级条件仍是 \(3^{3a}\mid F_{a-1}-3\)。

### 5.2 对 417 个局部命中的审计（[有限精确计算]）

数据来源（只读）：
- `p-pfree-search/results/hit_analysis.json`：\(q=53..151\) 的 3-free 命中 397 个（313 偶 + 84 奇；其中 \(q\le149\) 的 368 个即旧版数据：287 偶 + 81 奇；新增 \(q=151\) 的 29 个：26 偶 + 3 奇）；
- `p-general-search/unified_results.json`：\(q\le47\) 的命中 20 个。

审计脚本：`audit_hits.py`（输出 `audit_summary.json`）。对每个命中，取其**首个失败素因子**或用数据中记录的失败素因子，给出如下证书：

| 命中类别 | 个数 | 素因子 \(r\) 与指数 | 严格失败证书 | 结论 |
|---|---:|---|---|---|
| \(q=53..151\) 偶数 | 313 | \(r=2\)，\(a=v_2(m)\ge1\) | 数据 `local_checks` 给出 \(F_0=C(3M,M)\equiv0\pmod8\)；由定理 4.3 的 (4.8) \(F_a\equiv5F_0\equiv0\pmod8\)，故 \(F_a\) 为偶数，\(v_2(F_a-3)=0<3a\) | 在 \(r=2\) 处失败 |
| \(q=53..151\) 奇数（3-free） | 84 | 首个失败 \(r\ge5\)，指数 \(e=v_r(m)\) | 数据给出 \(F_0=C(3M,M)\not\equiv3\pmod{r^3}\)；由 \(F_e\equiv F_0\pmod{r^3}\)（推论 3.4），\(r^3\nmid F_e-3\)，故 \(r^{3e}\nmid F_e-3\) | 在 \(r\ge5\) 处失败 |
| \(q\le47\) 偶数 | 17 | \(r=2\)，\(a=v_2(m)\ge1\) | 数据 `C3n_n_mod` 为 0 模 \(2^{\min(3a,21)}\)（特别模 8 为 0），即 \(F_a\) 偶，\(v_2(F_a-3)=0<3a\)；与数据 `v_at_smallest_prime=0` 一致 | 在 \(r=2\) 处失败 |
| \(q\le47\) 奇数且 \(3\mid m\) | 3 | \(r=3\)，指数 \(e=7,2,3\) | 直接计算 \(v_3(F_e-3)=1<3e\)（数据 `v_at_smallest_prime=1`；模 \(3^2\)：\(F_e\equiv0\pmod9\)，\(F_e-3\equiv6\pmod9\)） | 在 \(r=3\) 处失败 |
| **合计** | **417** | | 全部有严格失败素因子；`all_certified=true` | **无一会是主猜想反例** |

其中 84 个奇数 3-free 命中的首个失败素因子分布（由 `audit_hits.py` 重新统计，与 P_BRIEF 一致）：
\[
r=5:45,\quad r=7:14,\quad r=11:15,\quad r=13:4,\quad r=17:2,\quad r=19:1,\quad r=23:1,\quad r=37:1,\quad r=41:1.
\]
其中新增 \(q=151\) 的 3 个奇数命中，首个失败素因子分别为 \(r=5\)（2 个，指数 \(e=1,3\)）与 \(r=11\)（1 个，\(e=3\)）。这里首个失败素因子的指数可能 \(>1\)（例如样检查中 \(q=97\) 的命中在 \(r=5\) 处指数 \(e=4\)）；但失败依据是模 \(r^3\) 的精确失败 \(C(3M,M)\not\equiv3\pmod{r^3}\)，故不论 \(e\) 大小都严格。

**独立抽样复核（[有限精确计算]）.** `audit_hits.py` 用 `modbin.binom_mod_prime_power` 独立重算：
- 随机抽 12 个 \(q=53..151\) 命中：偶数 10 个（含 \(q=151\) 的 1 个）的 \(F_0=C(3M,M)\bmod8\) 均为 0；奇数 2 个（\(q=139,r=13,e=1\)；\(q=97,r=5,e=4\)）的 \(C(3M,M)\bmod r^3\) 与记录一致且 \(\ne3\)。全部 `ok`。
- \(q\le47\) 前 6 个命中：\(r=2\) 的 \(F_a\bmod8=0\)（偶），\(r=3\) 的 \(F_a\bmod9=0\)（即 \(F_a-3\equiv6\pmod9\)，\(v_3=1\)）。全部 `ok`。

**对数据中 “pass_necessary” 字段的说明.**

1. 397 个 \(q=53..151\) 命中中 `local_checks` 的 `pass_necessary=true` 恰好 397 次，全部是**命中素数 \(q\) 自身、指数 1** 的检查（\(C(3m,m)\equiv3\pmod{q^3}\)）。由于 \(q\ge5\)、指数 1，这一检查是**精确**的：它等价于 \(q^3\mid F_1(m)-3\)，即 \(n=qm\) 在 \(q\) 处满足局部必要条件。注意它不是“所有素因子都通过”的证书；每个命中都至少有一个其它素因子使 `pass_necessary=false`。
2. 所有 `pass_necessary=true` 的指数均为 1，**没有**指数 \(\ge2\) 的“通过”记录；因此数据未使用（也未验证）\(a\ge2\) 的高阶提升。若将来搜索中出现 \(a\ge2\) 且 \(C(3M,M)\equiv3\pmod{r^3}\) 的候选，不能直接标为“通过”，必须用 (3.21)（\(r\ge5\)、\(a=2\)）或 (3.13)（一般 \(a\)），以及 \(r=2\) 的 (4.9)。
3. 数据脚本在 \(r=2\) 处把 `C(3M,M) mod 8 == 3` 当作通过条件；**这在逻辑上不正确**（正确是 \(F_0\equiv7\pmod8\) 才可能过 \(a=1\) 的 2-adic 条件；\(F_0\equiv3\pmod8\) 反而给出 \(v_2(F_1-3)=2\) 必败）。幸运的是，本批 313 个偶数命中的 \(F_0\bmod8\) 全为 0，故“未通过”的结论与严格证书一致；但该判据不应直接复用于一般候选。`q\le47` 的 17 个偶数命中数据另行直接计算了 \(v_2(F_a-3)=0\)，不依赖该错误判据。
4. 对 \(r=3\)，数据用 `C(3M,M) mod 27 ==3` 作为检查（在 \(a=1\) 精确、\(a\ge2\) 仅必要）；本批 \(q\le47\) 的含 3 命中直接计算了 \(v_3(F_a-3)=1\)，故结论严格。

**结论.** 417 个局部命中全部被精确排除，且排除证书只用到了：
- \(r\ge5\) 的 \(F_a\equiv F_0\pmod{r^3}\)（已证）；
- \(r=3\) 的直接赋值或 \(F_a\equiv F_0\pmod{27}\)；
- \(r=2\) 的 \(F_a\equiv5F_0\pmod8\) 与 \(F_a\) 偶。
没有任何一个命中需要依赖未证的高阶提升结论；因此“已知局部命中未升级为主猜想反例”这一结论在本报告框架下是**严格**的（范围限于这 417 个命中，不是对所有可能命中）。

---

## 6. 与已知结果的关系

1. **Jacobsthal / Ljunggren 同余.** 经典结果：对素数 \(p\ge5\)，
   \(\binom{pa}{pb}\equiv\binom ab\pmod{p^3}\)（更强形式含 \(p^3ab(a-b)\) 因子；见 Meštrović arXiv:1111.3057 的综述及其中 eq (37)(39)）。本文的式 (3.12) \(F_a\equiv F_0\pmod{r^3}\) 是其在 \(a=3,b=1\) 的迭代特例；塔式分解给出了该同余的一个完全初等证明，并给出逐级精确形式
   \(F_a\equiv F_{a-1}\pmod{r^{3a}}\)。主报告 §2.2 引用的 (37)(39) 即此。
2. **Meštrović 素数定理.** \(p\ge5\) 时 \(\binom{np}{p}\equiv n\pmod{p^3}\)（arXiv:1111.3057 §6 eq (35)）；取 \(n=3\) 得素数方向 \(p^3\mid C(3p,p)-3\)。本文 \(F_1(1)=C(3p,p)\) 的局部展开 (3.17) 在 \(M=1\) 给出
   \(C(3p,p)\equiv3+3p^3c(1)\pmod{p^6}\)，其中 \(c(1)\equiv-3\tau_2\equiv-2B_{p-3}\pmod p\)（非 Wolstenholme 时非零，给 \(v_p=3\)）；与主报告 §2.3 的 \(C(3p,p)\equiv3-6p^3B_{p-3}\pmod{p^4}\) 一致（注意 \(c(1)\equiv-2B\)，乘以 3 为 \(-6B\)）。
3. **Granville 三位窗口公式.** Granville (1997) 的 \(q\)-进阶乘窗口公式给出 \(\binom{3m}{m}\bmod q^3\) 的局部因子乘积；本文的塔式分解 \(R_k=\prod(1+2r^kM/n)\) 是 Jacobsthal 型乘积提升，不需要 Granville 窗口即可得到 \(R_k\equiv1\pmod{r^{3k}}\) 与显式 \(R_1\bmod r^6\)。两者在模 \(r^3\) 时等价；本文的优势是直接给出 \(r^6\) 的封闭展开及精确提升条件。
4. **主报告 §2.1.** 主报告已写出精确乘积 \(P_r=\prod_{u}(1+2p^rm/u)\)，并数值观察到 \(P_r\equiv1\pmod{p^{3r}}\)、\(v_p(P_r-1)=3r\)，但注明“形式化/严格证明仅部分给出”。本文定理 3.2 完整证明了 \(P_r\equiv1\pmod{p^{3r}}\)，并在非 Wolstenholme 素数情形证明了 \(v_p(P_r-1)=3r\) 及首项系数；在 Wolstenholme 素数情形证明同余仍成立、但精确赋值可更大。本文还补充了 \(r=2,3\) 的精确形式，以及 \(a=2\) 的显式 \(u+3c\) 判据。
5. **p-induction 报告.** 其引理 A（\(A_a\equiv5A_0\pmod8\)、\(A_a\equiv A_{a-1}\pmod{2^{a+1}}\)）与本文定理 4.3 一致；本文证明更强赋值 \(v_2(R_a-1)=3a-1\) 与精确提升 (4.9)。其 (J1)(J2) 在一般 \(m\) 下正确：\(F_e(m)\equiv F_0(m)\pmod{p^3}\)、\(F_e(m)\equiv F_1(m)\pmod{p^6}\)；其素数幂讨论只用 \(m=1\)，此时 \(F_1(1)=C(3p,p)\)，故“\(C(3p^e,p^e)\equiv C(3p,p)\pmod{p^6}\)（\(e\ge2\)）”正确，但**不能**把它写成“\(C(3p^em,p^em)\equiv C(3p,p)\pmod{p^6}\) 对一般 \(m\)”的结论。本文 (3.15) 给出 \(p=5,e=2,m=2\) 的反例。
6. **p-main-counterexample §0.5.** 其“对每个 \(r^e\parallel m\)，\(r\ge5\)：\(r^{3e}\mid C(3n/r,n/r)-3\)（一步 Ljunggren 同余）”是正确的精确判据：取 \(n=r^eM\)，该条件即 \(r^{3e}\mid F_{e-1}(M)-3\)，由 (3.13) 等价于 \(r^{3e}\mid F_e(M)-3\)。其 \(r=2\) 情形使用直接计算 \(v_2(C(3n,n)-3)\ge3v_2(m)\)，与定理 4.3 的“一位偏移”相容（直接算 \(F_a\) 模 \(2^{3a}\) 是最稳妥的；不能改为只算 \(F_{a-1}\bmod2^{3a}\)）。
7. **p-audit / p-BRIEF.** 其“全部局部命中未升级为主猜想反例”的结论由本文 §5.2 精确证书支持（p-audit 时为 388 个；P_BRIEF 更新到 \(q=151\) 后为 417 个，本文审计已重跑并全部通过）；同时本文指出数据脚本在 \(r=2\) 的 `pass_necessary` 判据（\(C(3M,M)\equiv3\pmod8\)）不是正确的一般判据（虽然本批结论不受影响），建议在后续搜索脚本中更换为 (4.9) 或直接计算 \(F_a\bmod2^{3a}\) 的赋值。

---

## 7. 数值证据、反例与可复现文件

### 7.1 旧错误与正确版本的具体数值

**表 7.1**（`check_examples.py` 输出 `examples_summary.json`；\(F_0=C(3m,m)\)，\(F_1=C(3pm,pm)\)，\(F_p=C(3p,p)\)）：

| \(p\) | \(e\) | \(m\) | \(F_e\bmod p^6\) | \(C(3p,p)\bmod p^6\) | \(v_p(F_e-F_0)\) | \(v_p(F_e-F_1)\) | \(v_p(F_e-F_p)\) |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 5 | 2 | 1 | 3003 | 3003 | 3 | 6 | 6 |
| 5 | 2 | 2 | 13765 | 3003 | 4 | 7 | 0 |
| 5 | 3 | 2 | 13765 | 3003 | 4 | 7 | 0 |
| 7 | 2 | 2 | 62784 | 116280 | 3 | 6 | 0 |

读法：
- \(m=1\) 时 \(F_e\equiv C(3p,p)\pmod{p^6}\) 与 \(F_e\equiv C(3pm,pm)\pmod{p^6}\) 都成立（这里 \(F_1=C(3p,p)\)）。
- \(m=2\) 时 \(F_e\equiv C(3pm,pm)\pmod{p^6}\) 仍成立（\(v_p(F_e-F_1)\ge6\)），但 \(F_e\not\equiv C(3p,p)\pmod{p^6}\)，且 \(p=5\) 时连模 5 都不等（\(v_5(F_e-F_p)=0\)）；\(F_e\not\equiv F_0\pmod{p^{3e}}\)（\(v_p(F_e-F_0)=4<6\)）。
- 表 7.1 同时展示旧写法的两种误用：把 \(m\) 换成 \(1\) 得 \(F_e\equiv C(3p,p)\)（错）；把 \(F_1\) 换成 \(F_0\) 得 \(F_e\equiv F_0\pmod{p^{3e}}\)（错）。正确是 \(F_e\equiv F_1\pmod{p^6}\) 与逐级 \(F_e\equiv F_{e-1}\pmod{p^{3e}}\)。

### 7.2 塔式赋值的数值表

`verify_lifting.py`（`lifting_summary.json`）：

| \(r\) | \(M\) 范围 | \(v_r(R_1-1)\) | \(v_r(R_2-1)\) | \(v_r(R_3-1)\) | \(v_r(R_4-1)\) |
|---:|---|---:|---:|---:|---:|
| 2 | 奇 \(M\le15\) | 2 | 5 | 8 | 11 |
| 3 | \(3\nmid M\le14\) | 3 | 6 | 9 | 12 |
| 5 | \(5\nmid M\le8\) | 3 | 6 | 9 | — |
| 7 | \(7\nmid M\le8\) | 3 | 6 | 9 | — |

与定理 3.2（非 Wolstenholme 素数 \(3k\)）、定理 4.1（\(r=3\) 为 \(3k\)）、定理 4.3（\(r=2\) 为 \(3k-1\)）完全一致。此外：
- `tower_r5,r7,r11,r13` 对 \(j=1,2,3\)、\(M\le8\) 检查 \(F_j=F_{j-1}R_j\pmod{r^{3j}}\)：全部 `true`；
- `L_formula_bad` 对 \(r=5,7,11,13,17,19\) 全部 0；
- `exact_r2`（\(a=1,2,3,4\)、21 个奇 \(M\le41\)）全部 `true`；`exact_r3`（\(a=1,2,3\)、26 个 \(3\nmid M\le40\)）全部 `true`。

### 7.3 \(c_r(M)\bmod r\) 的非零性

对 34 个素数 \(r=5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97,101,103,107,109,113,127,131,137,139,149,151\)，用
\(c_r(M)\equiv M^2\bigl(2\tau_1-(3M-1)\tau_2\bigr)\pmod r\) 枚举 \(1\le M\le r-1\)：**0 个零点**（`cmodr_all_hit_primes.json`）。因此这 34 个素数均满足
\(v_r(R_1(M)-1)=3\)（对所有 \(r\nmid M\)），而不是像 Wolstenholme 素数那样更高。注意这只是有限精确计算；对任意 \(r\ge5\)，定理 3.2 保证 \(R_1\equiv1\pmod{r^3}\)，但精确赋值 \(=3\) 需要 \(\tau_2\not\equiv0\pmod r\)（即非 Wolstenholme）。

### 7.4 \(a=2\) 提升的搜索（[数值观察]，非定理）

用 `modbin.binom_mod_prime_power` 精确扫描：
- \(r=5\)：\(1\le M\le10^6\)、\(5\nmid M\)：\(C(3M,M)\equiv3\pmod{125}\) 的 \(M\) 共 90 个；其中 \(C(15M,5M)\equiv3\pmod{15625}\) 的 **0 个**。
- \(r=7\)：\(M\le2\cdot10^5\)：局部根 25 个，\(a=2\) 提升 0 个。
- \(r=11\)：\(M\le10^5\)：局部根 5 个，\(a=2\) 提升 0 个。
- \(r=13\)：\(M\le5\cdot10^4\)：局部根 3 个，\(a=2\) 提升 0 个。
- \(r=5\)、\(M\le20000\) 的 10 个根为 \(1,163,191,778,5041,8256,10206,16378,17253,18878\)；其中 \(M=191,778,5041,10206\) 满足 \(u+3c\equiv0\pmod5\)（即 \(v_5(F_1-3)\ge4\)），但均不满足 \(\equiv0\pmod{125}\)。

这些阴性结果**不证明**不存在 \(a=2\) 提升的局部根；它们只说明在所示范围内没有，且 \(r^3\) 局部根本来就稀疏（\(r=5\) 在 \(10^6\) 内仅 90 个），而每个根再通过 \(r^6\) 条件的启发式概率约 \(1/r^3=1/125\)，预期不到 1 个，故 0 个并不意外。

---

## 8. 下一步建议

1. **替换数据脚本的局部判据.** 对 \(r\ge5\)、指数 \(a\)，使用逐级精确形式 \(r^{3a}\mid F_{a-1}(M)-3\)（或直接对 \(F_a\) 用模 \(r^{3a}\) 的 `binom_mod_prime_power`）；对 \(a=2\) 使用 \(u+3c\equiv0\pmod{r^3}\)（其中 \(c=L_r(M)/r^3\) 用定理 3.5，\(u=(F_0-3)/r^3\) 需先算 \(F_0\bmod r^6\)）；对 \(r=2\) 使用一位偏移公式 (4.9) 或直接算 \(v_2(F_a-3)\)。
2. **研究 \(a=2\) 提升的存在性.** 对每个给定素数 \(r\)，方程 \(F_0(M)\equiv3\pmod{r^3}\)（一个非周期的 digit 条件）与 \(u+3c\equiv0\pmod{r^3}\) 联立是有限可判定的（依赖 \(M\) 的 \(r\)-进数字），可尝试证明对某些 \(r\)（如 \(r=5\)）无解，或寻找首个解。若某素数处存在 \(a=2\) 提升，需再与其它素因子条件配合才能形成主猜想候选。
3. **Wolstenholme 素数情形.** 对 \(r=16843,2124679\) 计算 \(R_1(M)\bmod r^6\) 与 \(R_k\) 的精确赋值；本文的定理 3.2 仍保证同余 \(R_k\equiv1\pmod{r^{3k}}\)，但 \(c\bmod r=0\)，\(a=2\) 条件需用完整 \(L_r\)（不能只看首项）；这是主报告素数幂分支的公开难点（“超 Wolstenholme 素数”）在局部提升语言下的对应。
4. **\(r=3\) 分支的完整化.** 本文定理 4.1 已补上 \(R_k\equiv1\pmod{3^{3k}}\) 的证明；可进一步把 \(F_a\equiv F_0\pmod{81}\) 与主报告 §2.4 的 \(v_3(F_a-3)=1\)（\(m>1\)）证明衔接，形成 3 的倍数的完整初等证明（并与已有 Lean 非 3 幂分支对照）。
5. **主猜想.** 本文不解决主猜想；它把“局部命中为何全部失败”的证书精确化，并把 \(a\ge2\) 的正确检验写成可计算的同余。主猜想仍需对所有合数 \(n\) 找到至少一个素因子 \(r\) 使 (N) 失败；当前公开结果仍为 Open（见 FINAL_REPORT §0）。

---

## 附录 A：文件清单与复现

本目录（仅本目录写入）：

| 文件 | 内容 |
|---|---|
| `REPORT.md` | 本报告 |
| `verify_lifting.py` | 塔式恒等式、\(L_r\) 展开、\(r=2/3\) 赋值与精确提升等价性的数值核验；输出 `lifting_summary.json`、`lifting_verify.log` |
| `check_leading_coeff.py` | 直接精确核验 \(k\ge2\) 的 \(R_k-1\) 的赋值与首项系数（\(r\ge5\) 与 \(r=3\)）；输出 `leading_coeff_summary.json` |
| `check_cmodr_all.py` | 对 34 个素数 \(5\le r\le151\) 枚举 \(c_r(M)\bmod r\)，验证无零点；输出 `cmodr_all_hit_primes.json` |
| `audit_hits.py` | 读取 417 个局部命中数据，生成严格失败证书；用 `modbin` 独立抽样复核；输出 `audit_summary.json` |
| `check_examples.py` | 旧同余反例、\(r=5\) 的 \(a=2\) 扫描、\(c_r(M)\) 零点、2-adic 例子；输出 `examples_summary.json`、`cmodr_table.json` |
| `cmodr_all_hit_primes.json` | 34 个素数（5..151）的 \(\tau_1,\tau_2\) 与 \(c_r(M)\bmod r\) 零点统计（全 0） |
| `examples_summary.json` / `audit_summary.json` / `lifting_summary.json` / `leading_coeff_summary.json` / `cmodr_all_hit_primes.json` | 上述脚本输出 |

复现命令（在 `D:\数学\.pm\lead\work_2c7\sub2\th-lifting` 下）：

```bash
python verify_lifting.py
python audit_hits.py
python check_examples.py
python check_leading_coeff.py
python check_cmodr_all.py
```

依赖：Python 3（仅标准库 `math.comb`、`fractions`、`json`、`random`）；`audit_hits.py` 只读导入 `../p-main-counterexample/modbin.py`。所有同余/赋值计算均为精确整数运算；没有随机性影响结论（抽样仅用于展示独立复核）。

### A.1 `verify_lifting.py` 关键输出（`lifting_summary.json`）

```json
{
  "tower_r5": [[1,true],[2,true],[3,true]],
  "tower_r7": [[1,true],[2,true],[3,true]],
  "tower_r11": [[1,true],[2,true],[3,true]],
  "tower_r13": [[1,true],[2,true],[3,true]],
  "L_formula_bad": [[5,0],[7,0],[11,0],[13,0],[17,0],[19,0]],
  "tower_val_r5": [[1,[3]],[2,[6]],[3,[9]]],
  "tower_val_r7": [[1,[3]],[2,[6]],[3,[9]]],
  "tower_val_r3": [[1,[3]],[2,[6]],[3,[9]],[4,[12]]],
  "tower_val_r2": [[1,[2]],[2,[5]],[3,[8]],[4,[11]]],
  "exact_r2": [[1,21,true],[2,21,true],[3,21,true],[4,21,true]],
  "exact_r3": [[1,26,true],[2,26,true],[3,26,true]]
}
```

（`tower_val_r*` 的每项为 \([k,[v_r(R_k-1)\text{ 的取值集合}]]\)；`exact_r2/r3` 为 \([a,\text{测试数},\text{全部通过}]\)。）

### A.2 `audit_hits.py` 关键输出（`audit_summary.json`）

```
pfree: total=397, first_fail_counts={2:313, 5:45, 7:14, 11:15, 13:4, 17:2, 19:1, 23:1, 37:1, 41:1}, all_certified=true
pfree_sample: count=12, all_ok=true   # 10 偶数 + 2 奇数（q=139,r=13,e=1；q=97,r=5,e=4）
general_q_le_47: total=20, first_fail_counts={2:17, 3:3}, all_certified=true
general_sample: all_ok=true
```

### A.3 已知结论的状态汇总

| 结论 | 状态 |
|---|---|
| 塔式恒等式 \(F_a=F_0\prod R_k\) | [已证] |
| \(r\ge5\)：\(R_k\equiv1\pmod{r^{3k}}\) | [已证]（定理 3.2） |
| \(r\ge5\) 非 Wolstenholme：\(v_r(R_k-1)=3k\)、首项系数 | [已证]（定理 3.2；依赖标准 Bernoulli 同余 (3.1)） |
| \(R_1\bmod r^6\) 公式 \(L_r(M)\) | [已证]（定理 3.5）+ 有限核验 |
| \(a=2\) 精确判据 \(u+3c\equiv0\pmod{r^3}\) | [已证]（推论 3.6） |
| 对 34 个素数 \(5\le r\le151\)：\(c_r(M)\not\equiv0\pmod r\)、\(v_r(F_a-F_0)=3+v_r(F_0)\) | [有限精确计算]（`cmodr_all_hit_primes.json`） |
| \(r=3\)：\(R_k\equiv1\pmod{3^{3k}}\)、\(v_3=3k\)、\(F_a\equiv F_0\pmod{81}\) | [已证]（定理 4.1） |
| \(r=2\)：\(v_2(R_a-1)=3a-1\)、精确提升 (4.9)、\(F_a\equiv5F_0\pmod8\) | [已证]（定理 4.3） |
| 旧写法 \(F_e(m)\equiv C(3p,p)\pmod{p^6}\) 一般 \(m>1\) 不成立 | [反例，已证]（\(p=5,e=2,m=2\)） |
| 旧写法 \(F_e(m)\equiv F_0(m)\pmod{p^{3e}}\)（\(e\ge2\)）不成立 | [反例，已证]（\(p=5,e=2,m=1\)） |
| 417 个局部命中全部严格失败、非主猜想反例 | [已证 + 有限精确计算审计]（§5.2） |
| \(a=2\) 局部提升在 \(r=5\)（\(M\le10^6\)）等处不存在 | [数值观察]，非定理 |
| Wolstenholme 素数处精确赋值、\(a\ge2\) 提升一般存在性、主猜想 | [未证/开放] |

---

## 附录 B：关键代数展开的核对

为避免符号混淆，这里把 \(T_3,T_4\) 系数再列一遍（\(P_1=\frac{M(M-1)}2\)，\(P_2=\frac{M(M-1)(2M-1)}6\)，\(P_3=\frac{M^2(M-1)^2}4\)）：

\[
2MP_2+4M^2P_1+\frac83M^4
=\frac{M^2(M-1)(2M-1)}3+2M^3(M-1)+\frac83M^4
=\frac{M^2(16M^2-9M+1)}3.
\]

\[
2MP_3+6M^2P_2+8M^3P_1+4M^5
=\frac{M^3(M-1)^2}2+M^3(M-1)(2M-1)+4M^4(M-1)+4M^5
=\frac{M^3(21M^2-16M+3)}2.
\]

这两式与 §3.4 中 \(T_3,T_4\) 的系数一致；加上 \(T_1,T_2\) 系数即 (3.17)。再用 \(r=5,7,11,13,17,19,M\le20\) 的精确乘积核验，确保没有代数笔误。

（完）
