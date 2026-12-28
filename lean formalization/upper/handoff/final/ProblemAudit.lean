import GraphJoin.CIJoin

/-! Closed statements of the two-player game written without the main theorem's
    abbreviations. The finite optimum at height n is the supremum of a finite
    set of fractions, with one equally likely outcome per ordered pair of stacks. -/

open MeasureTheory Filter
open scoped Topology
namespace ProblemAudit

noncomputable abbrev coins : Measure (ℕ → Bool) :=
  Measure.infinitePi (fun _ : ℕ => (PMF.uniformOfFintype Bool).toMeasure)

theorem normalized : IsProbabilityMeasure (coins.prod coins) := by infer_instance

theorem allRules (f g : (ℕ → Bool) → ℕ)
    (hf : AEMeasurable f coins) (hg : AEMeasurable g coins) :
    (coins.prod coins).real {xy | xy.1 (f xy.2) = true ∧ xy.2 (g xy.1) = true}
      ≤ (7 : ℝ) / 20 :=
  Levine.CI.upper f g hf hg

theorem measurableRules (f g : (ℕ → Bool) → ℕ)
    (hf : Measurable f) (hg : Measurable g) :
    (coins.prod coins).real {xy | xy.1 (f xy.2) = true ∧ xy.2 (g xy.1) = true}
      ≤ (7 : ℝ) / 20 :=
  allRules f g hf.aemeasurable hg.aemeasurable

theorem measurableValue :
    sSup {p : ℝ | ∃ f g : (ℕ → Bool) → ℕ, Measurable f ∧ Measurable g ∧
      (coins.prod coins).real {xy | xy.1 (f xy.2) = true ∧ xy.2 (g xy.1) = true} = p}
      = (7 : ℝ) / 20 :=
  Levine.CI.value

noncomputable def finiteScores (n : ℕ) : Set ℝ :=
  {p | ∃ f g : (Fin n → Bool) → Fin n,
    (((Finset.univ : Finset ((Fin n → Bool) × (Fin n → Bool))).filter fun xy =>
      xy.1 (f xy.2) = true ∧ xy.2 (g xy.1) = true).card : ℝ) /
        (Fintype.card (Fin n → Bool) : ℝ)^2 = p}

open Levine Levine.FiniteGame

private theorem lifted {n : ℕ} (f g : Strategy n) :
    winProbability (liftFiniteStrategy f) (liftFiniteStrategy g) ∈ finiteScores n :=
  ⟨f, g, (winProbability_liftFiniteStrategy f g).symm⟩

theorem finiteUpper (n : ℕ) : ∀ p ∈ finiteScores n, p ≤ (7 : ℝ) / 20 := by
  rintro _ ⟨f,g,rfl⟩
  rw [← show winProbability (liftFiniteStrategy f) (liftFiniteStrategy g) =
      (((Finset.univ : Finset ((Fin n → Bool) × (Fin n → Bool))).filter fun xy =>
        xy.1 (f xy.2) = true ∧ xy.2 (g xy.1) = true).card : ℝ) /
          (Fintype.card (Fin n → Bool) : ℝ)^2 from winProbability_liftFiniteStrategy f g]
  exact measurableRules _ _ (measurable_liftFiniteStrategy f) (measurable_liftFiniteStrategy g)

private def pad {m n : ℕ} (hmn : m ≤ n) (f : Strategy m) : Strategy n :=
  fun w => Fin.castLE hmn (f (fun i => w (Fin.castLE hmn i)))

private theorem increasing {m n : ℕ} (hmn : m ≤ n) : finiteScores m ⊆ finiteScores n := by
  rintro _ ⟨f,g,rfl⟩
  have h := lifted (pad hmn f) (pad hmn g)
  change winProbability (liftFiniteStrategy f) (liftFiniteStrategy g) ∈ finiteScores n at h
  rw [winProbability_liftFiniteStrategy] at h
  exact h

section Lower
open Levine.CyclicLower
private theorem prefixFinset (q : ℕ) :
    (prefixPairs q).toFinset = (Finset.univ : Finset (Word (3*q+1) × Word (3*q+1))) := by
  classical
  ext ⟨x, y⟩
  simp [mem_prefixPairs]

private theorem prefixLength (q : ℕ) :
    (prefixPairs q).length = Fintype.card (Word (3*q+1)) ^ 2 := by
  classical
  rw [← List.toFinset_card_of_nodup (prefixPairs_nodup q), prefixFinset,
    Finset.card_univ, Fintype.card_prod, sq]

private theorem prefixWinningCount (q : ℕ) :
    finiteWinCount (cyclicRule true q) (cyclicRule false q) (prefixPairs q) =
      (winningCount (cyclicRule true q) (cyclicRule false q) : ℤ) := by
  classical
  unfold finiteWinCount winningCount
  rw [← prefixFinset q, ← Finset.sum_boole, List.sum_toFinset _ (prefixPairs_nodup q)]
  simp only [finiteWin, Bool.and_eq_true]

private theorem near {ε : ℝ} (hε : 0 < ε) :
    ∃ m, ∃ p ∈ finiteScores m, 7 / 20 - ε < p := by
  obtain ⟨q, hq⟩ := exists_nat_gt (1 / (10 * ε))
  let f := cyclicRule true q
  let g := cyclicRule false q
  refine ⟨3*q+1, winProbability (liftFiniteStrategy f) (liftFiniteStrategy g),
    lifted f g, ?_⟩
  rw [winProbability_liftFiniteStrategy]
  have hden : 0 < (Fintype.card (Word (3*q+1)) : ℝ)^2 :=
    sq_pos_of_pos (by exact_mod_cast Fintype.card_pos)
  have hqε : 1 < (q : ℝ) * (10 * ε) := (div_lt_iff₀ (by positivity)).1 hq
  have hnat := cyclicPrefix_arbitraryAccuracy q
  rw [prefixLength, prefixWinningCount] at hnat
  have hc : 7 * (q : ℝ) * (Fintype.card (Word (3*q+1)) : ℝ)^2 <
      20 * q * (winningCount f g : ℝ) + 2 * (Fintype.card (Word (3*q+1)) : ℝ)^2 := by
    exact_mod_cast hnat
  have ha := mul_lt_mul_of_pos_right hqε hden
  apply (lt_div_iff₀ hden).2
  apply lt_of_mul_lt_mul_left _ (show 0 ≤ 20 * (q : ℝ) by positivity)
  nlinarith only [ha, hc]
end Lower

/-- The original limit of optimal success probabilities at finite heights. -/
theorem finiteLimit :
    Tendsto (fun n : ℕ => sSup (finiteScores n)) atTop (𝓝 ((7 : ℝ) / 20)) := by
  apply Metric.tendsto_atTop.2
  intro ε hε
  obtain ⟨m, p, hp, hclose⟩ := near hε
  refine ⟨m, ?_⟩
  intro n hn
  have hmem := increasing hn hp
  have hb : BddAbove (finiteScores n) := ⟨7 / 20, finiteUpper n⟩
  have lo := le_csSup hb hmem
  have hi : sSup (finiteScores n) ≤ (7 : ℝ) / 20 :=
    csSup_le ⟨p, hmem⟩ (finiteUpper n)
  rw [Real.dist_eq, abs_lt]
  constructor <;> linarith

end ProblemAudit

#print axioms Levine.CI.upper
#print axioms Levine.CI.value
#print axioms ProblemAudit.normalized
#print axioms ProblemAudit.allRules
#print axioms ProblemAudit.measurableRules
#print axioms ProblemAudit.measurableValue
#print axioms ProblemAudit.finiteUpper
#print axioms ProblemAudit.finiteLimit
