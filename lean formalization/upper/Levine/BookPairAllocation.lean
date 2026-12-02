import Levine.BookPairGroup

/-! Disjoint price offers can be added in any order. Once their slots
cover all eight directions, their caps give a single valid partition. -/

namespace Levine.BookPair.PriceSearch

open Anchor CutSpace FiniteGame SevenProduct Finset
open scoped BigOperators Classical

set_option maxRecDepth 8192
set_option maxHeartbeats 1500000

def Pays (D : Diagram) {m : ℕ} (c : Fin D.count ↪ Fin m) (ed : Square → Fin m × Fin m)
    (slots : List Square) (bound : ℤ) : Prop :=
  ∃ xs : List (Offer D c ed),(xs.flatMap Offer.slots).Perm slots ∧
    (xs.map Offer.ceiling).sum≤bound

theorem pays_empty {D : Diagram} {m : ℕ} (c : Fin D.count ↪ Fin m) (ed : Square → Fin m × Fin m) :
    Pays D c ed [] 0 := ⟨[],List.Perm.refl _,le_rfl⟩

theorem pays_one {D : Diagram} {m : ℕ} {c : Fin D.count ↪ Fin m} {ed : Square → Fin m × Fin m}
    (a : Offer D c ed) : Pays D c ed a.slots a.ceiling := by
  exact ⟨[a],by simp,by simp⟩

theorem Pays.mono {D : Diagram} {m : ℕ} {c : Fin D.count ↪ Fin m} {ed : Square → Fin m × Fin m}
    {l : List Square} {x y : ℤ} (p : Pays D c ed l x) (h : x≤y) : Pays D c ed l y := by
  obtain ⟨a,ha,hh⟩ := p
  exact ⟨a,ha,hh.trans h⟩

theorem Pays.perm {D : Diagram} {m : ℕ} {c : Fin D.count ↪ Fin m} {ed : Square → Fin m × Fin m}
    {l l' : List Square} {x : ℤ} (p : Pays D c ed l x) (h : l.Perm l') : Pays D c ed l' x := by
  obtain ⟨a,ha,hh⟩ := p
  exact ⟨a,ha.trans h,hh⟩

theorem Pays.append {D : Diagram} {m : ℕ} {c : Fin D.count ↪ Fin m} {ed : Square → Fin m × Fin m}
    {l k : List Square} {x y : ℤ} (p : Pays D c ed l x) (q : Pays D c ed k y) :
    Pays D c ed (l++k) (x+y) := by
  obtain ⟨a,ha,ca⟩ := p
  obtain ⟨b,hb,cb⟩ := q
  exact ⟨a++b,by simpa only [List.flatMap_append] using ha.append hb,by
    simpa only [List.map_append,List.sum_append] using add_le_add ca cb⟩

private theorem indexed_parts {I : Type*} (xs : List I) (slots : I → List Square) :
    (List.finRange xs.length).flatMap (fun i => slots (xs.get i))=xs.flatMap slots := by
  rw [←List.flatMap_map,←List.ofFn_eq_map,List.ofFn_get]

private theorem indexed_sum {I : Type*} (xs : List I) (f : I → ℤ) :
    (∑ i : Fin xs.length,f (xs.get i))=(xs.map f).sum := by
  rw [←List.sum_ofFn]
  change (List.ofFn (f ∘ xs.get)).sum=(xs.map f).sum
  rw [←List.map_ofFn,List.ofFn_get]

theorem Pays.partition {D : Diagram} {m : ℕ} {c : Fin D.count ↪ Fin m} {ed : Square → Fin m × Fin m}
    (paid : Pays D c ed (List.finRange 8) (1536*unit)) :
    ∃ v : Pricing m,v.edges=ed ∧ D.priceBudget c v := by
  obtain ⟨xs,slots,budget⟩ := paid
  let P : Partition xs.length :=
    ⟨fun i => (xs.get i).slots,by
      rw [indexed_parts]
      exact slots.nodup_iff.mpr (List.nodup_finRange _),by
      intro u
      rw [indexed_parts]
      exact slots.mem_iff.mpr (List.mem_finRange u)⟩
  let v : Pricing m :=
    ⟨xs.length,P.part,fun i => (xs.get i).price,ed⟩
  have cost (j : Fin xs.length) (w : Word m) :
      D.groupSupport c v j w=listedSupport D c ed (xs.get j).slots (xs.get j).price w := by
    have f (s : State) : D.groupScore c v j w s=
        listedScore D c ed (xs.get j).slots (xs.get j).price w s := by
      unfold Diagram.groupScore Diagram.groupAmount listedScore
      exact congrArg (fun a : ℤ => 96*a+((xs.get j).price:ℤ)*D.raw (SevenProduct.restrict c w) s)
        (P.sum_group j (fun u => (indicator (w (ed u).1)-indicator (w (ed u).2))*sign D.axis u s))
    unfold Diagram.groupSupport listedSupport
    rw [funext f]
  obtain ⟨j,_⟩ := P.locate 0
  refine ⟨v,rfl,D.priceBudget_of_caps c v unit (by decide) (fun i => (xs.get i).ceiling)
    ((xs.get j).mass.trans ?_) ?_ ?_⟩
  · exact Finset.single_le_sum (f:=fun i => (xs.get i).price) (fun _ _ => Nat.zero_le _) (mem_univ j)
  · exact (indexed_sum xs Offer.ceiling).le.trans budget
  · intro j
    change unit*(5*(∑ w,D.groupSupport c v j w)-1344*((xs.get j).price:ℤ)*inputCount m) ≤ _
    simp only [cost]
    exact (xs.get j).budget

end Levine.BookPair.PriceSearch
