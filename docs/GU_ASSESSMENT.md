# Geometric Unity: what do the equations establish?

**Stage 1 of 5 · Fermion source fidelity · 18 December 2026 · First pass, independent review pending**

[Mandate, source fingerprint and stop rule](RESEARCH_AGENDA.md) · [Baseline Lean sources](https://github.com/witt3rd/gu-lean/tree/af61daecf5eb310a573be475a1e52dbb9fcce6b1/GUCore) · [Scoreboard](GU_STATUS.md)

## 1. Does the draft derive three light chiral families?

**Not in the argument examined.** The draft offers a concrete reason why ordinary spinor representations can recur in different geometric fields. Its low-curvature example suppresses a mixing term, but both sectors still have equations of motion. It does not show why only the indicated particles couple to the observed weak interaction. Conversely, the repository’s equal component counts do not prove that the visible theory is vector-like.

The first gap, **even granting the proposed branching**, is the step from **separate equations** to **selectively observable matter**. This is not a proof that no such selection is possible.

### 1.1 What Weinstein actually proposes

This reading uses the April 2021 draft, printed pages, not the 2013 lecture or a critic’s account. The summary on pp. 64–65, items iii and viii–ix, describes two starting fields on the fourteen-dimensional space $Y$: an ordinary spinor $\nu$ and a spinor-valued one-form $\zeta$. Their restrictions to four-dimensional spacetime $X$ are meant to yield two ordinary families and a third with different higher-dimensional origins. The draft proposes that the underlying theory need not be chiral even though the low-energy world is.

That is **not** the claim that three complete families fit in a single 64-component half-spinor. A count excluding that simpler claim misses the proposed mechanism.

| Draft location | Source claim | What must be checked separately |
|---|---|---|
| §3, (3.23)–(3.25) | Real 64-dimensional half-spinors of split signature, paired in a Majorana description; complex notation also appears. | Which components are independent after imposing the chosen real structure? |
| §§11.1–11.2, pp. 50–52, (11.1)–(11.6) | Gamma contraction separates a spinor from a vector-spinor. Splitting tangent and normal directions exposes another spinor-shaped term in the remainder. | Which summands survive field equations, constraints and reduction to the observed gauge group? |
| §11.3, pp. 52–53 | Tables give ordinary and additional candidate quantum numbers, including a spin-3/2 sector and entries labeled “Imposter”. | Which states are light, which are coupled, and which copies are independent? |
| §12.9, pp. 60–62, (12.12)–(12.21) | A stylized low-curvature limit decouples two equations. The two higher-dimensional chiralities are labeled luminous and dark after pullback. | Does either sector cease to source or respond to the gauge fields accessible to us? |
| §12.10, pp. 62–63, (12.22) | The last summand of the restricted Rarita–Schwinger sector is labeled the apparent third generation. | How does that assignment relate to the separate labels on p. 53 and to mass eigenstates? Footnote 13 explicitly distinguishes mass and flavor. |

### 1.2 The positive result: two places for a spinor inside one vector-spinor

There is a mathematical argument stronger than the dimension identity alone. This is the reviewer’s reconstruction of (11.1)–(11.3), not a new Lean theorem. Work at one point, with a nondegenerate orthogonal split $W=U\oplus V$, using full complex Dirac modules in even dimensions first. Write $S_W$ for the spinor module and $R_W$ for the kernel of Clifford contraction $W\otimes S_W\to S_W$.

In a pseudo-orthonormal frame, with Clifford convention $c(e_i)^2=-\epsilon_i$ and $\epsilon_i=\pm1$, the map

$$s\longmapsto -\frac{1}{\dim W}\sum_i \epsilon_i e_i\otimes c(e_i)s$$

is a right inverse to contraction: each term contributes $s/\dim W$. It is frame-independent because the sum uses the inverse metric. Apply the same construction separately in $U$ and $V$. Each partial contraction supplies a copy of the target spinor. Total contraction adds the two outputs, so one combination survives in its kernel: the pair of lifts of $s$ and $-s$. This accounts for the last term of (11.3). It is not a numerical accident.

For a **single complex half-spinor input**, Clifford multiplication reverses total chirality. Restricting to that input and tracking the opposite-chirality target gives the following dimensions. These are fibre components, not numbers of particles or on-shell polarizations.

| Origin in the one-form field | Components | Interpretation in the draft |
|---|---:|---|
| Total gamma trace | 64 | Ordinary second-family candidate from $\zeta$ |
| Gamma-traceless remainder: spacetime vector-spinor factor | 192 | Contains four-dimensional spin-3/2 representation content |
| Gamma-traceless remainder: normal vector-spinor factor | 576 | Four-dimensional spinor factors paired with internal 144-dimensional factors |
| Gamma-traceless remainder: difference of the two partial lifts | 64 | Last term of (12.22), explicitly labeled apparent third family |
| **Total** | **896** | $14\times64=64+(192+576+64)$ |

The ordinary starting field $\nu$ is **outside** this table. The two 64s inside $\zeta$ have different origins. The decomposition is relative to the split; it does not by itself give independent solutions, canonical kinetic terms, masses, or a count of light families. Whether the fields are real or complex must be settled before turning these dimensions into particle counts.

### 1.3 A source ambiguity the earlier audit flattened

On p. 62 the underbrace in (12.22) is on $S(TX)\otimes S(N)$, **not** on $S(TX)\otimes R(N)$. The latter contains the internal 144-dimensional factor. Thus $144\ne16$ does not disprove the assignment in (12.22).

There is nevertheless a question for the draft itself. The p. 53 table also labels selected quark and lepton rows “Imposter”. Reading the printed multiplicities literally, including the starred entries as numerical multiplicities, the whole table sums to **144**, whereas the named rows sum to **28**: $2(6)+2(3)+2(3)+1+2+1$. Taking just one copy of each named representation would instead give **16**. A multiplicity table alone does not specify which linear combinations are selected. The three totals describe different bookkeeping operations, not three measurements of the same population.

The most charitable reading is that the table lists possible matter-like quantum numbers in a larger sector while the underbrace singles out a distinct candidate. The cited passages do not provide a map identifying the two accounts or selecting the light combinations. **Flag for independent review:** verify the starred multiplicities and intended referent against the original table. Do not equate “imposter” with “mirror” by vocabulary alone.

### 1.4 Chirality is a property of representations, not just headcounts

Equation (12.20) explicitly shows that a fixed chirality on $Y$ contains both four-dimensional handednesses. That is compatible with four-dimensional chiral gauge behavior. For example, in compact internal notation, compare independent complex fields in two arrangements:

| Written with left and right fields | Rewritten entirely as left-handed fields | Gauge representation content |
|---|---|---|
| $16_L+16_R$ | $16+\overline{16}$ | Conjugate pair; vector-like under that internal group |
| $16_L+\overline{16}_R$ | $16+16$ | Two copies of the same complex representation; not such a pair |

The second line is **not** a claim that GU yields two independent families. If a reality condition relates the displayed terms, counting both as independent would double count. The example isolates what is lost when only dimensions are retained. In the draft one must also track the actual noncompact real form, its reduction (§11.4), and the surviving gauge action. The characteristic empirical question is which independent light fields carry weak charge, not whether two integers agree.

### 1.5 The low-curvature argument

Take the draft’s own stylized equations (12.13)–(12.17) at face value, in the exact zero-curvature limit. They reduce to

$$\not D_A\psi_L=0,\qquad \not D_A\psi_R=0.$$

The explicit term mixing the two fields is gone. Neither field has acquired a large mass, been projected out, or been shown to have zero coupling to an observable gauge current. The notation still contains $A$ in both operators. Even two independent massless equations can describe fields interacting with the same gauge field. The equations alone do not tell us whether that happens in GU.

This distinction matters because the draft labels one restricted sector dark in (12.20). Opposite chiralities **not mixing through a mass term** is different from one sector **not interacting with our detectors**. A derivation would have to specify the surviving interaction and mass operators and show their action on the candidate families and additional modes. The simplified example does not supply that step. The same limitation applies to reading the linkage in (12.21) as a numerical fermion-mass prediction.

The strongest counterreading is that §12.9 is explicitly an illustration, not the full field equation. Agreed: this limits what can be concluded **against** GU as much as what can be concluded **for** it. The issue is missing support for the inference in these passages, not an impossibility theorem about every completion.

### 1.6 Audit of the audit

| Baseline declaration | Proposition actually checked | Inference not checked |
|---|---|---|
| [A2 `spin14_to_spin10_spin4_branching`](../GUCore/Spin77Branching.lean#L60) | Equality of dimensions $64=16\cdot2+16\cdot2$ | Equivariant branching, conjugation or independent fields |
| [A2 `so10_16_sm_decomposition`](../GUCore/Spin77Branching.lean#L87) | The supplied six-entry list totals 16 and its linear and cubic hypercharge traces vanish. The entries agree with the ordinary table on p. 52 up to ordering. | Derivation of the list from GU, all anomaly conditions or a mass spectrum |
| [A2 `single_weyl_64_not_three_generations`](../GUCore/Spin77Branching.lean#L98) | Both counts are defined as 16; their difference is zero and $64<96$. | Mirror doubling or exclusion of a model using both $\nu$ and $\zeta$ |
| [A4 `gu_rarita_schwinger_832_split`](../GUCore/SteelmanAudit.lean#L89) | Dimension arithmetic for the remainder and its three terms | The Clifford splitting argued above, let alone the propagation of three light families |
| [A4 `gu_two_plus_one_exotic_and_vectorlike`](../GUCore/SteelmanAudit.lean#L119) | Equal assigned counts and dimensions 144, 576 and 192 | Vector-like couplings, observability or physical exclusion of the larger sector |

**Stage 1 judgment:** retain the geometric explanation for recurring spinor representations. Withdraw the single-half-spinor count as a refutation of the draft’s 2+1 proposal. Do not report three observed light chiral families as derived. The missing physical step is selection by the interactions and dynamics, not space for another 64 components.

**Scope:** Source-level comparison only. I inspected the cited passages, including rendered pp. 53, 61 and 62, and the A2 and relevant A4 declarations. I did not reconstruct all gauge branching tables, evaluate the full field equations, run Lean or `nl-fast`, or start A5. The [remaining stages](RESEARCH_AGENDA.md) and independent review are outstanding.
