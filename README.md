# Reduced comaximal graph domination in finite lattices with a nonprime maximal ideal

## Original statement

Let $L$ be a finite bounded lattice with at least one nonprime maximal ideal. Determine the ordinary domination number $\gamma(\mathcal{G}(L))$ of its reduced comaximal graph.

The nonprime hypothesis ensures that the reduced vertex set $V$ is nonempty. Let $C$ be the coatoms of $L$ that belong to $V$, where a coatom is an element immediately below $1$. For $m\in L$, set $B(m)=\{v\in V:v\le m\}$. Prove the formula

$$
\gamma(\mathcal{G}(L))=
\min_{\varnothing\ne S\subseteq C}
\left(|S|+\left|B\!\left(\bigwedge S\right)\setminus S\right|\right).
$$

Show that the displayed minimum is a lower bound for the size of every dominating set. Show that some nonempty $S\subseteq C$ attains this cost and that $S\cup B(\bigwedge S)$ is a dominating set of that size.

## Source or original work

Elham Mehdi-Nezhad, Domination and maximal intersecting families in comaximal graphs of commutative rings, arXiv:2611.08022v1 (5 November 2026), DOI 10.48550/arXiv.2611.08022. Section Seven, Problem Seven point Four. The opening of Section Six defines the reduced lattice comaximal graph and prime maximal ideals. The graph terminology paragraph in Section One defines ordinary domination.

## Definitions and assumptions

Write $1$ for the greatest element of $L$. An ideal is a nonempty down-set closed under finite joins. A maximal ideal is maximal among proper ideals. A maximal ideal $I$ is prime if, for all $x,y\in L$, membership $x\wedge y\in I$ implies $x\in I$ or $y\in I$. Thus the hypothesis requires a maximal ideal $I$ and elements $x,y\in L\setminus I$ with $x\wedge y\in I$.

Let $J(L)$ be the intersection of all maximal ideals. If the family of maximal ideals is empty, set $J(L)=L$. The reduced comaximal graph $\mathcal{G}(L)$ has vertex set $V=L\setminus(\{1\}\cup J(L))$. Distinct vertices $x,y$ are adjacent exactly when $x\vee y=1$. A set $D$ of vertices dominates if every vertex outside $D$ has a neighbor in $D$. The domination number $\gamma$ is the minimum cardinality of a dominating set.

## Source attribution

Authors: Elham Mehdi-Nezhad

Location: Section Seven, Problem Seven point Four. The opening of Section Six defines the reduced lattice comaximal graph and prime maximal ideals. The graph terminology paragraph in Section One defines ordinary domination.

Elham Mehdi-Nezhad posed the question and gave the diamond example. Afkhami and Khashyarmanesh studied the lattice comaximal graph. Trureturing proved the attained coatom minimum used to answer the question.

Previous manuscript commit: `e24c8f8b60d38ee4359c19493a539b8fa54909b1`

## 中文题名

含非素极大理想的有限格中约化共极大图的支配数

## 中文题面

设 $L$ 为存在非素极大理想的有限有界格。确定其约化共极大图的普通支配数 $\gamma(\mathcal{G}(L))$。

非素极大理想的存在保证约化顶点集 $V$ 非空。令 $C$ 为 $L$ 中属于 $V$ 的所有余原子组成的集合，其中余原子指被 $1$ 覆盖的元素。对 $m\in L$，记 $B(m)=\{v\in V:v\le m\}$。证明下式。

$$
\gamma(\mathcal{G}(L))=
\min_{\varnothing\ne S\subseteq C}
\left(|S|+\left|B\!\left(\bigwedge S\right)\setminus S\right|\right).
$$

证明式中的最小值是每个支配集基数的下界，并证明存在非空的 $S\subseteq C$ 达到该代价，且 $S\cup B(\bigwedge S)$ 是具有该基数的支配集。

## 中文假设

记 $1$ 为 $L$ 的最大元。理想是对有限并封闭的非空下集，极大理想是在真理想中按包含关系极大的理想。若对任意 $x,y\in L$，由 $x\wedge y\in I$ 都可推出 $x\in I$ 或 $y\in I$，则称极大理想 $I$ 为素理想。因此，题设要求存在一个极大理想 $I$ 及元素 $x,y\in L\setminus I$，使得 $x\wedge y\in I$。

记 $J(L)$ 为所有极大理想的交。若极大理想族为空，约定 $J(L)=L$。约化共极大图 $\mathcal{G}(L)$ 的顶点集为 $V=L\setminus(\{1\}\cup J(L))$。两个不同顶点 $x,y$ 相邻当且仅当 $x\vee y=1$。如果顶点集 $D$ 之外的每个顶点在 $D$ 中都有邻点，则 $D$ 是支配集。支配数 $\gamma$ 是支配集的最小基数。

## 中文来源说明

Elham Mehdi-Nezhad，《交换环共极大图中的支配与极大相交族》，arXiv:2611.08022v1（2026 年 11 月 5 日），DOI 10.48550/arXiv.2611.08022。第七节第四题。第六节开头定义格的约化共极大图与极大理想的素性。第一节的图论术语段落定义普通支配。

## Mathematical value

The least coatom seed cost computes the ordinary domination number from the lattice order. An attaining seed gives a minimum dominating set.

## 中文价值说明

由格的序关系计算余原子种子的最小代价，即得普通支配数。达到最小代价的种子给出一个最小支配集。

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

# Lean4Human Proof Workspace

**English** · [简体中文](#简体中文)

Use this template to host one mathematical proposition `P`. The target registry starts empty. A maintainer registers the source, its exact location and the Lean statement. Contributors can then submit a proof of either `P` or `¬ P`. To see which versions of the Books template and the Mathesis layer are installed, run `./tbook template status` from the repository root.

Each Lean4Human topic repository holds one frozen proposition node in Lean4Human’s kernel-verified mathematical knowledge graph. Its permanent problem ID leads back to the exact source and location. Whole-paper inventories map relationships across statements, including reuse of existing results and derivation from other statements in the paper. An open node is settled when an offline Lean kernel run issues a receipt verifying a proof of the frozen proposition or its negation.

Browse the Lean4Human problem catalog. [English catalog](https://lean4human.org/en/problems) · [简体中文题库](https://lean4human.org/zh/problems)

## Set up a workspace

The template already contains the proof workflows and pinned Lean environment. If you used **Use this template** to create a repository, bind the empty registry and both tool configuration files to its repository name before registering a target. Then check the installed layout from the repository root. [Instance setup](PROJECT.md#merge-rules-for-proof-prs) · [How to register a proposition](lean/PROPOSITION.md)

```sh
bash docs/layer-mathesis/mathesis check --layout-only
```

The layout check reads `lean/targets.json`. With an empty registry, it reports `workspace-installed` and `research_ready: false`. Proof submissions open once the maintainer registers the target and marks it ready. The proposition is undecided while there is no verified solution, including after a failed build. A verified proof of the proposition gives `proved`. A verified proof of its negation gives `disproved`.

A proof can opt into the official trureturing library. The proof workflow resolves the version requested in the solution. [Choose an upstream version](lean/PROOF_SUBMISSION.md#use-a-theorem-from-trureturing)

## Try the examples

- Copy the Mathesis LaTeX manuscript to your writing directory and supply your authors, statement and references. [Sample manuscript](docs/layer-mathesis/manuscript/note.tex)
- With Lean installed, run `lake exe cache get && lake build Solution` inside `lean/demo/` to compile a proof of the binomial square identity for all integers. The demo is a standalone practice exercise. [Demo statement](lean/demo/Target.lean) · [Worked proof](lean/demo/Solution.lean)

## Submit a proof

1. Find the ready target ID and source location in `lean/targets.json`. Read the exact proposition in `lean/targets/<id>/Target.lean`.
2. To prepare a local editor workspace, run `bash docs/layer-mathesis/mathesis harness paper-prepare . <id>` from the repository root, using the registered ID.
3. Import `Target` in `lean/proofs/<id>/Solution.lean`. To prove the proposition, declare `wishpool_solution : wishpool_target_prop`. To disprove it, declare `wishpool_disproof : ¬ wishpool_target_prop`. If you have a counterexample, use it to derive the negation in Lean. Place any helper modules under `lean/proofs/<id>/Modules/`.
4. Enable Actions in your fork and push the branch containing your solution and helpers. In your fork’s Actions tab, open the **Paper target contribution** run for the commit you pushed and check the **Fork proof precheck** job. Once it passes for your latest commit, open a pull request against `main`. If you opened one early, close it and open a new PR from the same branch. You can also reopen the original PR to keep its discussion. Read **Mathesis paper proof** on the current PR commit. Open the linked run to see the original proof receipt. In a Lean4Human topic, the portal records whether Lean verified the proposition or its negation.

For a worked submission and the repository's branch and PR conventions, see the [proof submission guide](lean/PROOF_SUBMISSION.md) and [contributing guide](PROJECT.md#contributing). Contributors confirm CC BY 4.0 for original proof contributions in the PR body. [Content contribution terms](PROJECT.md#content-contribution-terms)

In a Lean4Human topic repository, the first verified proof or disproof merged into protected `main` settles the proposition. Lean4Human permanently records the author's GitHub identity in its ledger using the account's immutable numeric ID, and the author becomes the topic maintainer. After that merge, only the first author or users with write, maintain, or admin access to the topic repository may submit CI-verified updates. Lean4Human automatically closes PRs targeting `main` from other authors. [Attribution and merge rules](https://github.com/the-omega-institute/lean4human/issues/133)

Read how Lean4Human verifies proofs and assigns credit. Explore whole-paper inventories and their links to propositions. The Honors Hall recognizes first verified solutions on Lean4Human and contributions to paper mapping. [Story](https://lean4human.org/en/story) · [Charted Papers & Works](https://lean4human.org/en/papers) · [Honors Hall](https://lean4human.org/en/leaderboard)

Link the GitHub account you use to submit proofs to see your first accepted solutions and later verified PRs under **My verified solutions**. [Account Honors & Verified Solutions](https://lean4human.org/en/account)

To correct credit for a proof or disproof, select **Report an attribution error on GitHub (public)** on its problem page.

In the A008365 example, the maintainer registered Detlefs's conjecture and a contributor used 17 as a counterexample. The solution-only PR received a `disproved` receipt. GitHub blocked a separate PR that also changed the target. [Registered proposition](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/2) · [Verified disproof](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/4) · [Rejected target change](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/5)

## 简体中文

[English](#lean4human-proof-workspace) · **简体中文**

这个模板为每个下游项目接收一个命题 `P`。模板自带空的目标登记表。创建项目后，维护者提交命题原文、出处和 Lean 陈述，贡献者可以用 Lean 证明 `P` 或 `¬ P`。克隆后，在仓库根目录用 `./tbook template status` 查看书库和 Mathesis 两层的安装状态。

每个 Lean4Human 题仓保存一个已冻结的命题，是 Lean4Human 内核验证数学知识图谱中的一个节点。通过永久题号可回查命题的确切来源及原文定位。整篇论文的清单记录命题之间的关系，包括对已有结果的复用和从同篇其他条目得到的推导。离线 Lean 内核运行生成回执，核实冻结命题的证明或否证，开放节点由此定真。

可在 Lean4Human 题库浏览命题。[简体中文题库](https://lean4human.org/zh/problems) · [English catalog](https://lean4human.org/en/problems)

### 初始化与本地检查

模板已包含证明工作流和固定版本的 Lean 环境。手动从模板建仓后，先将空的命题登记表和两份工具配置绑定到新仓，再从仓库根目录检查布局。[实例初始化](PROJECT.md#命题-pr-的合并规则) · [命题准备指南](lean/PROPOSITION.md)

```sh
bash docs/layer-mathesis/mathesis check --layout-only
```

布局检查读取 `lean/targets.json`。登记表为空时，安装报告为 `workspace-installed`、`research_ready: false`。维护者登记并开放唯一命题后才接受证明。登记后，解答可以暂空，结论为待定。Lean 验证原命题后记为成立（`proved`），验证同一命题的否定后记为不成立（`disproved`）。编译失败时仍为待定。

解答可以按需启用 trureturing 官方库。证明工作流在验证本次提交时解析解答指定的版本。[选择上游版本](lean/PROOF_SUBMISSION.md#使用-trureturing-定理)

### 本地样稿与 Lean demo

- `docs/layer-mathesis/manuscript/note.tex` 是 Mathesis 的 LaTeX 样稿。复制到自己的写作目录，填写实际作者、陈述和参考文献。
- `lean/demo/` 是初始化安装的独立 Lean 练习。已安装 Lean 的贡献者可以在该目录运行 `lake exe cache get && lake build Solution`，编译对任意整数成立的完全平方公式。这个练习的命题与解答只用于演示。[命题](lean/demo/Target.lean) · [解答](lean/demo/Solution.lean)

### 提交证明

1. 从 `lean/targets.json` 找到已开放的命题 ID 与原文定位，并阅读 `lean/targets/<id>/Target.lean`。
2. 可在仓库根目录运行 `bash docs/layer-mathesis/mathesis harness paper-prepare . <id>` 生成供编辑器使用的 Lake 工作区。将 `<id>` 换成登记表中的 ID。
3. 在 `lean/proofs/<id>/Solution.lean` 导入 `Target`，选择一个方向。证明原命题时声明 `wishpool_solution : wishpool_target_prop`，否证时声明 `wishpool_disproof : ¬ wishpool_target_prop`。给出反例时，用它推出原命题的否定。需要辅助模块时放在 `lean/proofs/<id>/Modules/`。
4. 在自己的 fork 启用 Actions，推送只包含解答及辅助模块的分支。在 fork 的 Actions 页面打开本次提交的 **Paper target contribution** 运行，确认最新提交的 **Fork proof precheck** 通过后，向题仓的 `main` 发起 PR。如果已经提前开了 PR，关闭后从同一分支新开一个即可。想保留讨论，也可以重新打开原 PR。查看当前提交的 **Mathesis paper proof** 检查结果。打开对应运行可查看原始回执。在 Lean4Human 题仓中，门户记录 Lean 验证的是原命题还是其否定。

具体示例见 [Mathesis 解答提交指南](lean/PROOF_SUBMISSION.md)。提交人在 PR 正文确认对原创证明贡献采用 CC BY 4.0。[内容共创协议](PROJECT.md#内容共创协议) · [贡献与协作规范](CONTRIBUTING.md)

在 Lean4Human 题仓中，首个通过验证并合入受保护 `main` 分支的证明或否证确定命题的结论。Lean4Human 用作者 GitHub 账号不可变的数字 ID 将其身份永久记入账本，作者成为题仓维护者。此后，只有首证作者或拥有该题仓 `write`、`maintain` 或 `admin` 权限的用户可以提交经 CI 验证的更新。Lean4Human 会自动关闭其他作者发往 `main` 的 PR。[署名与合并规则](https://github.com/the-omega-institute/lean4human/issues/133)

了解 Lean4Human 如何核验证明和记录署名，并查阅整篇论文的清单及其关联命题。荣耀殿堂表彰本站首解和文献测绘贡献。[故事](https://lean4human.org/zh/story) · [文献测绘成果](https://lean4human.org/zh/papers) · [荣耀殿堂](https://lean4human.org/zh/leaderboard)

绑定提交证明时使用的 GitHub 账户，即可在「我的已验证解答」中查看获接纳的首解和后续通过验证的 PR。[个人荣誉与已验证解答](https://lean4human.org/zh/account)

如需更正证明或否证的署名，请在对应题页选择「向 GitHub 公开反馈署名错误」。

A008365 示例先固定 Detlefs 猜想，再用 17 构造反例。只提交解答的 PR 得到了 `disproved` 回执；另一条 PR 同时改动了目标文件，GitHub 阻止了合并。[登记命题](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/2) · [提交否证](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/4) · [拒绝改题](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/5)
