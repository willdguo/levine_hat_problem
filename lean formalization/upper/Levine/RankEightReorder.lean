import Levine.RankEightIdentification
import Levine.TetrahedronScreen
import Levine.Quotient.Symmetry

/-! Each of the three possible deficient splits of a genuine tetrahedron
can be moved to the split used by the Walsh table. These three explicit
formal automorphisms act on the physical edge labels, on their four
vertices, and on the full physical cut space. -/

namespace Levine.RankEight.Reorder

open Anchor CutSpace FiniteGame QuotientBridge QuotientSymmetry RankEightIdentification SpaceCensus Finset
open scoped BigOperators Classical

set_option maxHeartbeats 4000000

private def num (t : Four) : Fin 16 :=
  ⟨(t.1 0).val + 2*(t.1 1).val + 4*(t.1 2).val + 8*t.2.val,
    (by decide : ∀ v : Four, (v.1 0).val+2*(v.1 1).val+4*(v.1 2).val+8*v.2.val<16) t⟩

private def image (s : Fin 3) (t : Four) : Four :=
  pointOfNat ((![![0,12,15,3,4,8,11,7,5,9,10,6,1,13,14,2],
    ![0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15],
    ![0,1,2,3,4,5,6,7,10,11,8,9,14,15,12,13]] : Fin 3 → Fin 16 → ℕ) s (num t))

private theorem twice : ∀ s t, image s (image s t)=t := by decide
private theorem additive : ∀ s (t u : Four), image s (t+u)=image s t+image s u := by decide +kernel
private theorem scalar : ∀ s (k : Bit) (t : Four), image s (k•t)=k•image s t := by decide

def change (s : Fin 3) : Four ≃ₗ[Bit] Four where
  toFun := image s
  invFun := image s
  left_inv := twice s
  right_inv := twice s
  map_add' := additive s
  map_smul' := scalar s

private def coreAt (s : Fin 3) (v : Fin 6) : Fin 6 :=
  (![![1,0,2,3,5,4],![0,1,2,3,4,5],![0,2,1,4,3,5]] : Fin 3→Fin 6→Fin 6) s v
private def vertex (s : Fin 3) (v : Fin 4) : Fin 4 :=
  (![![0,2,1,3],![0,1,2,3],![0,1,3,2]] : Fin 3→Fin 4→Fin 4) s v

private theorem labels : ∀ s v,points (change s) (slot v)=slot (coreAt s v) := by decide
private theorem core_twice : ∀ s v,coreAt s (coreAt s v)=v := by decide
private theorem split : ∀ s v,Levine.Tetrahedron.splitMask s (coreAt s v)=Levine.Tetrahedron.splitMask 1 v := by decide
private theorem edges : ∀ s v, let e := Levine.Tetrahedron.simplex v
    Levine.Tetrahedron.simplex (coreAt s v)=(vertex s e.1,vertex s e.2) ∨
    Levine.Tetrahedron.simplex (coreAt s v)=(vertex s e.2,vertex s e.1) := by decide
private theorem vertices : ∀ s,Function.Injective (vertex s) := by decide

theorem placed {n : ℕ} (s : Fin 3) (i j : Point → Fin n)
    (h : Levine.Tetrahedron.Placed Levine.Tetrahedron.simplex (fun v => (i (slot v),j (slot v)))) :
    Levine.Tetrahedron.Placed Levine.Tetrahedron.simplex
      (fun v => (i (points (change s) (slot v)),j (points (change s) (slot v)))) := by
  obtain ⟨p,hp⟩ := h
  refine ⟨⟨p ∘ vertex s,p.injective.comp (vertices s)⟩,?_⟩
  intro v
  dsimp only at hp ⊢
  rw [labels]
  rcases edges s v with eq|eq <;> rcases hp (coreAt s v) with h|h <;>
    rw [eq] at h <;> first | exact Or.inl h | exact Or.inr h

private theorem parity : ∀ s (b : Fin 6→Bool),
    Levine.Tetrahedron.evenTriangles (b ∘ coreAt s) ↔ Levine.Tetrahedron.evenTriangles b := by
  unfold Levine.Tetrahedron.evenTriangles
  decide

private theorem invariant (s : Fin 3) (q : Quotient.Q) :
    action (change s) q∈decode (Archive.basis 8 0) ↔ q∈decode (Archive.basis 8 0) := by
  let c := zeroSection q
  have sec : coordinates c=q := coordinates_section q
  calc
    _ ↔ coordinates (reorder (change s) c)∈decode (Archive.basis 8 0) := by rw [←action_coordinates,sec]
    _ ↔ _ := by
      rw [preimage_iff,←sec,preimage_iff]
      have eq (k) : bits (reorder (change s) c) (slot k)=bits c (slot (coreAt s k)) :=
        congrArg (bits c) (labels s k)
      simp only [eq]
      exact parity s (fun k=>bits c (slot k))

theorem projected_image {n : ℕ} (s : Fin 3) (i j : Point → Fin n)
    (h : LinearMap.range (projected i j)=decode (Archive.basis 8 0)) :
    LinearMap.range (projected (i ∘ points (change s)) (j ∘ points (change s)))=decode (Archive.basis 8 0) := by
  ext q
  constructor
  · rintro ⟨x,rfl⟩
    rw [projected_relabel]
    exact (invariant _ _).mpr (h ▸ LinearMap.mem_range_self _ x)
  · intro hq
    obtain ⟨z,hz⟩ := (actionEquiv (change s)).surjective q
    have hmem := (invariant s z).mp (hz ▸ hq)
    rw [←h] at hmem
    obtain ⟨x,rfl⟩ := hmem
    exact ⟨x,(projected_relabel _ _ _ _).trans hz⟩

theorem penalized (s : Fin 3) (c : Point → Bool) :
    Levine.Tetrahedron.penalizedMax slot s c ≤
      Levine.Tetrahedron.penalizedMax slot 1 (c ∘ points (change s)) := by
  apply sup'_le
  intro t _
  obtain ⟨u,hu⟩ := simplex_reorder (change s) t
  have mem (v : Point) : member u v=member t (points (change s) v) :=
    congrArg (fun b : Bit=>decide (b≠0)) (congrFun hu v).symm
  apply le_trans _ (le_sup' (Levine.Tetrahedron.penalized slot 1 (c ∘ points (change s))) (mem_univ u))
  apply le_of_eq
  unfold Levine.Tetrahedron.penalized
  have hit : hits (c ∘ points (change s)) u=hits c t := by
    simp only [hits,Function.comp_apply,mem]
    exact Equiv.sum_comp (points (change s)) (fun v=>indicator (c v && member t v))
  rw [hit]
  simp only [Function.comp_apply,mem,labels]
  have eq (P : Fin 6→Prop) : (∀ v,P v) ↔ ∀ v,P (coreAt s v) :=
    ⟨fun h v=>h _,fun h v=>core_twice s v ▸ h (coreAt s v)⟩
  have same := eq (fun v=>c (slot v)=Levine.Tetrahedron.splitMask s v ∧ member t (slot v)=Levine.Tetrahedron.splitMask s v)
  simp only [split] at same
  simp only [same]

end Levine.RankEight.Reorder
