import Levine.RankSixSigned.LedgerCases
import Levine.GraphSpanKernelRoots

/-! Transpose the 1,024 cut words. One integer holds one column of
the resulting table. For a fixed free sign mask and character we add
the fifteen weighted columns in binary. A pair of bounds traps all
sixteen character costs, hence also their range. -/
namespace Levine.RankSixSigned.Prices

open Anchor CutSpace QuotientBridge SpaceCensus PhysicalCutMasks
open GradientPacked GradientPackedTable SpaceCensus.Packed
open GraphCutSpan.Kernel (Segment)
open FixedSpaces.Bridge (options)
open private LowSigned.Price.edge_eq from Levine.LowSignedWeights

set_option maxHeartbeats 450000
set_option maxRecDepth 65536
set_option exponentiation.threshold 4096

abbrev Columns := Fin 15 → ℕ

def matchAt (a : Columns) (i : ℕ) :=
  let c := cachedField (r:=6) 251 (Fin.ofNat 1024 i)
  (List.finRange 15).all fun j => (a j).testBit i == c.testBit j.val

def Reads (a : Columns) :=
  ∀ (x : Cells 6) (u : Fin 15), (a u).testBit x.val = (field 251 x).testBit u.val

theorem reads_of_segment {a : Columns} (h : Segment (matchAt a) 0 1024) : Reads a := by
  intro x u
  have row := h x.val (Nat.zero_le _) x.isLt
  have fixed : Fin.ofNat 1024 x.val = x := Fin.ext (Nat.mod_eq_of_lt x.isLt)
  unfold matchAt at row
  rw [fixed,cachedField_eq] at row
  exact beq_iff_eq.mp (List.all_eq_true.mp row u (List.mem_finRange _))

def hit (a : Columns) (z : Fin 64) (y : ℕ) (r : Fin 16) (u : Fin 15) :=
  let sign := if (LowSigned.orientation (key64 z).val).testBit u.val
    then fullMask ^^^ a 1 else 0
  let neg := if (y ^^^ Quotient.simplexMask r.val).testBit u.val
    then fullMask ^^^ sign else sign
  a u &&& neg

private theorem hit_read {a : Columns} (ok : Reads a) (z : Fin 64)
    (y : ℕ) (r : Fin 16) (u : Fin 15) (x : Cells 6) :
    (hit a z y r u).testBit x.val =
      (field 251 x &&& ((pageWord z (field 251 x) ^^^ y) ^^^
        Quotient.simplexMask r.val)).testBit u.val := by
  have all : fullMask.testBit x.val = true := at_fullMask (code x)
  simp only [hit,pageWord,Nat.testBit_and,Nat.testBit_xor,ok x u]
  cases h : (field 251 x).testBit 1 <;>
    cases o : (LowSigned.orientation (key64 z).val).testBit u.val <;>
    cases s : y.testBit u.val <;> cases q : (Quotient.simplexMask r.val).testBit u.val <;>
    simp [h,o,Nat.testBit_xor,all,ok x 1]

def scaled (e m : ℕ) : Planes :=
  match e with
  | 0 => []
  | 1 => [m]
  | 2 => [0,m]
  | 3 => [m,m]
  | _ => [0,0,m]

private theorem scaled_read (e m : ℕ) (small : e ≤ 4) (x : Cells 6) :
    value (scaled e m) (code x) = if m.testBit x.val then e else 0 := by
  have eq : (code x).val = x.val := rfl
  interval_cases e <;> cases b : m.testBit x.val <;>
    norm_num [scaled,SpaceCensus.Packed.value,SpaceCensus.Packed.bitVal,eq,b]

def score (t : Ledger) (a : Columns) (z : Fin 64) (y : ℕ) (r : Fin 16) :=
  GradientPacked.total (List.ofFn fun u : Fin 15 =>
    scaled (LowSigned.field t.price.edgeWeights u) (hit a z y r u))

def reasonable (t : Ledger) :=
  t.price.valid && (List.finRange 15).all fun u => decide (LowSigned.field t.price.edgeWeights u ≤ 4)

variable {a : Columns} {t : Ledger} {z : Fin 64}

private theorem score_read (ok : Reads a) (valid : reasonable t = true)
    (z : Fin 64) (y : ℕ) (r : Fin 16) (x : Cells 6) :
    (value (score t a z y r) (code x) : ℤ) =
      GradientMixture.entry (LowSigned.field t.price.weights) (field 251 x)
        (pageWord z (field 251 x) ^^^ y) r := by
  obtain ⟨price,small⟩ := Bool.and_eq_true_iff.mp valid
  rw [score,GradientPacked.total_value,List.map_ofFn,List.sum_ofFn,Nat.cast_sum]
  unfold GradientMixture.entry GradientMixture.cost
  apply Finset.sum_congr rfl
  intro u _
  have bound := of_decide_eq_true (List.all_eq_true.mp small u (List.mem_finRange _))
  simp only [Function.comp_apply]
  rw [scaled_read _ _ bound,hit_read ok]
  split
  · exact LowSigned.Price.edge_eq t.price price u
  · exact Nat.cast_zero

def test (t : Ledger) (a : Columns) (z : Fin 64) (y : ℕ) (lo hi : Planes) :=
  ((List.finRange 16).all fun r =>
    let points := score t a z y r
    leTables lo points && leTables points hi) &&
  free.all fun u => leTables hi (plus lo (t.bounds u (y.testBit u.val)))

theorem checked (ok : Reads a) (valid : reasonable t = true)
    (pos : 0 < LowSigned.field t.price.weights 0)
    (bounds : ∀ y ∈ options free 0, ∃ lo hi, test t a z y lo hi = true) : t.Checked z := by
  refine ⟨pos, ?_⟩
  intro x y hy u hu
  obtain ⟨lo,hi,pass⟩ := bounds y hy
  obtain ⟨freqs,limit⟩ := Bool.and_eq_true_iff.mp pass
  let f := GradientMixture.entry (LowSigned.field t.price.weights) (field 251 x)
    (pageWord z (field 251 x) ^^^ y)
  have between (r : Fin 16) : (value lo (code x):ℤ) ≤ f r ∧ f r ≤ (value hi (code x):ℤ) := by
    obtain ⟨sl,sh⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp freqs r (List.mem_finRange _))
    unfold f
    rw [←score_read ok valid]
    exact ⟨Int.ofNat_le.mpr (le_at _ _ sl x),Int.ofNat_le.mpr (le_at _ _ sh x)⟩
  have upper := le_at _ _ (List.all_eq_true.mp limit u hu) x
  rw [plus_value] at upper
  obtain ⟨p,_,hp⟩ := Finset.exists_mem_eq_sup' Finset.univ_nonempty f
  obtain ⟨q,_,hq⟩ := Finset.exists_mem_eq_inf' Finset.univ_nonempty f
  change GradientMask.range f ≤ _
  rw [GradientMask.range,hp,hq]
  have h1 := (between p).2
  have h2 := (between q).1
  omega

end Levine.RankSixSigned.Prices
