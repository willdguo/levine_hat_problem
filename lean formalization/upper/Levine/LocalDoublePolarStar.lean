import Levine.LocalDoublePolarLinear
import Levine.LocalDoublePolarAffine

/-! In each group the first position represents the observation
toggling just the designated vertex. Its head is zero off its star.
All other positions use the same affine section. Besides the XOR
of the cuts, relations must cancel the common translation. -/
namespace Levine.LocalDoubleCut.Polar

open Anchor CutSpace QuotientBridge GradientMask GradientCutIndex Finset FiniteGame
open SpaceCensus PhysicalCutMasks MarkedCutTable SpaceCensus.CensusTable
open ChartWalshPrice.Adaptive
open private bits_list bits_zero from Levine.GradientCutIndex
open private combine coefficient literal from Levine.LocalDoublePolar
open private distinct_sum excess_read from Levine.LocalDoublePolarSum
open private contribution testRelation from Levine.LocalDoublePolarLinear
open scoped BigOperators

variable {r k m n s : ℕ} {i j : Point → Fin n} {f : Word n → Four →ₗ[Bit] Bit}

private def shift (t : Fin s) : Bit := if t.val = 0 then 0 else 1

private def lift (B : SectionMap n) (K : Observations n) (cuts : Fin s → ℕ) (t : Fin s) :=
  B (signBits (cuts t)) + shift t • K

private def affineTest (cuts : Fin s → ℕ) (a : Relation) :=
  testRelation cuts a &&
  ((List.ofFn fun t : Fin s => if a.rows.testBit t.val then shift t else 0).sum == 0)

private theorem affine_sum (i : Point → Fin n) (B : SectionMap n) (K : Observations n)
    (cuts : Fin s → ℕ) (rs : List Relation) (ok : rs.all (affineTest cuts) = true) :
    ∑ t, pairing (contribution rs t) (lift B K cuts t ∘ i) = 0 := by
  induction rs with
  | nil => simp [contribution,pairing_zero]
  | cons a rs ih =>
    simp only [List.all_cons,Bool.and_eq_true] at ok
    have first := Bool.and_eq_true_iff.mp ok.1
    have z := beq_iff_eq.mp first.1
    have offset := beq_iff_eq.mp first.2
    rw [List.sum_ofFn] at offset
    have vanish : ∑ t, (if a.rows.testBit t.val then signBits (cuts t) else 0) = 0 := by
      funext v
      have h := congrArg (fun w => signBits w v) z
      simp only [bits_list,List.map_ofFn,List.sum_ofFn,bits_zero,Pi.zero_apply] at h
      rw [Finset.sum_apply]
      refine Eq.trans ?_ h
      apply sum_congr rfl
      intro t _
      cases e : a.rows.testBit t.val <;> simp [e,bits_zero]
    have zero : ∑ t, (if a.rows.testBit t.val then lift B K cuts t else 0) = 0 := by
      have eq (t : Fin s) : (if a.rows.testBit t.val then lift B K cuts t else 0) =
          B (if a.rows.testBit t.val then signBits (cuts t) else 0) +
          (if a.rows.testBit t.val then shift t else 0) • K := by
        by_cases test : a.rows.testBit t.val = true <;> simp [lift,test]
      simp only [eq,sum_add_distrib,←map_sum,←Finset.sum_smul,vanish,offset,map_zero,
        zero_smul,add_zero]
    simp only [contribution,add_pairing,sum_add_distrib,ih ok.2,add_zero]
    have step (t : Fin s) : pairing (if a.rows.testBit t.val then a.edges else 0)
        (lift B K cuts t ∘ i) =
        pairing a.edges ((if a.rows.testBit t.val then lift B K cuts t else 0) ∘ i) := by
      by_cases test : a.rows.testBit t.val = true <;> simp [bits_zero,pairing,test]
    simp_rw [step]
    simp only [pairing,Function.comp_apply]
    rw [sum_comm]
    apply sum_eq_zero
    intro v _
    simp only [←Finset.mul_sum,←Finset.sum_apply,zero,Pi.zero_apply,mul_zero]

private def starValid (k m : ℕ) (x : Cells r) (w : LinearGroup r) :=
  let g := w.data
  let cuts := cachedField k ∘ g.address
  (w.relations.all (affineTest cuts) &&
    conflict cuts (dual r k m) (fun a => g.target a ^^^ contribution w.relations a)
      g.equations) &&
  (List.finRange g.size).all fun z =>
    let y := g.address z
    m.testBit y.val &&
      (if z.val = 0 then y == x && ((g.target z &&& cachedField k x) == 0)
       else (g.target z == 0) ||
         (g.support.testBit y.val && forces (cachedField k y) (g.target z) g.loss))

def starPaid (k m : ℕ) (x : Cells r) (ws : List (LinearGroup r)) :=
  ws.all (starValid k m x) && distinct (ws.map LinearGroup.data) 0 &&
  decide (excess r k m ≤ (((ws.map LinearGroup.data).map Group.loss).sum : ℤ))

private theorem affine_odd (i j : Point → Fin n) (B : SectionMap n) (K : Observations n) (cuts : Fin s → ℕ)
    {dual : ℕ → Bool} (sound : ∀ h, dual h = true → Cycle i j h)
    (hc : ∀ a, signBits (cuts a) = cutMap i j (lift B K cuts a))
    {targets : Fin s → ℕ} {es : List (Equation s)} {rs : List Relation}
    (ok : rs.all (affineTest cuts) = true)
    (checked : conflict cuts dual (fun a => targets a ^^^ contribution rs a) es = true) :
    ∃ a, pairing (targets a) (lift B K cuts a ∘ i) ≠ 0 := by
  simp only [conflict, Bool.and_eq_true, beq_iff_eq] at checked
  have h := combine i j cuts (fun a => lift B K cuts a) hc es
    (fun e he => sound _ (List.all_eq_true.mp checked.1.1 e he))
  have eq (a : Fin s) : coefficient cuts es a = targets a ^^^ contribution rs a :=
    beq_iff_eq.mp (List.all_eq_true.mp checked.2 a (List.mem_finRange a))
  by_contra! none
  simp only [eq,add_pairing,none,zero_add,affine_sum i B K cuts rs ok,checked.1.2] at h
  exact zero_ne_one h

private theorem outside (nonloop : ∀ v, i v ≠ j v) (a : Fin n)
    {D c : ℕ} (eq : signBits c = cutMap i j (Pi.single a 1)) (h : D &&& c = 0) :
    pairing D ((Pi.single a (1 : Bit)) ∘ i) = 0 := by
  apply sum_eq_zero
  intro v _
  by_cases e : i v = a
  · have ne : j v ≠ a := by rw [← e]; exact Ne.symm (nonloop v)
    have bit : signBits c v = 1 := by
      rw [eq]
      change (Pi.single a 1 : Observations n) (i v) +
        (Pi.single a 1 : Observations n) (j v) = (1 : Bit)
      rw [e,Pi.single_eq_same,Pi.single_eq_of_ne ne,add_zero]
    have cd : cutBits c v = true := by
      by_contra neg
      simp [signBits,neg] at bit
    have hd := congrArg (fun z : ℕ => cutBits z v) h
    change (D &&& c).testBit (numbered.symm v).val = (0 : ℕ).testBit _ at hd
    rw [Nat.testBit_and,show c.testBit (numbered.symm v).val = true from cd,
      Bool.and_true,Nat.zero_testBit] at hd
    simp [signBits,cutBits,hd]
  · simp only [Function.comp_apply, Pi.single_eq_of_ne e, mul_zero]

set_option maxHeartbeats 1300000 in
theorem starRejects (patterns : Patterns r) (all : Holds verifiedTest 0 32768)
    (rep : Represents r k m i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k)) = r)
    (x : Cells r) (ws : List (LinearGroup r)) (ok : starPaid k m x ws = true)
    (high : GraphRelabel.High i j f) (nonloop : ∀ v, i v ≠ j v) (a : Fin n)
    (eq : signBits (cachedField k x) = cutMap i j (Pi.single a 1))
    (nz : cutMap i j (Pi.single a 1) ≠ 0) : False := by
  obtain ⟨B,K,special,kern,cuts,large⟩ := affine_pairs rep chart rank high _ nz
  let T (x : Cells r) := B (signBits (cachedField k x)) + K
  let gs := ws.map LinearGroup.data
  let slack (x : Members r m) := 2*(peak (cachedField k x.val) : ℤ) - paired i j f (T x.val)
  have small (x : Cells r) : cachedField k x < 32768 := by
    rw [cachedField_eq]
    exact field_small _ _
  have chosen (z : Cells r) (hz : m.testBit z.val = true) :
      signBits (cachedField k z) = cutMap i j (T z) := by
    simp only [T,map_add,kern,add_zero]
    exact cuts _ hz
  have pos (x : Members r m) : 0 ≤ slack x :=
    sub_nonneg.mpr (peak_bound i j f all (small _) _ (chosen x.val x.property))
  simp only [starPaid,Bool.and_eq_true,decide_eq_true_eq] at ok
  have each (g : Group r) (hg : g ∈ gs) :
      ∃ x : Members r m, g.support.testBit x.val.val = true ∧ 2*(g.loss : ℤ) ≤ slack x := by
    obtain ⟨w,hw,rfl⟩ := List.mem_map.mp hg
    have test := List.all_eq_true.mp ok.1.1 w hw
    simp only [starValid,Bool.and_eq_true] at test
    let g := w.data
    have row (z : Fin g.size) := Bool.and_eq_true_iff.mp
      (List.all_eq_true.mp test.2 z (List.mem_finRange z))
    have read (z : Fin g.size) : signBits ((cachedField k ∘ g.address) z) =
        cutMap i j (lift B K (cachedField k ∘ g.address) z) := by
      simp only [lift,Function.comp_apply,map_add,map_smul,kern,smul_zero,add_zero]
      exact cuts _ (row z).1
    obtain ⟨z,bad⟩ := affine_odd i j B K (cachedField k ∘ g.address)
      (cycle_of_dual patterns rep chart rank) read test.1.1 test.1.2
    have critical := (row z).2
    by_cases specialRow : z.val = 0
    · simp only [specialRow,if_true,Bool.and_eq_true,beq_iff_eq] at critical
      have addr : g.address z = x := critical.1
      have target : g.target z &&& cachedField k x = 0 := critical.2
      have liftEq : lift B K (cachedField k ∘ g.address) z = (Pi.single a 1 : Observations n) := by
        rw [lift,shift,if_pos specialRow,zero_smul,add_zero,Function.comp_apply,addr,eq,special]
      rw [liftEq] at bad
      exact (bad (outside (D:=g.target z) nonloop a eq target)).elim
    simp only [specialRow,if_false,Bool.or_eq_true,Bool.and_eq_true,beq_iff_eq] at critical
    rcases critical with zero | full
    · exact (bad (by rw [zero,pairing_zero])).elim
    refine ⟨⟨g.address z,(row z).1⟩,full.1,?_⟩
    apply le_sub_iff_add_le.mpr
    rw [add_comm]
    apply signed_loss i j f all (small _) _ (chosen _ (row z).1) full.2
    simpa only [lift,shift,specialRow,if_false,one_smul,Function.comp_apply,T] using bad
  have cost := distinct_sum slack pos gs each 0 ok.1.2
  simp only [Nat.zero_testBit,Bool.false_eq_true,if_false,slack,
    sum_sub_distrib,←Finset.mul_sum] at cost
  have excessPaid := ok.2
  rw [excess_read] at excessPaid
  dsimp only [T,gs] at cost
  linarith only [cost,excessPaid,large]

end Levine.LocalDoubleCut.Polar
