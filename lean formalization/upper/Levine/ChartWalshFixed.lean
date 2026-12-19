import Levine.ChartWalshSpaces
import Levine.GraphSpanChart
import Levine.GraphSpanKernelSound
import Levine.GraphSpanTarget
import Levine.PhysicalCutMaskStars

/-! The price checker supplies the exact cut space of the physical graph.
This permits a smaller search for its endpoints. Every vertex star is a
cut of that space, and the chosen stars must together generate it.
These two tests impose no restriction on the decoder. -/
namespace Levine.GraphCutSpan.Fixed

open Anchor CutSpace QuotientBridge GraphReduction SpaceCensus PhysicalCutMasks
open ChartWalshPrice.Adaptive.Pivot GraphCutSpan.Kernel
open private visit_eq from Levine.GraphSpanSearch
open private stars_actual from Levine.PhysicalCutMaskStars
open private fiber_mem from Levine.GraphSpanChart

variable {r k target : ℕ}

def valid (c : Chart r) (k target : ℕ) :=
  let words := starWords target (field (r := r) k)
  words.all (fun t => field k (c.tag t) == t) &&
    words.all (fun t => (List.range 15).all fun e =>
      !(t.testBit e && ((t &&& (2^e-1))==0)) || decide (t ∈ c.family e)) &&
    c.full.isNone && c.marks.isEmpty

private theorem reach {n : ℕ} {i j : Point → Fin n} (distinct : ∀ v, i v ≠ j v)
    (image : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (given : Represents r k target i j)
    (c : Chart r) (cover : ∀ t ∈ starWords target (field (r := r) k), ∀ e < 15,
      t.testBit e = true → t &&& (2^e-1) = 0 → t ∈ c.family e)
    (accept : ℕ → List ℕ → Bool)
    (test : visit c.family c.tag accept 30 0 0 15 0 1 [] = true) :
    ∃ s, accept (mask c.tag s) s = true ∧ Nonempty (LowStarChart.Pattern i j s) ∧
      ∀ t ∈ s, t ∈ starWords target (field (r := r) k) := by
  let words := starWords target (field (r := r) k)
  choose physical member reads using stars_actual given image rank _ (field_read k)
  have pass := (visit_eq c.family c.tag accept 30 0 0 15 0 []).symm.trans test
  obtain ⟨hats, nd, paid, ends⟩ := StarSearch.order_physical_where i j distinct physical reads words
    (fun s => accept (mask c.tag s) s = true) (fun a _ => member a)
    (fun t ht => by obtain ⟨x, _, rfl⟩ := List.mem_map.mp ht; exact field_small k x) (by
      intro xs len mem short nz counts
      exact LowStarSearch.complete c.family _ pass xs len (fun t ht => cover t (mem t ht)) short nz counts)
  let pattern : LowStarChart.Pattern i j (hats.map physical) := ⟨hats, physical, nd, rfl, reads, ends⟩
  refine ⟨_, paid, ⟨pattern⟩, ?_⟩
  intro t ht
  obtain ⟨a, _, rfl⟩ := List.mem_map.mp ht
  exact member a

private theorem agree {m n : ℕ} {i j : Point → Fin n}
    (a : Represents r k m i j) (b : Represents r k target i j) :
    m % (2^(2^(r+4))) = target % (2^(2^(r+4))) := by
  apply Nat.eq_of_testBit_eq
  intro x
  rw [Nat.testBit_mod_two_pow, Nat.testBit_mod_two_pow]
  by_cases hx : x < 2^(r+4)
  · have h : m.testBit x = true ↔ target.testBit x = true :=
      (a ⟨x,hx⟩).trans (b ⟨x,hx⟩).symm
    simp only [decide_eq_true hx, Bool.true_and]
    exact Bool.eq_iff_iff.mpr h
  · simp [hx]

def gate (target : ℕ) (_ b : ℕ) := b == target

theorem safe (small : r+4 ≤ 11) (t : Table r) (tags : t.agrees = true)
    (good : valid t.chart k target = true) (leaf : List ℕ → Bool)
    (run : t.run (Table.onSpan r target leaf) = true)
    (ends : ∀ s, leaf s = true → ∀ {n : ℕ} {i j : Point → Fin n},
      LowStarChart.Pattern i j s → ∀ f : FiniteGame.Word n → Four →ₗ[Bit] Bit,
      GraphRelabel.High i j f → VisibleCensus.Listed i j) :
    Spaces.Safe r k (gate target) := by
  intro n i j distinct _ image rank _ b given picked f high
  have eq : b = target := beq_iff_eq.mp picked
  subst b
  simp only [valid, Bool.and_eq_true] at good
  obtain ⟨⟨⟨addresses, slots⟩, empty⟩, unused⟩ := good
  have cover (s : ℕ) (hs : s ∈ starWords target (field (r := r) k)) (e : ℕ) (he : e < 15)
      (hit : s.testBit e = true) (least : s &&& (2^e-1) = 0) : s ∈ t.chart.family e := by
    have ok := List.all_eq_true.mp (List.all_eq_true.mp slots s hs) e (List.mem_range.mpr he)
    simpa only [hit, least, beq_self_eq_true, Bool.and_self, Bool.not_true, Bool.false_or, decide_eq_true_eq] using ok
  obtain ⟨s, stop, ⟨pattern⟩, inside⟩ := reach distinct image rank given t.chart cover _
    (t.sound small tags _ run)
  have rep : Represents r k (mask t.chart.tag s) i j := represented small pattern rank t.chart.tag (by
    intro w hw
    have same := beq_iff_eq.mp (List.all_eq_true.mp addresses w (inside w hw))
    change GradientMask.signBits w = _
    exact (congrArg GradientMask.signBits same.symm).trans (field_read k _))
  have noFull : t.chart.full = none := by simpa using empty
  have noMarks : t.chart.marks = [] := by simpa using unused
  change t.chart.stop (Table.onSpan r target leaf) (mask t.chart.tag s) s = true at stop
  have paid : leaf s = true := by
    simpa [Chart.stop, Chart.bipartite, Chart.scored, fiber_mem image rank rep, noFull, noMarks,
      Table.onSpan, agree rep given] using stop
  exact ends s paid pattern f high

end Levine.GraphCutSpan.Fixed
