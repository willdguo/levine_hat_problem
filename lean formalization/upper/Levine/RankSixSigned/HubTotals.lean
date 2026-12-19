import Levine.RankSixSigned.HubTurn
import Levine.RankSixSigned.PageKeys

/-! Sum one table per value of the central cut bit. All layouts with
these two hubs use the same pair of tables. Only the translation of
the second table depends on which edges meet the first hub. -/
namespace Levine.RankSixSigned.HubTotals

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus PhysicalCutMasks
open GradientMixture GradientPacked GradientPackedTable SpaceCensus.Packed
open GradientMask (pack signBits read_pack)
open private uniform_spread from Levine.LowSignedUniform
open private pack_word from Levine.SmallCutWords
open private total_members from Levine.PhysicalCutMaskBatch
open private balanced balanced_value from Levine.LowSignedUniformArithmetic
open private pop_eq from Levine.RankSixSigned.PageKeys

set_option maxHeartbeats 600000
set_option maxRecDepth 65536
set_option exponentiation.threshold 4096

abbrev Bank := Cells 6 → LowSigned.Profile

def labelsOK (s : Bank) :=
  (List.finRange 1024).all fun x => (s x).cut == cachedField (r:=6) 251 x

def subtotal (s : Bank) (m : ℕ) (b : Bool) : Planes :=
  balanced 10 (List.ofFn fun x : Cells 6 =>
    if m.testBit x.val && ((s x).cut.testBit 1 == b) then (s x).table else [])

private theorem read_eq (s : Bank) (m : ℕ) (b : Bool) (z : Fin 1024) :
    (value (subtotal s m b) (code z) : ℤ) = ∑ x : Members 6 m,
      if (s x.val).cut.testBit 1 = b then (value (s x.val).table (code z) : ℤ) else 0 := by
  rw [←total_members m (fun x : Cells 6 => if (s x).cut.testBit 1 = b then
    (value (s x).table (code z) : ℤ) else 0)]
  rw [subtotal,balanced_value,List.map_ofFn,List.sum_ofFn,Nat.cast_sum]
  apply Finset.sum_congr rfl
  intro x _
  cases a : m.testBit x.val <;> cases d : (s x).cut.testBit 1 <;> cases b <;>
    simp [switch,a,d,SpaceCensus.Packed.value]

def paid (left right : Planes) (limit a : ℕ) :=
  let moved := right.map (shift (code (GradientSyndrome.key (32767 ^^^ a))))
  passes (plus left moved) limit

private theorem both (s : Bank) (m a : ℕ) (z : Fin 1024)
    (left right : Planes)
    (l : leTables (subtotal s m false) left = true) (r : leTables (subtotal s m true) right = true)
    (ok : paid left right (6 * pop m) a = true) :
    (∑ x : Members 6 m,
      spreadBound (fun _ => 1) (s x.val).cut
        (pack (CensusOrientation.bitRepresentative z) ^^^ turnMask a (s x.val).cut)) ≤
      8 * (6 * (Fintype.card (Members 6 m) : ℤ)) := by
  let k := GradientSyndrome.key (32767 ^^^ a)
  have cap := passes_at _ _ ok z
  rw [plus_value,value_shift,pop_eq] at cap
  change value left (code z) + value right (code (xorIndex z k)) ≤ _ at cap
  have small := (Nat.add_le_add (le_at _ _ l z) (le_at _ _ r (xorIndex z k))).trans cap
  have scaled := Int.ofNat_le.mpr small
  rw [Nat.cast_add,Nat.cast_mul,Nat.cast_ofNat,read_eq,read_eq,←Finset.sum_add_distrib] at scaled
  refine le_trans ?_ (mul_le_mul_of_nonneg_left scaled (by decide : (0:ℤ) ≤ 8))
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro x _
  let q := s x.val
  rw [uniform_spread,translated_range _ _ _ _ (GradientSyndrome.key_equivalent _ _)]
  apply mul_le_mul_of_nonneg_left _ (by decide : (0:ℤ) ≤ 8)
  have key0 : GradientSyndrome.key 0 = 0 := by decide +kernel
  have same : xorIndex z 0 = z := Fin.ext (Nat.xor_zero _)
  cases h : (s x.val).cut.testBit 1
  · simp only [turnMask,h,if_false,key0,same,if_true,Bool.false_eq_true,add_zero]
    exact table_bound _ _ q.checked z
  · simp only [turnMask,h,if_true,Bool.true_eq_false,if_false,zero_add]
    exact table_bound _ _ q.checked (xorIndex z k)

variable {n m : ℕ} {i j : Point → Fin n} {f : Word n → Four →ₗ[Bit] Bit}

theorem not_paid (a : ℕ) (rep : Represents 6 251 m i j)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 6 251))
    (rank : Module.finrank Bit (decode (Archive.basis 6 251)) = 6)
    (high : GraphRelabel.High i j f)
    (touch : ∀ u : Fin 15, touchesHub i j (numbered u)) (star : AtHub i j a)
    (s : Bank) (cuts : labelsOK s = true) (left right : Planes) (limit : ℕ)
    (l : leTables (subtotal s m false) left = true) (r : leTables (subtotal s m true) right = true)
    (size : 6 * pop m = limit) : paid left right limit a ≠ true := by
  intro pass
  rw [←size] at pass
  simp only [labelsOK,List.all_eq_true,beq_iff_eq] at cuts
  have cut (x : Cells 6) : (s x).cut = field 251 x := by
    rw [←cachedField_eq]
    exact cuts x (List.mem_finRange _)
  obtain ⟨z,eq⟩ := hub_turn a touch star
  let w : Weights := fun _ => 1
  let score (c : ℕ) := spreadBound w c
    (pack (CensusOrientation.bitRepresentative z) ^^^ turnMask a c)
  have bound (X : Observations n) :
      signedScore w i j X + signedScore w i j (X + 0) ≤ 2*score (pack (cutMap i j X)) := by
    rw [add_zero,two_mul,eq X _ (read_pack _) w]
  have big := shifted_screen rep chart rank high w ⟨0,by decide⟩ 0
    (fun c => 2*score (pack c)) bound
  have small := both s m a z left right l r pass
  unfold exceeds at big
  have unpacks (x : Cells 6) : pack (signBits (field 251 x)) = field 251 x :=
    pack_word _ (field_small _ _)
  simp only [unpacks,←Finset.mul_sum] at big
  have wt : (∑ u, (w u : ℤ)) = 15 := by norm_num [w,Finset.sum_const]
  rw [wt] at big
  simp only [cut] at small
  unfold score w at big
  linarith only [big,small]

end Levine.RankSixSigned.HubTotals
