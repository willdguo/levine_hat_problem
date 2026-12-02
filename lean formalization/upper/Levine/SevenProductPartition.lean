import Levine.SevenProductTerms
import Mathlib.Data.List.Nodup

/-! A priced list of disjoint groups determines the partition function
used by the joint-certificate theorem. -/

namespace Levine.SevenProduct

open Finset
open scoped BigOperators Classical

structure Partition (m : ℕ) where
  slots : Fin m → List Square
  nodup : ((List.finRange m).flatMap slots).Nodup
  covers : ∀ u,u∈(List.finRange m).flatMap slots

theorem Partition.slot_nodup {m : ℕ} (P : Partition m) (j : Fin m) : (P.slots j).Nodup :=
  (List.nodup_flatMap.mp P.nodup).1 j (List.mem_finRange _)

private theorem Partition.unique {m : ℕ} (P : Partition m) (i j : Fin m) {u : Square}
    (hi : u∈P.slots i) (hj : u∈P.slots j) : i=j := by
  have pair := List.pairwise_iff_getElem.mp (List.nodup_flatMap.mp P.nodup).2
  have ne (a b : Fin m) (ab : a<b) (aa : u∈P.slots a) (bb : u∈P.slots b) : False := by
    have D := pair a.val b.val (by simpa using a.isLt) (by simpa using b.isLt) ab
    have disj : (P.slots a).Disjoint (P.slots b) := by
      simpa only [Function.onFun,List.getElem_finRange,Fin.eta] using D
    exact disj aa bb
  exact le_antisymm (le_of_not_gt (fun h => ne j i h hj hi)) (le_of_not_gt (fun h => ne i j h hi hj))

theorem Partition.locate {m : ℕ} (P : Partition m) (u : Square) : ∃ i,u∈P.slots i := by
  obtain ⟨i,_,h⟩ := List.mem_flatMap.mp (P.covers u)
  exact ⟨i,h⟩

noncomputable def Partition.part {m : ℕ} (P : Partition m) (u : Square) : Fin m := (P.locate u).choose

theorem Partition.part_eq {m : ℕ} (P : Partition m) (u : Square) (j : Fin m) :
    P.part u=j ↔ u∈P.slots j := by
  have h := (P.locate u).choose_spec
  exact ⟨fun e => e ▸ h,fun g => P.unique _ _ h g⟩

theorem Partition.sum_group {m : ℕ} (P : Partition m) (j : Fin m) {R : Type*}
    [AddCommMonoid R] (f : Square → R) :
    (∑ u,if P.part u=j then f u else 0)=((P.slots j).map f).sum := by
  rw [← List.sum_toFinset f (P.slot_nodup j),← Finset.sum_filter]
  apply Finset.sum_congr _ (fun _ _ => rfl)
  ext u
  simp only [Finset.mem_filter,Finset.mem_univ,true_and,List.mem_toFinset,P.part_eq]

end Levine.SevenProduct
