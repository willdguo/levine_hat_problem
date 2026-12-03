import Levine.SmallCutCheck
import Levine.SmallCutWords
import Levine.SmallCutWeight

/-! A list of short cuts gives two bounds. In the full space every cut
on the list contributes its weight. In codimension one the cuts on
which the separating functional vanishes contribute. Binary masks test
all possible values of that functional on the generators at once. -/
namespace Levine.SmallCutBound

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus RankSeven GradientMask SmallCutWords Finset
open SpaceCensus.Packed
open scoped Classical BigOperators
set_option maxHeartbeats 1600000

private theorem mask_eq (x : Code) : characterMask x = BitScores.mask (vector x) := by
  unfold characterMask BitScores.mask
  congr 1
  apply congrArg List.ofFn
  funext j
  cases e : x.val.testBit j.val <;> simp [vector,QuotientRankOne.unpack,e]

private theorem single (l : Module.Dual Bit (Point → Bit)) (b : Basis) (x : Code) :
    value [fullMask ^^^ characterMask x] (encoded (color l b)) =
      if l (signBits (word b x)) = 0 then 1 else 0 := by
  rw [mask_eq]
  change bitVal ((fullMask ^^^ BitScores.mask (vector x)).testBit _) + 2*0 = _
  rw [Nat.testBit_xor,at_fullMask,character_word]
  by_cases h : l (signBits (word b x)) = 0 <;> simp [h,bitVal]

private theorem table_value (l : Module.Dual Bit (Point → Bit)) (b : Basis) (xs : List Code) :
    value (tables b xs) (encoded (color l b)) =
      (xs.map (fun x => if l (signBits (word b x)) = 0 then votes b x else 0)).sum := by
  unfold tables
  rw [GradientPacked.total_value]
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.flatMap_cons,List.map_append,List.sum_append,List.map_cons,List.sum_cons,
      List.map_replicate,List.sum_replicate,single,ih]
    split <;> simp

private theorem sum_if_mem {I : Type*} [Fintype I] (S : Submodule Bit (Point → Bit))
    (c : I → Point → Bit) (w : I → ℤ) (inj : Function.Injective c)
    (each : ∀ i, w i ≤ if c i ∈ S then penalty (bits (c i)) else 0) :
    ∑ i, w i ≤ ∑ y:S, penalty (bits y.val) := by
  classical
  let g := fun x : Point → Bit => if x ∈ S then penalty (bits x) else 0
  have lo := sum_le_sum (s:=(univ : Finset I)) (fun i _ => each i)
  have h := sum_le_sum_of_subset_of_nonneg (f:=g) (subset_univ (univ.image c))
    (fun x _ _ => by dsimp only [g]; split; exact penalty_nonneg _; exact le_refl _)
  rw [sum_image (fun _ _ _ _ e => inj e)] at h
  have equal : (∑ y, g y) = ∑ y:S, penalty (bits y.val) := by
    let A := univ.filter (fun x : Point → Bit => x ∈ S)
    rw [← sum_subtype A (fun x => by simp [A]) (fun x => penalty (bits x))]
    exact (sum_filter (s:=univ) (fun x : Point → Bit => x∈S) (fun x => penalty (bits x))).symm
  exact lo.trans (h.trans_eq equal)

private theorem budget (S : Submodule Bit (Point → Bit)) (b : Basis) (xs : List Code)
    (l : Module.Dual Bit (Point → Bit)) (occurs : ∀ x ∈ xs, l (signBits (word b x)) = 0 → signBits (word b x) ∈ S)
    (nd : (xs.map (word b)).Nodup) (small : ∀ x ∈ xs, word b x < 32768) :
    2 * (((xs.map (fun x => if l (signBits (word b x))=0 then votes b x else 0)).sum : ℕ) : ℤ) ≤
      ∑ y:S, penalty (bits y.val) := by
  let c (i : Fin xs.length) := signBits (word b (xs.get i))
  have masks : (List.ofFn fun i : Fin xs.length => word b (xs.get i)).Nodup := by
    exact (List.ofFn_getElem_eq_map xs (word b)).symm ▸ nd
  have inject : Function.Injective c := by
    intro i j eq
    have he := word_injective (small _ (xs.get_mem i)) (small _ (xs.get_mem j)) eq
    exact (List.nodup_ofFn.mp masks) he
  let pay (i : Fin xs.length) : ℕ := if l (c i)=0 then votes b (xs.get i) else 0
  have h := sum_if_mem S c (fun i => 2 * (pay i : ℤ)) inject (by
    intro i
    by_cases hz : l (c i) = 0
    · rw [if_pos (occurs _ (xs.get_mem i) hz)]
      simpa only [pay,hz,if_true,votes,c] using SmallCutWeight.sound (word b (xs.get i)) (small _ (xs.get_mem i))
    · simp only [pay, hz, if_false, Nat.cast_zero, mul_zero]
      split; exact penalty_nonneg _; exact le_refl _)
  have eq : (xs.map (fun x => if l (signBits (word b x))=0 then votes b x else 0)).sum =
      ∑ i, pay i := by
    rw [← List.sum_ofFn]
    change _ = (List.ofFn (fun i : Fin xs.length =>
      (fun x => if l (signBits (word b x))=0 then votes b x else 0) (xs.get i))).sum
    exact congrArg List.sum (List.ofFn_getElem_eq_map xs (fun x => if l (signBits (word b x))=0 then votes b x else 0)).symm
  rw [eq,Nat.cast_sum,mul_sum]
  exact h

private theorem transfer {A : Type*} (f : A → ℤ) (a b : Fintype A) (bound : ℤ)
    (h : bound ≤ ∑ x∈@univ A a, f x) : bound ≤ ∑ x∈@univ A b, f x := by
  cases Subsingleton.elim a b
  exact h

theorem sound {n r k : ℕ} (i j : Point → Fin n)
    (im : LinearMap.range (projected i j) = decode (Archive.basis r k))
    (xs : List Code) (half full : ℕ) (ok : test (Archive.basis r k) xs half full = true)
    (large : r+3 ≤ Module.finrank Bit (LinearMap.range (cutMap i j))) :
    let S := LinearMap.range (cutMap i j)
    (2*(half:ℤ) ≤ ∑ y:S, penalty (bits y.val)) ∧
    (Module.finrank Bit S = r+4 → 2*(full:ℤ) ≤ ∑ y:S, penalty (bits y.val)) := by
  let b := Archive.basis r k
  obtain ⟨h,ltAll⟩ := Bool.and_eq_true_iff.mp ok
  obtain ⟨h,allSum⟩ := Bool.and_eq_true_iff.mp h
  obtain ⟨nd,sm⟩ := Bool.and_eq_true_iff.mp h
  have distinct : (xs.map (word b)).Nodup := of_decide_eq_true nd
  have small (x) (hx : x∈xs) : word b x < 32768 :=
    of_decide_eq_true (List.all_eq_true.mp sm _ (List.mem_map_of_mem hx))
  constructor
  · obtain ⟨l,sep⟩ := CutHyperplane.physical i j im large
    have cap : half ≤ value (tables b xs) (encoded (color l b)) := by
      by_contra! bad
      have yes := (below_spec _ _ _).mpr bad
      rw [beq_iff_eq.mp ltAll] at yes
      simp at yes
    rw [table_value] at cap
    have real := budget _ b xs l (fun x _ => sep _ (projected_mem b x)) distinct small
    exact transfer (fun y : LinearMap.range (cutMap i j) => penalty (bits y.val)) _ _ _
      ((mul_le_mul_of_nonneg_left (Int.ofNat_le.mpr cap) (by decide : (0:ℤ)≤2)).trans real)
  · intro all
    have real := budget _ b xs 0 (fun x _ _ => FullCutMass.full_space i j im all _ (projected_mem b x)) distinct small
    simp only [LinearMap.zero_apply,if_true] at real
    have hsum : full ≤ (xs.map (votes b)).sum := of_decide_eq_true allSum
    exact transfer (fun y : LinearMap.range (cutMap i j) => penalty (bits y.val)) _ _ _
      ((mul_le_mul_of_nonneg_left (Int.ofNat_le.mpr hsum) (by decide : (0:ℤ)≤2)).trans real)

end Levine.SmallCutBound
