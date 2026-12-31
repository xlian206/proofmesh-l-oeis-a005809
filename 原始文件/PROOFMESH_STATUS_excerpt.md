## 2026-12-31 22:37–23:30 · 用户指定「从 23 个挑一个继续攻坚」→ 转向新任务 L-oeis-a005809（公开猜想），完成部分结果

- 用户 22:37 指令：从 23 个可接节点挑一个继续攻坚，资源拉满。巡检中发现新任务 `L-oeis-a005809` 的两个超短 normal 子洞（`micro_2c7bf2518ffb21ff_2` 偶数、`_3` 奇合数；父节点为更高档骨架，C 档可接），claim 并攻坚。
- **该题实为公开未解猜想**：OEIS A005809 仍标 Conjecture（Gary Detlefs 2013）；TheoremDB P11704 Open；Left to Solve 页面 Open（1/3 steps proved，12+ 人、25 次交回、无已验证解、无 ≤1e9 反例）。素数方向已知（Meštrović eq (35)），节点 `_1` 已 VERIFIED。
- 主线程 + 10 个子智能体（lit-hunter, padic-theory, largest-prime, even-case, comp-search, granville, lean-api, lean-p3, lean-pp, wolstenholme）产出报告于 `work_2c7/sub/*/REPORT.md`；总报告 `work_2c7/FINAL_REPORT.md`；Left to Solve 档案 `work_2c7/leftsolve/`。
- 核心部分结果（未完成完整证明、无反例、无提交）：
  - 精确分解 `F(n)=C(3n,n)/3=F(m)∏_{r=1}^e P_r`，`P_r≡1 mod p^{3r}`、`v_p(P_r−1)=3r`（数值）；一步提升 `C(3p^e m,p^e m)≡C(3p^{e-1}m,p^{e-1}m) mod p^{3e}`；`C(3p^e m)≡C(3m,m) mod p^3`；`e≥2` 时 `≡C(3pm,pm) mod p^6`（注意：`≡C(3m,m) mod p^{3e}` 对 e≥2 不成立）。
  - `C(3p,p)≡3−6p³B_{p−3} mod p⁴`；非 Wolstenholme 素数处 v_p=3；已知 Wolstenholme 素数 16843、2124679 处 v_p=4<6，故 n=p² 在这两处失败。
  - p=3 分支完整初等证明：n=3m、3∤m、m>1 时 v3(C−3)=1；n=3^e 时 v3=4；3 的倍数中仅 n=3 成立。
  - 奇数合数走最大素因子路线归结为命题 P：q≥5 素数，q∤m，m>1，q³|C(3m,m)−3 ⇒ P⁺(m)>q。q=5,7,11 在完整周期 q⁵ 上枚举根类 F(m)≡1 mod q³，非平凡 q-光滑根只有 q 的幂；P 无一般证明。
  - 偶数：n≤2e6 无反例；n=2^a 时 v2(C−3)=2；2-adic 达标候选 1643 个全部在最大奇素因子失败。
  - 反例搜索：n≤10000 精确无合数（恰为 1228 个奇素数）；p≤31 的 squarefree pq 无解；n<3e5 的 mod p 扫描仅剩 791=7·113（v=1 失败）。
  - Lean（编译通过、无 sorry）：`sub/lean-p3/P3.lean` 证 `3|n → n≠0 → (¬∃e,n=3^e) → ¬ n³|C(3n,n)−3`；`sub/lean-pp/PowTwo.lean` 证 `a≥1 → ¬ Nat.ModEq ((2^a)³) (C(3·2^a,2^a)) 3`。
- 平台动作：两个节点租约 epoch 3；检查点分别保存 P3.lean 与 PowTwo.lean 代码 + 摘要（`_3` 为 `xlian206-ck3-code-3`，`_2` 为 `xlian206-ck4-code-2`）；**未提交 proof、未改节点状态**；收尾时以 `release=true`（不带内容）释放租约，保留代码。剩余核心为公开级难题（P、g(p,m)<6、Wolstenholme 型素数），C 档本会话无法闭合。
