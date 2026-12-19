import Levine.LocalDoublePolarSum
import Levine.LocalDoublePolarSection

/-! In a linear section, every binary relation between cut rows is
also a relation between the lifted observations. These extra equations
can be added to the endpoint product identities before pricing a
disjoint family of conflicts. -/
namespace Levine.LocalDoubleCut.Polar

open Anchor CutSpace QuotientBridge GradientMask GradientCutIndex Finset FiniteGame
open SpaceCensus PhysicalCutMasks MarkedCutTable SpaceCensus.CensusTable
open ChartWalshPrice.Adaptive
open private bits_list bits_zero from Levine.GradientCutIndex
open private combine coefficient literal from Levine.LocalDoublePolar
open private distinct_sum excess_read from Levine.LocalDoublePolarSum
open scoped BigOperators

structure Relation where
  rows : ℕ
  edges : ℕ

structure LinearGroup (r : ℕ) where
  data : Group r
  relations : List Relation

variable {r k m n s : ℕ} {i j : Point → Fin n} {f : Word n → Four →ₗ[Bit] Bit}

private def testRelation (cuts : Fin s → ℕ) (a : Relation) : Bool :=
  xorList (List.ofFn fun t => if a.rows.testBit t.val then cuts t else 0) == 0

private def contribution : List Relation → Fin s → ℕ
  | [], _ => 0
  | a::as, t => (if a.rows.testBit t.val then a.edges else 0) ^^^ contribution as t

private theorem relation_sum (i : Point → Fin n) (B : SectionMap n) (cuts : Fin s → ℕ)
    (rs : List Relation) (ok : rs.all (testRelation cuts) = true) :
    ∑ t, pairing (contribution rs t) (B (signBits (cuts t)) ∘ i) = 0 := by
  induction rs with
  | nil => simp [contribution,pairing_zero]
  | cons a rs ih =>
    simp only [List.all_cons,Bool.and_eq_true] at ok
    have z := beq_iff_eq.mp ok.1
    have vanish : ∑ t, (if a.rows.testBit t.val then signBits (cuts t) else 0) = 0 := by
      funext v
      have h := congrArg (fun w => signBits w v) z
      simp only [bits_list,List.map_ofFn,List.sum_ofFn,bits_zero,Pi.zero_apply] at h
      rw [Finset.sum_apply]
      refine Eq.trans ?_ h
      apply sum_congr rfl
      intro t _
      cases e : a.rows.testBit t.val <;> simp [e,bits_zero]
    simp only [contribution,add_pairing,sum_add_distrib,ih ok.2,add_zero]
    have step (t : Fin s) : pairing (if a.rows.testBit t.val then a.edges else 0)
        (B (signBits (cuts t)) ∘ i) =
        pairing a.edges (B (if a.rows.testBit t.val then signBits (cuts t) else 0) ∘ i) := by
      cases e : a.rows.testBit t.val <;> simp [bits_zero,pairing]
    simp_rw [step]
    simp only [pairing,Function.comp_apply]
    rw [sum_comm]
    apply sum_eq_zero
    intro v _
    simp only [←Finset.mul_sum,←Finset.sum_apply,←map_sum,vanish,map_zero,Pi.zero_apply,mul_zero]

def linearValid (k m : ℕ) (w : LinearGroup r) :=
  let g := w.data
  let cuts := cachedField k ∘ g.address
  (w.relations.all (testRelation cuts) &&
    conflict cuts (dual r k m) (fun a => g.target a ^^^ contribution w.relations a)
      g.equations) &&
  (List.finRange g.size).all fun z =>
    let x := g.address z
    m.testBit x.val && ((g.target z == 0) ||
      (g.support.testBit x.val && forces (cachedField k x) (g.target z) g.loss))

def linearPaid (k m : ℕ) (gs : List (LinearGroup r)) :=
  gs.all (linearValid k m) && distinct (gs.map LinearGroup.data) 0 &&
  decide (excess r k m ≤ (((gs.map LinearGroup.data).map Group.loss).sum : ℤ))

private theorem linear_odd (i j : Point → Fin n) (B : SectionMap n) (cuts : Fin s → ℕ)
    {dual : ℕ → Bool} (sound : ∀ h, dual h = true → Cycle i j h)
    (hc : ∀ a, signBits (cuts a) = cutMap i j (B (signBits (cuts a))))
    {targets : Fin s → ℕ} {es : List (Equation s)} {rs : List Relation}
    (ok : rs.all (testRelation cuts) = true)
    (checked : conflict cuts dual (fun a => targets a ^^^ contribution rs a) es = true) :
    ∃ a, pairing (targets a) (B (signBits (cuts a)) ∘ i) ≠ 0 := by
  simp only [conflict, Bool.and_eq_true, beq_iff_eq] at checked
  have h := combine i j cuts (fun a => B (signBits (cuts a))) hc es
    (fun e he => sound _ (List.all_eq_true.mp checked.1.1 e he))
  have eq (a : Fin s) : coefficient cuts es a = targets a ^^^ contribution rs a :=
    beq_iff_eq.mp (List.all_eq_true.mp checked.2 a (List.mem_finRange a))
  by_contra! none
  simp only [eq,add_pairing,none,zero_add,relation_sum i B cuts rs ok,checked.1.2] at h
  exact zero_ne_one h

set_option maxHeartbeats 1000000 in
theorem linearRejects (patterns : Patterns r) (all : Holds verifiedTest 0 32768)
    (rep : Represents r k m i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (ws : List (LinearGroup r)) (ok : linearPaid k m ws = true) (high : GraphRelabel.High i j f) : False := by
  obtain ⟨B,cuts,large⟩ := linear_pairs rep chart rank high
  let T (x : Cells r) := B (signBits (cachedField k x))
  let gs := ws.map LinearGroup.data
  let slack (x : Members r m) := 2*(peak (cachedField k x.val) : ℤ) - paired i j f (T x.val)
  have small (x : Cells r) : cachedField k x < 32768 := by
    rw [cachedField_eq]
    exact field_small _ _
  have pos (x : Members r m) : 0 ≤ slack x :=
    sub_nonneg.mpr (peak_bound i j f all (small _) _ (cuts x.val x.property))
  simp only [linearPaid,Bool.and_eq_true,decide_eq_true_eq] at ok
  have each (g : Group r) (hg : g ∈ gs) :
      ∃ x : Members r m, g.support.testBit x.val.val = true ∧ 2*(g.loss : ℤ) ≤ slack x := by
    obtain ⟨w,hw,rfl⟩ := List.mem_map.mp hg
    have test := List.all_eq_true.mp ok.1.1 w hw
    simp only [linearValid,Bool.and_eq_true] at test
    let g := w.data
    have row (z : Fin g.size) := Bool.and_eq_true_iff.mp
      (List.all_eq_true.mp test.2 z (List.mem_finRange z))
    obtain ⟨z,bad⟩ := linear_odd i j B (cachedField k ∘ g.address)
      (cycle_of_dual patterns rep chart rank)
      (fun z => cuts _ (row z).1) test.1.1 test.1.2
    have critical := (row z).2
    simp only [Bool.or_eq_true,Bool.and_eq_true,beq_iff_eq] at critical
    rcases critical with zero | full
    · exact (bad (by rw [zero,pairing_zero])).elim
    refine ⟨⟨g.address z,(row z).1⟩,full.1,?_⟩
    apply le_sub_iff_add_le.mpr
    rw [add_comm]
    exact signed_loss i j f all (small _) _ (cuts _ (row z).1) full.2 bad
  have cost := distinct_sum slack pos gs each 0 ok.1.2
  simp only [Nat.zero_testBit,Bool.false_eq_true,if_false,slack,
    sum_sub_distrib,←Finset.mul_sum] at cost
  have excessPaid := ok.2
  rw [excess_read] at excessPaid
  dsimp only [T,gs] at cost
  linarith only [cost,excessPaid,large]

end Levine.LocalDoubleCut.Polar
