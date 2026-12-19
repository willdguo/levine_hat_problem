import Levine.RankSixSigned.PageTotals
import Levine.ChartFieldCached

/-! The orientation calculation for a fixed cut mask gives a short
list of pairs of keys. This checker accepts a pair outside the list
only when its signed width is at most six per cut. -/
namespace Levine.RankSixSigned

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus PhysicalCutMasks
open GradientPacked GradientPackedTable SpaceCensus.Packed
open private total_members from Levine.PhysicalCutMaskBatch
open scoped BigOperators

set_option maxHeartbeats 240000
set_option maxRecDepth 65536
set_option exponentiation.threshold 4096

def survives (a b : Fin 64) : Bool :=
  b == 0 && (a == 0 || a == 10 || a == 48 || a == 58)

def countBits (r m : ℕ) : ℕ :=
  (List.ofFn fun x : Cells r => if m.testBit x.val then 1 else 0).sum

private theorem countBits_eq (r m : ℕ) : countBits r m = Fintype.card (Members r m) := by
  have eq := total_members m (fun _ : Cells r => (1:ℤ))
  simp only [PhysicalCutMasks.total, one_mul, Finset.sum_const, Finset.card_univ,
    nsmul_eq_mul, mul_one] at eq
  apply Int.ofNat_inj.mp
  rw [countBits,List.sum_ofFn,Nat.cast_sum,←eq]
  apply Finset.sum_congr rfl
  intro x _
  cases h : m.testBit x.val <;> simp [switch,h]

def pop := countBits 6

private theorem pop_eq (m : ℕ) : pop m = Fintype.card (Members 6 m) := countBits_eq 6 m

def labels (s : Sheets) :=
  (List.finRange 1024).all fun x => (s x).profile.cut == cachedField (r:=6) 251 x

def testTotals (p q : Fin 64 → ℕ) (limit : ℕ) :=
  let totals (f : Fin 64 → ℕ) := (List.finRange 64).map (fun z => (z,f z))
  let right := totals q
  (totals p).all fun a =>
    right.all fun b => survives a.1 b.1 || decide (a.2 + b.2 ≤ limit)

def keyCheck (s : Sheets) (m : ℕ) :=
  testTotals (readSum s m false) (readSum s m true) (6 * pop m)

theorem checked_pair (p q : Fin 64 → ℕ) (limit : ℕ)
    (ok : testTotals p q limit = true) (a b : Fin 64) (large : limit < p a + q b) :
    survives a b = true := by
  have mem (f : Fin 64 → ℕ) (z : Fin 64) : (z,f z) ∈
      (List.finRange 64).map (fun w => (w,f w)) :=
    List.mem_map.mpr ⟨z,List.mem_finRange _,rfl⟩
  simp only [testTotals,List.all_eq_true] at ok
  have h : (survives a b || decide (p a + q b ≤ limit)) = true :=
    ok _ (mem p a) _ (mem q b)
  rw [decide_eq_false (not_le.mpr large),Bool.or_false] at h
  exact h

theorem keys_of_check {m n : ℕ} {i j : Point → Fin n} {f : Word n → Four →ₗ[Bit] Bit}
    (model : PageModel i j) (rep : Represents 6 251 m i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 6 251))
    (rank : Module.finrank Bit (decode (Archive.basis 6 251)) = 6)
    (high : GraphRelabel.High i j f)
    (s : Sheets) (cuts : labels s = true) (ok : keyCheck s m = true) :
    survives (model.row 0) (model.row 1) = true := by
  simp only [labels,List.all_eq_true,beq_iff_eq] at cuts
  have same (x : Cells 6) : (s x).profile.cut = field 251 x := by
    rw [←cachedField_eq]
    exact cuts x (List.mem_finRange _)
  have large := high_totals model rep chart rank high s same
  rw [←pop_eq] at large
  exact checked_pair (readSum s m false) (readSum s m true) (6 * pop m)
    ok (model.row 0) (model.row 1) large

end Levine.RankSixSigned
