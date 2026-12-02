import Levine.FiveHatInputLayout
import Levine.FiveHatOldHats
import Levine.FiveHatOldArrows

/-! The two sets of four old physical hats coincide. Place the five
hats of the first chart in slots 0 through 4. The second fifth hat
uses slot 4 if it coincides, and slot 5 otherwise. -/

namespace Levine.FiveHats.Joint

open Anchor FiniteGame Finset
open scoped Classical

def newHat (s : Bool) (a : Fin 5) : Head := if s then ![0,2,1,4,3] a else ![0,2,3,4,1] a

private theorem old_vertex : ∀ s a i,
    i ∈ oldVertices s (Paired.mergedNormal a) ↔ i ≠ newHat s a := by decide +kernel

private theorem base_last : ∀ b : Old.Base,
    (Old.base b).position (newHat (Old.chart b) (Old.anchor b)) = 4 := by decide +kernel

private theorem base_pos : ∀ b : Old.Base, Function.Bijective (Old.base b).position := by decide +kernel

private theorem vertex_pair {n : ℕ} (A B : Head ↪ Fin n) (a b : Head)
    (he : ∀ j, j ≠ b → ∃ i, i ≠ a ∧ A i = B j) :
    ∃ e : Head ≃ Head, e b = a ∧ ∀ j, j ≠ b → A (e j) = B j := by
  let f (j : Head) := if h : j=b then a else (he j h).choose
  have ends : f b = a := dif_pos rfl
  have avoids (j : Head) (h : j≠b) : f j ≠ a := by
    simpa only [f,dif_neg h] using (he j h).choose_spec.1
  have atOld (j : Head) (h : j≠b) : A (f j) = B j := by
    simpa only [f,dif_neg h] using (he j h).choose_spec.2
  have inj : Function.Injective f := by
    intro j k eq
    by_cases hj : j=b
    · subst j
      by_contra hk
      exact (avoids k (Ne.symm hk)) (eq.symm.trans ends)
    · by_cases hk : k=b
      · subst k
        exact (avoids j hj (eq.trans ends)).elim
      · apply B.injective
        rw [← atOld j hj,← atOld k hk,eq]
  exact ⟨Equiv.ofBijective f inj.bijective_of_finite,ends,atOld⟩

noncomputable def addOne {n : ℕ} (e : Head ↪ Fin n) (v : Fin n) : Layout n where
  site i := if h : i.val < 5 then some (e ⟨i.val,h⟩) else if v ∈ Set.range e then none else some v
  unique i j k hi hj := by
    by_cases h : i.val < 5
    · by_cases h' : j.val < 5
      · simp only [dif_pos h,dif_pos h',Option.some.injEq] at hi hj
        exact Fin.ext (congrArg (fun k : Head => k.val) (e.injective (hi.trans hj.symm)))
      · by_cases vmem : v ∈ Set.range e
        · simp [h',vmem] at hj
        · simp [h',vmem] at hj
          simp only [dif_pos h,Option.some.injEq] at hi
          exact (vmem ⟨_,hi.trans hj.symm⟩).elim
    · by_cases h' : j.val < 5
      · by_cases vmem : v ∈ Set.range e
        · simp [h,vmem] at hi
        · simp [h,vmem] at hi
          simp only [dif_pos h',Option.some.injEq] at hj
          exact (vmem ⟨_,hj.trans hi.symm⟩).elim
      · exact Fin.ext (by omega)

def atPosition (fresh : Bool) (j : Head) : Vertex :=
  if fresh && j.val = 4 then 5 else ⟨j.val,by omega⟩

private theorem addOne_old {n : ℕ} (e : Head ↪ Fin n) (v : Fin n) (j : Head) :
    (addOne e v).site (atPosition false j) = some (e j) := by simp [atPosition,addOne,j.isLt]

private theorem addOne_other {n : ℕ} (e : Head ↪ Fin n) (v : Fin n) (j : Head) (h : j ≠ 4) (f : Bool) :
    (addOne e v).site (atPosition f j) = some (e j) := by
  have hv : j.val ≠ 4 := fun eq => h (Fin.ext eq)
  simp [atPosition,addOne,hv,j.isLt]

private theorem addOne_fifth {n : ℕ} (e : Head ↪ Fin n) (v : Fin n) (inside : v ∈ Set.range e → v = e 4) :
    (addOne e v).site (atPosition (decide (v ∉ Set.range e)) 4) = some v := by
  by_cases h : v ∈ Set.range e
  · simp [atPosition,addOne,h,inside h]
  · simp [atPosition,addOne,h]

variable {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} {s t : Bool}

/-- The old normal alone supplies a common placement of the two
physical cycles. No restriction on the number of additional hats is
needed, even when there are only five hats altogether. -/
theorem shared_layout (b a : Old.Base) (A : CycleChart hn g T y (Old.chart b))
    (B : CycleChart hn g T z (Old.chart a))
    (hA : Triangle.oldNormal A.change = Paired.mergedNormal (Old.anchor b))
    (hB : Triangle.oldNormal B.change = Paired.mergedNormal (Old.anchor a)) :
    ∃ (layout : Layout n) (fresh : Bool) (q : Head ≃ Head),
      (∀ i, layout.site ((Old.base b).place false i) = some (A.hats i)) ∧
      ∀ (d : View), d.position = q → ∀ i, layout.site (d.place fresh i) = some (B.hats i) := by
  let i0 := newHat (Old.chart b) (Old.anchor b)
  let j0 := newHat (Old.chart a) (Old.anchor a)
  have old := A.old_hats B
  rw [hA,hB] at old
  have matchOld (j : Head) (h : j≠j0) : ∃ i, i ≠ i0 ∧ A.hats i = B.hats j := by
    have mem : B.hats j ∈ (oldVertices (Old.chart b) (Paired.mergedNormal (Old.anchor b))).map A.hats := by
      rw [old]
      exact mem_map.mpr ⟨j,(old_vertex _ _ _).mpr h,rfl⟩
    obtain ⟨i,hi,eq⟩ := mem_map.mp mem
    exact ⟨i,(old_vertex _ _ _).mp hi,eq⟩
  obtain ⟨v,fifth,same⟩ := vertex_pair A.hats B.hats i0 j0 matchOld
  let p := Equiv.ofBijective (Old.base b).position (base_pos b)
  let q := v.trans p
  let e := p.symm.toEmbedding.trans A.hats
  let w := B.hats j0
  have plast : p i0=4 := base_last b
  have qlast : q j0=4 := by change p (v j0)=4; rw [fifth,plast]
  have put (i : Head) : e (p i) = A.hats i := by change A.hats (p.symm (p i)) = _; rw [Equiv.symm_apply_apply]
  have inside (mem : w ∈ Set.range e) : w=e 4 := by
    obtain ⟨k,hk⟩ := mem
    have oldOrFifth : p.symm k = i0 := by
      by_contra h
      have hmem : w ∈ (oldVertices (Old.chart a) (Paired.mergedNormal (Old.anchor a))).map B.hats := by
        rw [← old]
        exact mem_map.mpr ⟨p.symm k,(old_vertex _ _ _).mpr h,hk⟩
      obtain ⟨l,hl,he⟩ := mem_map.mp hmem
      exact (old_vertex _ _ _).mp hl (B.hats.injective he)
    have kk : k=4 := by rw [←plast,←oldOrFifth,p.apply_symm_apply]
    exact hk.symm.trans (congrArg e kk)
  let fresh := decide (w ∉ Set.range e)
  refine ⟨addOne e w,fresh,q,?_,?_⟩
  · intro i
    change (addOne e w).site (atPosition false (p i)) = _
    rw [addOne_old,put]
  · intro d hd i
    change (addOne e w).site (atPosition fresh (d.position i)) = _
    rw [hd]
    by_cases h : i=j0
    · subst i
      rw [qlast]
      exact addOne_fifth e w inside
    · have ne : q i ≠ 4 := fun eq => h (q.injective (eq.trans qlast.symm))
      rw [addOne_other _ _ _ ne]
      change some (e (p (v i))) = some (B.hats i)
      rw [put,same i h]

end Levine.FiveHats.Joint
