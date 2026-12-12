import Levine.PhysicalMinorPacked

/-! For a four-row minor each of the fifteen columns has one of sixteen
binary types. Intersect four bit masks to find all occurrences of a type.
Each type rules out a fixed subset of the 25 allowed column lists. -/
namespace Levine.PhysicalMinorReceipt.Witness

open Anchor PhysicalCutMasks GraphicMinor GraphicMinor.Codes
set_option maxHeartbeats 1200000
set_option maxRecDepth 8192

private def bans (x : Fin 16) :=
  (0xfff81f81fcf0cf0e19e198d54d54a9aa84ad49248000000ea8ea8d1d5029e86188000000ccc3300000000000000000000 >>> (25*x.val)) &&& 33554431

private theorem bans_correct : ∀ (j : Fin 25) (x : Fin 16),
    (bans x).testBit j.val = true → Forbidden.roster[j.val]!.testBit x.val = false := by
  decide +kernel

private def rowSet (rows : Fin 4 → ℕ) (x : Fin 16) : List (Fin 4) → ℕ
  | [] => 2^15-1
  | t::ts => (if x.val.testBit t.val then rows t else (2^15-1) ^^^ rows t) &&& rowSet rows x ts

private theorem agrees (rows : Fin 4 → ℕ) (x : Fin 16) (ts : List (Fin 4)) (j : ℕ)
    (hit : (rowSet rows x ts).testBit j = true) :
    j < 15 ∧ ∀ t ∈ ts, (rows t).testBit j = x.val.testBit t.val := by
  induction ts with
  | nil => simpa only [rowSet,Nat.testBit_two_pow_sub_one,decide_eq_true_eq,
      List.not_mem_nil,IsEmpty.forall_iff,forall_const,and_true] using hit
  | cons t ts ih =>
    rw [rowSet,Nat.testBit_and,Bool.and_eq_true] at hit
    obtain ⟨hj,rest⟩ := ih hit.2
    refine ⟨hj,?_⟩
    intro a ha
    rcases List.mem_cons.mp ha with rfl | later
    · have h := hit.1
      have mask : Nat.testBit 32767 j = true :=
        (Nat.testBit_two_pow_sub_one 15 j).trans (decide_eq_true hj)
      cases hbit : x.val.testBit a.val <;> cases hb : (rows a).testBit j <;>
        simp [hbit,hb,Nat.testBit_xor,mask] at h ⊢
    · exact rest a later

private theorem occurs {r : ℕ} (w : Witness r) (f : Cells r → ℕ) (x : Fin 16)
    (yes : rowSet (f ∘ w.rows) x (List.finRange 4) ≠ 0) :
    ∃ v, w.column f v = x := by
  obtain ⟨j,hj⟩ : ∃ j, (rowSet (f ∘ w.rows) x (List.finRange 4)).testBit j = true := by
    by_contra! h
    apply yes
    exact Nat.eq_of_testBit_eq fun j => by simpa using h j
  obtain ⟨lt,eq⟩ := agrees _ _ _ _ hj
  refine ⟨⟨j,lt⟩,vector_injective ?_⟩
  rw [column,vector_word]
  funext t
  have bit : (f (w.rows t)).testBit j = x.val.testBit t.val := eq t (List.mem_finRange _)
  simp only [vector,bit]

private def conflicts (rows : Fin 4 → ℕ) : List (Fin 16) → ℕ
  | [] => 0
  | x::xs =>
    let others := conflicts rows xs
    if rowSet rows x (List.finRange 4) == 0 then others else bans x ||| others

private theorem conflict {r : ℕ} (w : Witness r) (f : Cells r → ℕ)
    (xs : List (Fin 16)) (j : Fin 25)
    (h : (conflicts (f ∘ w.rows) xs).testBit j.val = true) :
    ∃ v, Forbidden.roster[j.val]!.testBit (w.column f v).val = false := by
  induction xs with
  | nil => simp [conflicts] at h
  | cons x xs ih =>
    simp only [conflicts] at h
    split at h
    · exact ih h
    · rename_i yes
      rw [Nat.testBit_or,Bool.or_eq_true] at h
      rcases h with old | later
      · obtain ⟨v,hv⟩ := occurs w f x (fun zero => yes (beq_iff_eq.mpr zero))
        exact ⟨v, by rw [hv]; exact bans_correct j x old⟩
      · exact ih later

def quick {r : ℕ} (w : Witness r) (f : Cells r → ℕ) (cols : Fin 15 → ℕ) (m : ℕ) :=
  decide (∀ t, m.testBit (w.rows t).val = true) &&
  decide (∀ t a, (f (w.rows t)).testBit (w.piv a).val = decide (w.selected t=a)) &&
  ((m &&& touches cols (List.ofFn w.piv)) == m) && (f 0 == 0) &&
  (conflicts (f ∘ w.rows) [3,5,6,7,9,10,11,12,13,14,15] == 33554431)

theorem packedTest_of_quick {r : ℕ} (w : Witness r) (f : Cells r → ℕ)
    (cols : Fin 15 → ℕ) (m : ℕ) (ok : w.quick f cols m = true) :
    w.packedTest f cols m = true := by
  obtain ⟨h,all⟩ := Bool.and_eq_true_iff.mp ok
  refine Bool.and_eq_true_iff.mpr ⟨h, List.all_eq_true.mpr ?_⟩
  intro M hm
  obtain ⟨t,ht,rfl⟩ := List.mem_iff_getElem.mp hm
  let j : Fin 25 := ⟨t,ht⟩
  have hit : (conflicts (f ∘ w.rows) [3,5,6,7,9,10,11,12,13,14,15]).testBit j.val = true := by
    rw [beq_iff_eq.mp all]
    exact (Nat.testBit_two_pow_sub_one 25 j.val).trans (decide_eq_true j.isLt)
  obtain ⟨v,hv⟩ := conflict w f _ j hit
  change Forbidden.roster[t]!.testBit _ = _ at hv
  simp only [getElem!_pos Forbidden.roster t ht] at hv
  exact List.any_eq_true.mpr ⟨v,List.mem_finRange _,by simp [hv]⟩

end Levine.PhysicalMinorReceipt.Witness
