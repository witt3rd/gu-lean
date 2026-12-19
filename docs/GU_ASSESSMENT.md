# Geometric Unity: what do the equations establish?

**Stages 1–2 of 5 · Fermion source fidelity and consistency · 18 December 2026 · First pass, independent review pending**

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
| [A2 `spin14_to_spin10_spin4_branching`](https://github.com/witt3rd/gu-lean/blob/af61dae/GUCore/Spin77Branching.lean#L60) | Equality of dimensions $64=16\cdot2+16\cdot2$ | Equivariant branching, conjugation or independent fields |
| [A2 `so10_16_sm_decomposition`](https://github.com/witt3rd/gu-lean/blob/af61dae/GUCore/Spin77Branching.lean#L87) | The supplied six-entry list totals 16 and its linear and cubic hypercharge traces vanish. The entries agree with the ordinary table on p. 52 up to ordering. | Derivation of the list from GU, all anomaly conditions or a mass spectrum |
| [A2 `single_weyl_64_not_three_generations`](https://github.com/witt3rd/gu-lean/blob/af61dae/GUCore/Spin77Branching.lean#L98) | Both counts are defined as 16; their difference is zero and $64<96$. | Mirror doubling or exclusion of a model using both $\nu$ and $\zeta$ |
| [A4 `gu_rarita_schwinger_832_split`](https://github.com/witt3rd/gu-lean/blob/af61dae/GUCore/SteelmanAudit.lean#L89) | Dimension arithmetic for the remainder and its three terms | The Clifford splitting argued above, let alone the propagation of three light families |
| [A4 `gu_two_plus_one_exotic_and_vectorlike`](https://github.com/witt3rd/gu-lean/blob/af61dae/GUCore/SteelmanAudit.lean#L119) | Equal assigned counts and dimensions 144, 576 and 192 | Vector-like couplings, observability or physical exclusion of the larger sector |

**Stage 1 judgment:** retain the geometric explanation for recurring spinor representations. Withdraw the single-half-spinor count as a refutation of the draft’s 2+1 proposal. Do not report three observed light chiral families as derived. The missing physical step is selection by the interactions and dynamics, not space for another 64 components.

**Scope:** Source-level comparison only. I inspected the cited passages, including rendered pp. 53, 61 and 62, and the A2 and relevant A4 declarations. I did not reconstruct all gauge branching tables, evaluate the full field equations, run Lean or `nl-fast`, or start A5. The [remaining stages](RESEARCH_AGENDA.md) and independent review are outstanding.

## 2. Consistency: does the first-order construction work as written?

**One printed identity fails a direct check; two broad objections in our baseline audit exceed their evidence.** The tilted gauge action and augmented torsion have incompatible signs. In contrast, a real-matrix anticommutator is not the operation the draft explicitly allows, and a count of noncompact generators is not a spectrum of physical ghosts. The claimed first variation of the full action remains unestablished in this review.

This is a retrospective source comparison, not a new Lean verification. Equation and page numbers below refer to the April 2021 draft. The negative labels follow [ETHOS](../ETHOS.md). They attach to the stated proposition or inference, not to GU as a whole.

### 2.1 Highest priority: Lemma 7.2 fails under the printed action

The draft wants the difference of two connections to transform by conjugation. That is a sound principle **when both connections receive the same inhomogeneous term**. Check the signs before using it. Write $d_0=d_{A_0}$ and $b=h^{-1}d_0h$. Equations (6.4), (6.9) and (6.13) use the tilted element $(h,-b)$. Equations (6.22) and (7.3) give $T=\varpi-\varepsilon^{-1}d_0\varepsilon$. Thus the printed rule and the Leibniz rule give

$$
\varpi'=h^{-1}\varpi h-b,\qquad
(\varepsilon h)^{-1}d_0(\varepsilon h)=h^{-1}(\varepsilon^{-1}d_0\varepsilon)h+b,
$$

$$\boxed{T'=h^{-1}Th-2b.}$$

**Witness in the stated gauge setting.** Take the identity element $(\varepsilon,\varpi)=(1,0)$ and a smooth central gauge transformation $h=e^{if}I$ of the draft’s $U(64,64)$ bundle, with real $f$ supported in a chart and $df\ne0$ somewhere. Scalar matrices commute with the connection, so $b=i\,df\,I$. Initially $T=0$. After the printed action it is $-2i\,df\,I$, whereas conjugating zero gives zero. This uses a genuine invertible gauge transformation, not an arbitrary matrix substituted for one.

**Conclusion refuted, narrowly:** the universal equivariance of (7.3) under (6.13) as printed. **Argument failure:** in (7.4) the first line has the minus sign and the next uses plus. The same change occurs in (6.20): the two entries of the bi-connection do not both transform with the asserted plus term under the written action. This is not just a choice between two consistent global sign conventions.

**Strongest counterreading.** The author likely intended the simultaneous transformation of two connections, under which the difference is indeed covariant. The existing Lean result verifies the cancellation for that plus-sign rule. But the minus sign also makes the stabilizer equation (6.6) and the cancellation in the projection (6.11)–(6.14) work. Replacing it only in (7.4) is not verification of the entire preceding construction. This finding does not rule out a consistently reformulated theory.

| Source passage and locator | Lean declaration with binders and hypotheses | Added assumptions or changed scope | What follows, what remains open |
|---|---|---|---|
| pp. 36–40, (6.4), (6.9), (6.13), (6.20), (7.3)–(7.4): tilted right action and equivariance | [A3 `augmented_torsion_equivariant`](https://github.com/witt3rd/gu-lean/blob/af61dae/GUCore/ShiabAudit.lean#L69) `{R : Type} (D : DiffRing R) (one : R)`; left unit, left/right distributivity over subtraction; `(eps epsInv h hInv varpi : R)` with `D.mul epsInv eps = one` | `varpi'` uses **addition** of `hInv * d0 h`; `epsInv'` is defined as `hInv * epsInv`. No inverse hypothesis on `hInv` is required for the algebraic identity. The integer witness uses zero derivation and cannot detect this sign difference. | **Positive** for the encoded plus rule. **Reconstruction failure** if reported as the printed rule. **Conclusion refuted** for that printed rule by the nonconstant phase above; this counterexample is a hand deduction, not a Lean theorem. |

### 2.2 Observerse: signature choices are not a particle census

At a point a symmetric four-dimensional metric has ten independent entries. The bundle of nondegenerate metrics of a fixed signature is open in each such fibre, hence the total dimension is fourteen. For the ordinary double contraction there are seven positive directions and three negative mixed directions. Changing the trace sign changes the count by one. The draft calls the trace choice discretionary on p. 19 and explicitly chooses split signature on p. 22. The audit’s DeWitt parameter is one way of encoding the choice, not an independently identified GU coupling. In that parametrization the trace direction $h=g$ has norm proportional to $4-16\lambda$, explaining the threshold $1/4$.

| Source passage and locator | Lean declaration with binders and hypotheses | Added assumptions or changed scope | What follows, what remains open |
|---|---|---|---|
| pp. 19, 22, (3.8)–(3.9), §3.5: trace and relative sign choices | [A1 `observerse_dim_eq_14`, `dewitt_lorentzian_fiber_signature`, `observerse_total_signature`](https://github.com/witt3rd/gu-lean/blob/af61dae/GUCore/ObserverseSignature.lean#L76), closed propositions at the encoded signatures | `dewittFiberSig` moves one count by definition; no tensor or $\lambda$ binder. Match sign order before comparing the draft’s $(4,6)$ with $(6,4)$. | **Kinematic:** dimension and conditional signature arithmetic agree. **Reconstruction failure** if the choices are described as forced by the geometry. |
| pp. 22–24, (3.19), (3.27)–(3.34), and pp. 43–45, (9.1)–(9.8): objection from kinetic signs | [A1 `so_pq_compact_iff (s : Signature)` and `spin64_and_spin77_indefinite_killing`](https://github.com/witt3rd/gu-lean/blob/af61dae/GUCore/ObserverseSignature.lean#L149), latter a closed count | Counts $pq$ for orthogonal algebras. No kinetic operator, inner product on physical states or constrained quotient. The draft’s `ad` in (3.34) uses $\mathfrak u(64,64)$, not just $\mathfrak{so}(7,7)$. | **Kinematic:** 24 and 49 are noncompact generator counts for the named subalgebras. **Reconstruction failure:** treating these as physical ghost multiplicities in GU. Unitarity is open, not established by defeating this objection. |

An unrestricted Yang–Mills term using an indefinite invariant form raises a serious relative-sign problem. It is not sufficient to establish which modes propagate in the draft’s constrained first-order system. We did not perform A5.

### 2.3 Shiab: which operation is actually proposed?

Equation (8.1) is a family of candidate contractions, not the Hodge star alone. On p. 42 the author says the earlier preferred choice could not be located. Nevertheless (9.3) gives a concrete expression to inspect. Both facts matter: one cannot treat the preferred choice as available, or ignore the printed candidate.

**Form degrees.** For input degree 2 in dimension 14, the first term of (9.3) has degree $1+12=13$. In the second term the inner wedge has degree $2+12=14$, its star gives 0, wedging with the one-form gives 1, and the outer star gives 13. Thus the two terms have the requested degree. This does not establish their internal algebra type or the asserted annihilation of Weyl curvature.

**Coefficient algebra.** Equation (3.34) specifies a pseudo-unitary adjoint bundle. For the Hermitian-form adjoint $X^\dagger=H^{-1}\overline X^T H$, if $X^\dagger=-X$ and $Y^\dagger=-Y$, then $P=XY+YX$ obeys $P^\dagger=P$. But $(iP)^\dagger=-iP$. This is precisely why the factor of $i$ in (8.1) and (12.27) matters. For example $X=Y=iI$ gives $iP=-2iI$, nonzero and in the same Lie algebra. A real skew projection of the unmultiplied product would instead give zero. These are different operations.

| Source passage and locator | Lean declaration with binders and hypotheses | Added assumptions or changed scope | What follows, what remains open |
|---|---|---|---|
| pp. 43, 66, (9.2)–(9.3), (12.24): two-forms to thirteen-forms | [A3 `shiab_degree_and_dim_audit`](https://github.com/witt3rd/gu-lean/blob/af61dae/GUCore/ShiabAudit.lean#L116), closed binomial arithmetic, coefficient dimension `soDim 14` | Uses rank 91. The actual (3.34) fibre has real dimension $128^2=16384$; the corresponding form fibre ranks are $91\cdot16384$ and $14\cdot16384$. These are not dimensions of spaces of smooth sections. | **Reconstruction failure** for the ranks of the full adjoint bundle. **Argument failure** if unequal ranks or $14-2=12$ are used to exclude a contraction. It need not be invertible. |
| pp. 41–42, 66, (8.1), (8.7), (12.26)–(12.27): bracket choices | [A3 `commutator_trace_zero (X Y : Mat2)`](https://github.com/witt3rd/gu-lean/blob/af61dae/GUCore/ShiabAudit.lean#L196), `anticommutator_skew_is_sym (X Y : Mat2)` with both skew; [A4 `StarRing.skewPart_anticomm_skew_eq_zero`](https://github.com/witt3rd/gu-lean/blob/af61dae/GUCore/SteelmanAudit.lean#L192) `{R : Type} (S : StarRing R) (x y : R)` with both `S.IsSkew` | Integer two-by-two examples and the abstract unmultiplied product. No conjugate-linear action on $i$ in the projection theorem. The draft expressly includes $i$. | **Positive** for the stated real projection identity. **Reconstruction failure** if applied to the draft’s $iP$. The coefficient-level objection does not establish failure of the full operator. |
| pp. 42–44, §8.2, (9.3) and footnote 10: Einstein-like contraction kills Weyl curvature | No A1–A4 declaration takes the invariant forms, a Weyl tensor and a metric as inputs and proves that conclusion. | Degree counting and closure of coefficients omit the actual contraction, normalization, bracket choices and curvature decomposition. | **Open.** The assertion is not established by the displayed degree or matrix checks. The missing historical choice alone is not disproof of the displayed candidate. |

The prior scoreboard associated the matrix objection with Nguyen–Polya. This review tests the objection **as encoded here** against the April draft. It has not verified the full external critique against its original target; no verdict on that paper is implied.

### 2.4 Swerve: the two displayed versions of the action need reconciliation

The most direct issue comes before integration by parts. On p. 44, (9.4) presents a compact pairing and an expanded integral as equal. With the ordinary Hodge star of (12.24) and the target in (9.2), two checks are possible directly on the printed expressions.

1. **Degree.** Call the proposed Shiab map $S:\Omega^2\to\Omega^{13}$. In the compact pairing, $\star S(\cdot)$ is a one-form, suitable for pairing with $T$. But the expanded integral prints $T\wedge\star S(\cdot)$, of degree $1+1=2$, not 14. The displayed mass integral $T\wedge\star T$ does have degree 14. The same Hodge star cannot play both roles without an additional convention or correction.
2. **Normalization.** The compact expression puts $\kappa_1/2$ on the quadratic torsion pairing; the expanded integral prints $\kappa_1$ multiplying $\int\mathrm{Tr}(T\wedge\star T)$. At fixed metric and $\varepsilon$, varying $\varpi$ changes $T$ by $\alpha$. A symmetric quadratic term contributes twice its coefficient. The compact coefficient gives the $\kappa_1$ dependence of (9.7); the expanded one gives twice that under the same pairing convention. No compensating definition was identified in the cited passage.

**Argument failure as printed:** the two lines do not justify a single unambiguous variation under these conventions. A notational or typesetting error is plausible. This is not a proof that no action could yield (9.7).

| Source passage and locator | Lean declaration with binders and hypotheses | Added assumptions or changed scope | What follows, what remains open |
|---|---|---|---|
| pp. 43–45, (9.2)–(9.7): equality of the compact and expanded actions | No baseline theorem equates these integrals. [A4 `swerveCubic1D`](https://github.com/witt3rd/gu-lean/blob/af61dae/GUCore/SteelmanAudit.lean#L294) `(F0 c1 c2 k1 T : Int)` is a definition. | Integer scalar polynomial, no wedge, Hodge operator, metric pairing or boundary. Uses half the mass coefficient before clearing denominators. | **Argument failure** in the displayed passage under ordinary form conventions. The mass-term discrepancy matters for nonzero $\kappa_1$. |
| pp. 44–45, (9.4), (9.7): cubic variation | [A4 `swerve_cubic_scalar_derivative (F0 c1 c2 k1 T s : Int)`](https://github.com/witt3rd/gu-lean/blob/af61dae/GUCore/SteelmanAudit.lean#L307) | After division by six the model uses $c_2T^3/6$; the draft writes $[T,T]/3$ inside a pairing. A coefficient dictionary and cyclicity under variation are needed. | **Positive:** exact scalar polynomial expansion. **Reconstruction failure** if advertised as verification of the draft’s weights. A bracket convention can account for a factor of two; the differing numerals alone are not a refutation. |
| pp. 44–45, (9.5)–(9.8): recovery of the field equation | [A4 `swerve_variation_self_adjoint_iff (S : Mat2)`](https://github.com/witt3rd/gu-lean/blob/af61dae/GUCore/SteelmanAudit.lean#L388), equality for all `T α : Vec2` iff `S.IsSym`; `swerve_self_adjoint_obstruction_witness` uses `rotGenJ` | Fixed integer matrix and dot product, not a differential operator on forms. The relevant bilinear expression pairs $T$ with the composition involving $S d_B$, not $S$ alone. | **Positive:** the finite-dimensional iff. **Reconstruction failure** if the rotation matrix is taken to refute the GU variation. Formal adjoint, boundary terms, cubic symmetry and the redundancy in (9.6) remain open. |

For clarity, if the quadratic contribution is $B(T,T)/2$, its variation is $[B(\alpha,T)+B(T,\alpha)]/2$. Recovering $B(\alpha,T)$ for every pair requires symmetry of **that bilinear form**. For forms on $Y$ this involves the pairing, covariant derivative, coefficients and admissible boundary conditions. It is not even an ordinary endomorphism-adjoint question for a bare map from degree 2 to degree 13. Likewise three placements of a variation in a cubic term cannot simply be counted as equal without checking the product. This is the obligation the scalar model leaves unresolved.

### 2.5 Stage 2 judgment and review boundary

- **Retain:** conditional dimension arithmetic, cancellation for the plus-sign rule, the correct exterior degrees of (9.3), pseudo-unitary closure of the indicated coefficient product, and the finite-dimensional variation checks.
- **Reject narrowly:** simultaneous validity of the printed tilted action, torsion definition and universal Lemma 7.2 equivariance. The counterexample targets those equations together.
- **Do not certify:** the printed action-to-equation passage, the full Shiab contraction, a physical ghost count, or a general impossibility theorem for GU.

The highest-value independent checks are the compatibility of (6.13) with (7.3), the extra star and relative mass coefficient on p. 44, and any source convention that would change those readings. I examined the pinned A1/A3/A4 declarations by source, checked the PDF fingerprint and inspected rendered pp. 37, 39, 40, 43, 44 and 45 alongside the text and appendix. The manual calculations are not Lean results. No new build, axiom inspection, kernel replay, physical spectrum calculation or A5 was attempted.

## 3. Evidence matrix

[**FAMILIES · 2+1 pilot**](audits/FAMILIES/MATRIX.md) — The draft motivates recurring spinor representations. Removing a mixing term does not establish which independent states carry visible weak charge. Our proposed Z-width comparison illustrates the missing step: it constrains invisible decay channels, not how many distinct geometric origins they have. No GU rate was derived. This retrospective pilot awaits independent challenge; it does not score the whole proposal.

### 3.1 First-order construction · remaining indexed claims

First pass against `6b8a2cc`, AI-assisted, independent review pending. IDs follow the [registry](../registry/provenance.json); the linked Stage 2 comparisons give the exact theorem scopes. These are mathematical prerequisites, not nine independent empirical predictions. Compare each with its own stated requirement before comparing a physical theory with experiment.

**Common check for the first five rows.** Write D for the fixed covariant derivative, b = h⁻¹Dh, a = ε⁻¹Dε and w = ϖ. Under ε → εh, the product rule gives a′ = h⁻¹ah + b. Compare w′ = h⁻¹wh + s b for the printed s = −1 and the audit variant s = +1. Thus the sum acquires (1+s)b and the difference w−a acquires (s−1)b beyond conjugation. This is our hand calculation for invertible gauge transformations; it does not depend on a numerical example or a choice of particle spectrum.

| Claim and April draft locator | Evidence versus requirement | Strongest counterreading or next decisive check |
|---|---|---|
| TILT · (6.4), (6.9), (6.13) | The printed translation has s = −1. The [A3 identity](#21-highest-priority-lemma-72-fails-under-the-printed-action) uses +1. Neither the transformation rule itself nor the entire group construction is refuted by failure of a later identity. | Later lines suggest +1; test that variant against both upstream cancellations below, not just torsion. |
| STABILIZER · (6.6–7) | At fixed A₀, a+w=0 selects w=−a, agreeing with the printed graph (6.9). Substituting the plus graph gives 2a instead. | Constant transformations can hide the difference. Require the same base action for nonzero a. |
| PROJECTION · (6.11–14) | π=ε(w+a)ε⁻¹ is invariant for −1. For +1 the residual is 2εbε⁻¹. Positive invariance check, not a proof of all principal-bundle properties. | A different projection needs its own derivation. The two signs agree for b=0 only in this characteristic-zero setting. |
| TORSION · (7.3–4) | w−a has residual −2b for −1. [GU-001](CORRESPONDENCE_REGISTER.md#gu-001--which-sign-governs-the-tilted-action) supplies a nonconstant central phase: universal equivariance as printed is refuted. | +1 cancels locally, but is not an author correction. |
| COVARIANCE · (6.20), (9.4–6) | The two entries do not both acquire +b. The displayed common-transformation argument fails. | A composite observable might still be invariant. Check its full transformation independently; no blanket noninvariance follows. |
| SIGNS · (3.19), (3.34) | [A1 counts](#22-observerse-signature-choices-are-not-a-particle-census) 24 and 49 noncompact generators for the specified orthogonal algebras, not physical modes of the full adjoint theory. | Constraints could remove directions. Determine the physical kinetic form before comparing with positive-norm propagation. |
| SHIAB · (8.1), (9.3), (12.27) | [Degree and adjoint checks](#23-shiab-which-operation-is-actually-proposed) support degree 13 and closure of the i-weighted product. Neither verifies Einstein-like contraction. | The real projection objection targets another operation. Test the specified contraction on Weyl curvature with fixed conventions. |
| ACTION · (9.4) | [GU-002 and GU-003](#24-swerve-the-two-displayed-versions-of-the-action-need-reconciliation): expanded degree 2 versus required 14; quadratic coefficient differs by a factor of two for nonzero κ₁. | A typographical error is possible. Establish one consistent pairing and coefficient dictionary before varying. |
| VARIATION · (9.5–8) | [A4 scalar and matrix tests](#24-swerve-the-two-displayed-versions-of-the-action-need-reconciliation) establish polynomial expansion and a symmetry criterion, not the field equation. | Test the composed operator, boundary terms and cubic symmetry. A nonsymmetric surrogate is not a field-theory counterexample. |

**Joint result.** Holding all other definitions fixed, no choice between these two signs preserves both the displayed projection and torsion equivariance for arbitrary h. This comparison narrows which derivations can be combined; it does not rule out different definitions. The A1 counts and Shiab degree checks survive independently. The action discrepancies require review even if the sign issue is resolved.

**Scientific limits.** Recovery of the Einstein equations and a physical spectrum remain unestablished here, so there is no matched explanatory scope for a parsimony ranking and no derived numerical observable for simulation. The sign witness tests an exact identity, not an experimental prediction. The audit produced a reusable detector example, not evidence of GU's scientific fertility. This covers the ten indexed topics including FAMILIES, not every draft claim. The Stage 4 appraisal below uses that bounded sample.

## 4. Scientific merit

**Provisional judgment: GU supplies a geometric account of why similar representation spaces recur. The reviewed evidence does not establish that this account explains the observed spectrum better than the Standard Model, recovers gravitational dynamics, or predicts a measurable departure from either theory.** The draft does make specific claims about new quantum numbers. Calling those claims nonexistent would be as misleading as treating them as a verified particle spectrum.

This is a retrospective assessment of the April 2021 draft against `b6ec2de`, not a score for every version of GU. The [five criteria](REVIEW_DESIGN.md) answer different questions. A failure in a proposed derivation does not erase an independent result, and a useful idea cannot compensate for a failed identity.

### Explanation — what becomes less arbitrary?

Take the observed repetition of weak-charge assignments as the target. A Standard Model description can repeat the family representations without explaining why there are three. GU offers a different organizing idea: an ordinary field, the trace of a one-form field, and a component of its trace-free remainder (§§11.1–2, 12.10). The [partial-lift argument](#12-the-positive-result-two-places-for-a-spinor-inside-one-vector-spinor) explains how a spinor can occur again in the kernel. It is our conditional reconstruction, not a theorem counting particles.

The strongest reading of p. 52 deserves attention: following (11.6) Weinstein proposes approximate separation of the **full** operator when relevant vacuum expectation values are small, not merely the toy example of §12.9. This names a regime but does not show which states carry the observed currents there. Even granting separation, a detector need not ignore the other sector. A common reduction, reality condition, mass spectrum and current calculation would change this judgment. For gravity the analogous missing step is the derivation of the claimed contraction and field equation, not the presence of tensor slots with gravitational labels (§§2.3–4).

### Prediction — what is fixed before observing it?

On p. 67, under “Experiment and The Scientific Method,” Weinstein explicitly offers “algebraic predictions” of internal quantum numbers and distinguishes them from energy scales still to be worked out. Separate three claims:

| Draft commitment | What a check can settle | Current assessment |
|---|---|---|
| Ordinary six entries, §11.3 p. 52 | Reproduction of known charge patterns after reduction | A2 checks a supplied list, not independent discovery or a derivation of that reduction. |
| Spin-3/2 cousin with reversed weak assignments, p. 52; additional multiplets, p. 53 | The proposed reduction could force or exclude specific representations. For example, row 15 lists a colour singlet weak triplet with charges +2, +1, 0. | Specific conditional content. Applying Q = T₃ + n/6 to the displayed n = 6 triplet reproduces those charges. This checks the reading of one row, not its necessity, novelty, mass or existence as a physical state. |
| Different third-family behavior beyond low energy, pp. 51–52, 62–63 | A specified interaction could yield a discriminating relation, threshold or rate | No such observable was derived here. Our [Z-width comparison](audits/FAMILIES/MATRIX.md) is a historical constraint, not Weinstein's forecast. |

A discrete selection rule can be predictive without a mass scale. The missing evidence is that a fixed GU version **requires** a distinguishable physical outcome, rather than allowing a representation. No numerical rate, mass or coupling passed the [ledger](PARAMETER_LEDGER.md) test. No simulation was run: choosing masses and interactions ourselves would test our choices.

### Parsimony — compare the same outputs

For the same low-energy matter content, count more than parent fields. GU uses a tangent/normal split, compact reduction and complex structure (§11.4, p. 53), and needs a selection of light states. The comparator takes repeated representations and fitted flavor parameters as inputs. Do not count a choice as free if GU derives it, or as a saving if its replacement is unspecified. Even granting the geometric reductions for free leaves the selection problem. Likewise (12.21) links three roles but supplies no verified parameter relation eliminating a fit. **No defensible ranking at equal coverage.** Comparing the entire GU program to the Standard Model alone would also omit gravity on one side.

### Falsifiability — which failure would count?

Weinstein distinguishes an idea from particular implementations (pp. 66–67). We agree that a failed implementation need not defeat the wider idea. The same distinction limits positive evidence: a success for one implementation transfers only to versions that retain what produced it. The printed equivariance identity has a counterexample (§2.1). A separate rank check flags [GU-004](CORRESPONDENCE_REGISTER.md#gu-004--scalar-multiplicity-in-the-bosonic-split). Neither is an experimental exclusion. Conversely, a null search below a finite energy cannot by itself exclude an unbounded mass or an unspecified production coupling. A future version could be tested if it fixes a channel, accessible regime and lower rate bound above an experimental upper limit under the same assumptions. A scale-independent forbidden pattern would also suffice if the relevant states could be identified independently. **Locally testable mathematics; no decisive empirical exclusion established for the reviewed proposal.**

### Fertility — what has the idea generated?

The 2+1 assignment raises a concrete question: do distinct higher-dimensional origins force different current relations after reduction? This is a direction for inquiry, not evidence that such a relation exists. No priority or independent follow-on study was conducted, so broader fertility is **unassessed**, not zero. The formal audit produced reusable distinctions between counts and representations, between two sign conventions and between independent evolution and detector visibility. These are benefits of the review, not confirmations of GU or proof that our method improves review outcomes.

### Review boundary and Stage 5 handoff

AI-assisted first pass. Rechecked the pinned digest, rendered pp. 51–53 and the top of p. 54, and read the methodological discussion on pp. 66–67 in the text extraction. Other findings rely on Stages 1–3. No new Lean run, external literature census, recorded claims or empirical study. The additional p. 54 check was incidental, not pre-registered.

A **different reviewer** should pin the commit introducing this section and independently (1) test the p. 52 full-operator reading against the weak-current objection, (2) identify any forced observable or parameter relation omitted here, (3) check GU-001–004 and the strongest alternative notation against the rendered draft, and (4) challenge whether the comparators cover the same phenomena. Record disagreements and what changes each judgment before disposition. No independent sign-off is claimed.
