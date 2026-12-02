import Levine.GradientPacked

/-! Check a distance lookup table at all 1,024 orientations by comparing
its entries with the sixteen character costs. The resulting upper table
can be translated by the syndromes of all admissible cut signs and
maximized in packed form. -/

namespace Levine.GradientPackedTable

open Anchor
open CutSpace (Point indicator)
open GradientColumn GradientCutIndex GradientMask GradientOrientation GradientPacked QuotientBridge
open SpaceCensus SpaceCensus.Packed Finset
open private key key_read reversed from Levine.CensusOrientation
open private bits_xor from Levine.GradientCutIndex
open private pop_eq_sum from Levine.QuotientCoding
open private less_bit pad_length pad_value from Levine.GradientPacked
open scoped BigOperators

set_option maxRecDepth 8192
set_option exponentiation.threshold 4096

def column (j : Fin 15) : ℕ := match key j with
  | none => 0 | some k => highMask k.val

theorem column_read (j : Fin 15) (z : Fin 1024) :
    (column j).testBit z.val = CensusOrientation.representative z.val j := by
  change _ = reversed z.val j
  rw [key_read z j]
  cases h : key j with
  | none => simp [column,h]
  | some k => simpa only [column, h, code] using high_bit ⟨k.val, by omega⟩ (code z)

private theorem packed_bit (z : Fin 1024) (j : Fin 15) :
    (pack (CensusOrientation.bitRepresentative z)).testBit j.val = CensusOrientation.representative z.val j := by
  simp only [pack, encode_testBit, CensusOrientation.bitRepresentative, numbered.symm_apply_apply]
  exact (by decide : ∀ b : Bool, decide ((if b then (1 : Bit) else 0)≠0) = b) _

def contribution (c h : ℕ) (j : Fin 15) : ℕ :=
  if c.testBit j.val then
    if h.testBit j.val then fullMask ^^^ column j else column j else 0

private theorem contribution_read (c h : ℕ) (j : Fin 15) (z : Fin 1024) :
    (contribution c h j).testBit z.val = (c &&& (pack (CensusOrientation.bitRepresentative z) ^^^ h)).testBit j.val := by
  have f : fullMask.testBit z.val = true := at_fullMask (code z)
  cases hc : c.testBit j.val <;> cases hh : h.testBit j.val <;>
    simp [contribution, hc, hh, Nat.testBit_and, Nat.testBit_xor, f, column_read, packed_bit]

def row (c : ℕ) (r : Fin 16) : Planes :=
  total (List.ofFn fun j : Fin 15 => [contribution c (Quotient.simplexMask r.val) j])

theorem row_value (c : ℕ) (r : Fin 16) (z : Fin 1024) : (value (row c r) (code z) : ℤ) =
    GradientMask.entry c (pack (CensusOrientation.bitRepresentative z)) r := by
  rw [row,total_value,List.map_ofFn,List.sum_ofFn]
  unfold GradientMask.entry Quotient.pop15
  rw [pop_eq_sum, Nat.cast_sum]
  apply sum_congr rfl
  intro j _
  change ((bitVal ((contribution c (Quotient.simplexMask r.val) j).testBit z.val) + 2*0 : ℕ) : ℤ) = _
  rw [contribution_read]
  exact (by decide : ∀ b : Bool, ((bitVal b + 2*0 : ℕ) : ℤ) = indicator b) _

/-- Return true when all 1,024 entries of the first table are bounded
by the corresponding entries of the second table. -/
def leTables (a b : Planes) : Bool :=
  let n := max a.length b.length
  (lessAux (pad b n) (pad a n) 0 &&& nativeMask) == 0

theorem le_at (a b : Planes) (ok : leTables a b=true) (z : Fin 1024) : value a (code z) ≤ value b (code z) := by
  let n := max a.length b.length
  have same : (pad b n).length = (pad a n).length :=
    (pad_length b n (le_max_right ..)).trans (pad_length a n (le_max_left ..)).symm
  have h := congrArg (fun x : ℕ => x.testBit z.val) (beq_iff_eq.mp ok)
  have hz : nativeMask.testBit z.val=true := (Nat.testBit_two_pow_sub_one 1024 z.val).trans (decide_eq_true z.isLt)
  change (lessAux (pad b n) (pad a n) 0 &&& nativeMask).testBit z.val = (0 : ℕ).testBit z.val at h
  simp only [Nat.testBit_and,hz,Bool.and_true,Nat.zero_testBit] at h
  by_contra larger
  have larger' : value (pad b n) (code z) < value (pad a n) (code z) := by simpa only [pad_value] using lt_of_not_ge larger
  have contradiction := (less_bit (pad b n) (pad a n) 0 (code z) same).mpr (Or.inl larger')
  simp only [code,h,Bool.false_eq_true] at contradiction

def verifies (cut : ℕ) (bounds : Planes) : Bool :=
  let rows := List.ofFn (row cut)
  let highest := maxima rows
  rows.all fun d => leTables highest (plus d bounds)

theorem table_bound (c : ℕ) (bounds : Planes) (ok : verifies c bounds=true) (z : Fin 1024) :
    distanceRange c (pack (CensusOrientation.bitRepresentative z)) ≤ (value bounds (code z) : ℤ) := by
  let allRows := List.ofFn (row c)
  have mem (r : Fin 16) : row c r ∈ allRows := List.mem_ofFn.mpr ⟨r,rfl⟩
  let e := GradientMask.entry c (pack (CensusOrientation.bitRepresentative z))
  obtain ⟨a, _, ha⟩ := exists_mem_eq_sup' univ_nonempty e
  obtain ⟨b, _, hb⟩ := exists_mem_eq_inf' univ_nonempty e
  change univ.sup' univ_nonempty e - univ.inf' univ_nonempty e ≤ _
  rw [ha, hb]
  change GradientMask.entry _ _ _ - GradientMask.entry _ _ _ ≤ _
  rw [← row_value, ← row_value]
  have aBound := mem_le_maxima allRows (row c a) (mem a) (code z)
  have bBound := le_at _ _ (List.all_eq_true.mp ok (row c b) (mem b)) z
  rw [plus_value] at bBound
  change value (maxima allRows) (code z) ≤ value (row c b) (code z) + value bounds (code z) at bBound
  omega

def xorIndex (z k : Fin 1024) : Fin 1024 :=
  ⟨z.val ^^^ k.val, Nat.xor_lt_two_pow (n:=10) z.isLt k.isLt⟩

private theorem position_add (z k : Fin 1024) (v : Point) :
    CensusOrientation.bitRepresentative (xorIndex z k) v =
      CensusOrientation.bitRepresentative z v + CensusOrientation.bitRepresentative k v := by
  let j := numbered.symm v
  change (if reversed (xorIndex z k).val j then (1 : Bit) else 0) =
    (if reversed z.val j then 1 else 0) + (if reversed k.val j then 1 else 0)
  rw [key_read (xorIndex z k) j, key_read z j, key_read k j]
  cases hk : key j with
  | none => simp
  | some t =>
    simp only [xorIndex, Nat.testBit_xor]
    exact (by decide : ∀ a b : Bool, (if a != b then (1 : Bit) else 0) =
      (if a then 1 else 0)+(if b then 1 else 0)) _ _

def Equivalent (cut neg : ℕ) (k : Fin 1024) : Prop :=
  ∃ (t : Four) (d : Bit), ∀ v, cutBits cut v = true →
     signBits neg v = CensusOrientation.bitRepresentative k v + phase t d v

theorem translated_range (c n : ℕ) (z k : Fin 1024) (keyOk : Equivalent c n k) :
    distanceRange c (pack (CensusOrientation.bitRepresentative z) ^^^ n) =
      distanceRange c (pack (CensusOrientation.bitRepresentative (xorIndex z k))) := by
  obtain ⟨t,d,h⟩ := keyOk
  apply GradientColumn.same_syndrome _ _ _ t d
  intro v hv
  rw [bits_xor, read_pack, read_pack, h v hv, position_add, add_assoc]

/-- A list of keys needs to cover every normalized compatible pivot
sign once, independently of the orientation. Its packed maximum then
bounds the signed cut for all orientations simultaneously. -/
theorem signed_bound {m : ℕ} (a n : Point → ℕ) (c u : ℕ) (first : Option (Fin m)) (keys : List (Fin 1024))
    (allKeys : ∀ s : Fin (2^m), GradientNative.options a n u s.val first →
      ∃ k ∈ keys, Equivalent c (negativeMask m a n u s.val) k)
    (table : Planes) (correct : verifies c table=true) (z : Fin 1024) :
    GradientNative.signedBound .all a n (pack (CensusOrientation.bitRepresentative z)) c u first ≤
      8*(value (shiftedMaximum table (keys.map code)) (code z) : ℤ) := by
  apply max_le (by positivity)
  apply sup'_le
  intro s _
  split_ifs with opt
  · obtain ⟨k, hk, same⟩ := allKeys s opt
    change 8*distanceRange c _ ≤ _
    rw [translated_range _ _ z k same]
    apply mul_le_mul_of_nonneg_left _ (by decide)
    apply (table_bound c table correct (xorIndex z k)).trans
    exact_mod_cast translated_le table (keys.map code) (List.mem_map_of_mem hk) (code z)
  · positivity

end Levine.GradientPackedTable
