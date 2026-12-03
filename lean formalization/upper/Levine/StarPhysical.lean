import Levine.GraphRankOneSearch
import Levine.GraphReduction
import Levine.QuotientCoding

/-! Number the actual incident hats in an order accepted by a complete
star search. The argument works in every quotient dimension. -/

namespace Levine.StarSearch

open Anchor CutSpace QuotientBridge GraphReduction Finset
open scoped BigOperators Classical

private theorem count_list {A : Type*} (xs : List A) (tag : A → ℕ) (v : ℕ) :
    count (xs.map tag) v = (xs.filter (fun k ↦ (tag k).testBit v)).length := by
  induction xs with
  | nil => simp [count]
  | cons k xs ih =>
    change bit (tag k) v + count (xs.map tag) v = _
    cases h : (tag k).testBit v <;> simp [h,bit,ih,Nat.add_comm]

private theorem restore_labels {A B : Type*} (f : A → B) {s t : List B} (h : s.Perm t) :
    ∀ xs : List A, xs.map f = s → ∃ ys : List A, ys.map f = t ∧ ys.Perm xs := by
  induction h with
  | nil =>
    intro xs hx
    exact ⟨xs,hx,List.Perm.refl _⟩
  | cons b _ ih =>
    rintro (_ | ⟨x,xs⟩) hx
    · simp at hx
    · have ⟨he,ht⟩ := List.cons.inj hx
      subst b
      obtain ⟨ys,hy,hp⟩ := ih xs ht
      exact ⟨x::ys,by simp [hy],hp.cons x⟩
  | swap a b s =>
    rintro (_ | ⟨x, _ | ⟨y,xs⟩⟩) hx
    · simp at hx
    · simp at hx
    · simp only [List.map_cons,List.cons.injEq] at hx
      exact ⟨y::x::xs,by simp [hx],List.Perm.swap ..⟩
  | trans _ _ ih₁ ih₂ =>
    intro xs hx
    obtain ⟨ys,hy,hp⟩ := ih₁ xs hx
    obtain ⟨zs,hz,hq⟩ := ih₂ ys hy
    exact ⟨zs,hz,hq.trans hp⟩


theorem order_physical_where {n : ℕ} (i j : Point → Fin n) (hd : ∀ v, i v≠j v)
    (tag : Fin n → ℕ) (htag : ∀ k (s : Fin 15), (tag k).testBit s.val =
      (decide (k=i (numbered s)) != decide (k=j (numbered s))))
    (allowed : List ℕ) (accept : List ℕ → Prop)
    (mem : ∀ k, (∃ s : Fin 15, (tag k).testBit s.val=true) → tag k∈allowed)
    (small : ∀ m∈allowed, m<2^15)
    (complete : ∀ xs : List ℕ, xs.length≤30 → (∀ m∈xs, m∈allowed) → (∀ m∈xs, m<2^15) →
      (∀ m∈xs, ∃ v<15, m.testBit v=true) → (∀ v<15, count xs v=2) → ∃ ys, accept ys ∧ ys.Perm xs) :
    ∃ hats : List (Fin n), hats.Nodup ∧ accept (hats.map tag) ∧ ∀ v, i v∈hats ∧ j v∈hats := by
  classical
  let H := univ.image i ∪ univ.image j
  let xs := H.toList
  have hi (v : Point) : i v ∈ H := mem_union_left _ (mem_image_of_mem i (mem_univ v))
  have hj (v : Point) : j v ∈ H := mem_union_right _ (mem_image_of_mem j (mem_univ v))
  have len : (xs.map tag).length ≤ 30 := by
    have h := card_union_le (univ.image i) (univ.image j)
    have a := card_image_le (s := (univ : Finset Point)) (f := i)
    have b := card_image_le (s := (univ : Finset Point)) (f := j)
    simp only [card_univ,point_count] at a b
    simp only [List.length_map,xs,Finset.length_toList,H]
    omega
  have pos (k) (hk : k ∈ xs) : ∃ s : Fin 15, (tag k).testBit s.val = true := by
    change k ∈ H.toList at hk
    have hmem := Finset.mem_toList.mp hk
    rcases mem_union.mp hmem with h | h
    · obtain ⟨v,_,rfl⟩ := mem_image.mp h
      refine ⟨numbered.symm v,?_⟩
      simp [htag,hd]
    · obtain ⟨v,_,rfl⟩ := mem_image.mp h
      refine ⟨numbered.symm v,?_⟩
      simp [htag,Ne.symm (hd v)]
  have allowed' (k) (hk : k ∈ xs) : tag k∈allowed := mem k (pos k hk)
  have cnt (v : ℕ) (hv : v < 15) : count (xs.map tag) v = 2 := by
    let s : Fin 15 := ⟨v,hv⟩
    let b := xs.filter (fun k ↦ (tag k).testBit v)
    have hb : b.Nodup := H.nodup_toList.filter _
    have he : b.toFinset = {i (numbered s),j (numbered s)} := by
      ext k
      change k ∈ (xs.filter (fun a ↦ (tag a).testBit s.val)).toFinset ↔ _
      simp only [List.mem_toFinset,List.mem_filter,xs,Finset.mem_toList,htag k s,
        mem_insert,mem_singleton]
      have hd' := hd (numbered s)
      have hi' := hi (numbered s)
      have hj' := hj (numbered s)
      by_cases a : k=i (numbered s)
      · subst k
        simp [hi',hd']
      · by_cases b : k=j (numbered s)
        · subst k
          simp [hj',hd'.symm]
        · simp [a,b]
    rw [count_list]
    change b.length = 2
    rw [← List.toFinset_card_of_nodup hb, he, card_pair (hd _)]
  obtain ⟨ms,hms,perm⟩ := complete (xs.map tag) len (by simpa using allowed')
    (fun _ hm => small _ (by obtain ⟨k,hk,rfl⟩ := List.mem_map.mp hm; exact allowed' k hk))
    (by
      intro m hm
      obtain ⟨k,hk,rfl⟩ := List.mem_map.mp hm
      obtain ⟨s,hs⟩ := pos k hk
      exact ⟨s.val,s.isLt,hs⟩) cnt
  obtain ⟨ys,hy,hperm⟩ := restore_labels tag perm.symm xs rfl
  refine ⟨ys,hperm.nodup_iff.mpr H.nodup_toList,hy ▸ hms,?_⟩
  intro v
  exact ⟨hperm.mem_iff.mpr (Finset.mem_toList.mpr (hi v)),hperm.mem_iff.mpr (Finset.mem_toList.mpr (hj v))⟩

theorem order_physical {n : ℕ} (i j : Point → Fin n) (hd : ∀ v, i v≠j v)
    (tag : Fin n → ℕ) (htag : ∀ k (s : Fin 15), (tag k).testBit s.val =
      (decide (k=i (numbered s)) != decide (k=j (numbered s))))
    (allowed : List ℕ) (roster : List (List ℕ))
    (mem : ∀ k, (∃ s : Fin 15, (tag k).testBit s.val=true) → tag k∈allowed)
    (small : ∀ m∈allowed, m<2^15)
    (complete : ∀ xs : List ℕ, xs.length≤30 → (∀ m∈xs, m∈allowed) → (∀ m∈xs, m<2^15) →
      (∀ m∈xs, ∃ v<15, m.testBit v=true) → (∀ v<15, count xs v=2) → ∃ ys∈roster, ys.Perm xs) :
    ∃ hats : List (Fin n), hats.Nodup ∧ hats.map tag∈roster ∧ ∀ v, i v∈hats ∧ j v∈hats :=
  order_physical_where i j hd tag htag allowed (fun s => s∈roster) mem small complete

end Levine.StarSearch
