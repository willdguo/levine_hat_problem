import Levine.SevenProductFinite
import Mathlib.Data.Fin.Tuple.Embedding

/-! Exhaustive extension by one physical product edge. A repeated endpoint
contributes zero, so all loops can use one representative. -/

namespace Levine.SevenProduct

open CutSpace FiniteGame

inductive Extension (m : ℕ) where
  | inside (source target : Fin m)
  | oldNew (source : Fin m)
  | newOld (target : Fin m)
  | twoNew
  deriving DecidableEq

def Extension.count {m : ℕ} : Extension m → ℕ
  | .inside _ _ => m
  | .oldNew _ | .newOld _ => m+1
  | .twoNew => m+2

def Extension.include {m : ℕ} : (f : Extension m) → Fin m → Fin f.count
  | .inside _ _ => id
  | .oldNew _ | .newOld _ => Fin.castSucc
  | .twoNew => fun i => i.castSucc.castSucc

def Extension.pair {m : ℕ} : (f : Extension m) → Fin f.count × Fin f.count
  | .inside i j => (i,j)
  | .oldNew i => (i.castSucc,Fin.last m)
  | .newOld j => (Fin.last m,j.castSucc)
  | .twoNew => ((Fin.last m).castSucc,Fin.last (m+1))

def sameArrow {I : Type*} (a b : I×I) : Prop := a=b ∨ (a.1=a.2 ∧ b.1=b.2)

theorem sameArrow_score {n : ℕ} {a b : Fin n×Fin n} (h : sameArrow a b) (x : Word n) :
    indicator (x a.1)-indicator (x a.2)=indicator (x b.1)-indicator (x b.2) := by
  rcases h with rfl | ⟨l,r⟩ <;> simp_all

def choices (m : ℕ) (positive : 0<m) : List (Extension m) :=
  let vertices := List.finRange m
  [.inside ⟨0,positive⟩ ⟨0,positive⟩] ++
    vertices.flatMap (fun i => (vertices.filter (fun j => j != i)).map (Extension.inside i)) ++
    vertices.flatMap (fun i => [.oldNew i,.newOld i]) ++ [.twoNew]

private theorem known {m : ℕ} (positive : 0<m) (i j : Fin m) (ne : i≠j) :
    Extension.inside i j ∈ choices m positive := by
  simp [choices,List.mem_flatMap,ne.symm,List.mem_finRange]

theorem extension_complete {m n : ℕ} (positive : 0<m) (e : Fin m ↪ Fin n) (x y : Fin n) :
    ∃ t∈choices m positive, ∃ e' : Fin t.count ↪ Fin n, (∀ i,e' (t.include i)=e i) ∧
      sameArrow (e' t.pair.1,e' t.pair.2) (x,y) := by
  by_cases eq : x=y
  · let z : Fin m := ⟨0,positive⟩
    exact ⟨.inside z z,by simp [choices,z],e,fun _ => rfl,Or.inr ⟨rfl,eq⟩⟩
  by_cases hx : x ∈ Set.range e
  · obtain ⟨i,rfl⟩ := hx
    by_cases hy : y ∈ Set.range e
    · obtain ⟨j,rfl⟩ := hy
      exact ⟨.inside i j,known positive i j (fun h => eq (congrArg e h)),e,fun _ => rfl,Or.inl rfl⟩
    · refine ⟨.oldNew i,by simp [choices,List.mem_flatMap,List.mem_finRange],
        Fin.Embedding.snoc e hy,fun _ => Fin.Embedding.snoc_castSucc,Or.inl ?_⟩
      exact Prod.ext Fin.Embedding.snoc_castSucc Fin.Embedding.snoc_last
  · by_cases hy : y ∈ Set.range e
    · obtain ⟨j,rfl⟩ := hy
      refine ⟨.newOld j,by simp [choices,List.mem_flatMap,List.mem_finRange],
        Fin.Embedding.snoc e hx,fun _ => Fin.Embedding.snoc_castSucc,Or.inl ?_⟩
      exact Prod.ext Fin.Embedding.snoc_last Fin.Embedding.snoc_castSucc
    · let e1 := Fin.Embedding.snoc e hx
      have fresh : y ∉ Set.range e1 := by
        rintro ⟨i,hi⟩
        revert hi
        refine Fin.lastCases ?_ (fun j => ?_) i
        · intro hi
          exact eq (Fin.Embedding.snoc_last.symm.trans hi)
        · intro hi
          exact hy ⟨j,Fin.Embedding.snoc_castSucc.symm.trans hi⟩
      refine ⟨.twoNew,by simp [choices],Fin.Embedding.snoc e1 fresh,
        fun _ => Fin.Embedding.snoc_castSucc.trans Fin.Embedding.snoc_castSucc,Or.inl ?_⟩
      exact Prod.ext (Fin.Embedding.snoc_castSucc.trans Fin.Embedding.snoc_last) Fin.Embedding.snoc_last

end Levine.SevenProduct
