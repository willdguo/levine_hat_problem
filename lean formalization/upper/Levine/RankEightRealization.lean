import Levine.RankEightPacking
import Levine.RankEightSyndrome
import Levine.ArchivePhysicalBase

/-! The annihilator hypotheses are forced by a physical placement of the
core and its actual projected cut space. Hats shared with exterior edges
are allowed. Only the distinct vertices inside the placed core have to
be freely assignable. -/

namespace Levine.RankEight.Packing

open Anchor CutSpace FiniteGame Quotient QuotientBridge GraphicMinor RankEightIdentification Fourier SpaceCensus Finset
open scoped BigOperators Classical

set_option maxHeartbeats 4000000
set_option maxRecDepth 8192

def Placed {n : ℕ} (s : Shape) (i j : Point→Fin n) :=
  Levine.Tetrahedron.Placed (ends s) (fun k=>(i (slot k),j (slot k)))

def packedMap {n : ℕ} (s : Shape) (i j : Point→Fin n) := (read s).comp (cutMap i j)

private theorem colors {n : ℕ} (s : Shape) (i j : Point→Fin n) (placed : Placed s i j) :
    ∃ p : Fin (nodes s) ↪ Fin n, ∀ (x : Observations n) k,
      cutMap i j x (slot k)=color s (x ∘ p) k := by
  obtain ⟨p,hp⟩ := placed
  refine ⟨p,fun x k=>?_⟩
  rcases hp k with h|h
  · exact congrArg (fun e : Fin n×Fin n=>x e.1+x e.2) h
  · exact (congrArg (fun e : Fin n×Fin n=>x e.1+x e.2) h).trans (add_comm _ _)

theorem cut_colorable {n : ℕ} (s : Shape) (i j : Point→Fin n) (placed : Placed s i j)
    (c : Point→Bit) (hc : c∈LinearMap.range (cutMap i j)) : Colorable s c := by
  obtain ⟨x,rfl⟩ := hc
  obtain ⟨p,hp⟩ := colors s i j placed
  exact ⟨x∘p,hp x⟩

theorem physical_core {n : ℕ} (s : Shape) (i j : Point→Fin n) (placed : Placed s i j) :
    CoreCovered s (LinearMap.range (packedMap s i j)) := by
  obtain ⟨p,hp⟩ := colors s i j placed
  intro x
  obtain ⟨u,hu⟩ := colors_cover s (low x)
  let y : Observations n := Function.extend p u (fun _=>0)
  have hy : y∘p=u := funext fun v=>p.injective.extend_apply u (fun _=>0) v
  refine ⟨packedMap s i j y,LinearMap.mem_range_self _ y,?_⟩
  intro k h
  let q : Fin (width s) := ⟨k.val,h⟩
  change read s (cutMap i j y) (lowIndex s q)=_
  rw [read_low,hp,hy]
  exact hu q

private def masks : (s : Shape) → Fin (width s+1)→ℕ
  | .tetrahedron => ![2729,3274,244,3844]
  | .doubled => ![817,122,1922]

private theorem mask_mem (s : Shape) : ∀ k,masks s k∈gen s := by cases s <;> decide

private def coeff : (s : Shape) → Four → Fin (width s+1)→Bit
  | .tetrahedron,t => ![t.1 0,t.1 1,t.1 2,t.2]
  | .doubled,t => ![t.1 0,t.1 2,t.2]

private def formalWord (s : Shape) (t : Four) (k : Fin (dim s)) : Bit :=
  ∑ a, coeff s t a * vgen s (masks s a) k

private theorem valid_formal (s : Shape) : ∀ t : Four,
    (s=.tetrahedron ∨ FourSubspaces.simplex t (slot 0)=FourSubspaces.simplex t (slot 5)) →
    read s (FourSubspaces.simplex t)=formalWord s t := by cases s <;> decide +kernel

private theorem read_formal (s : Shape) (t : Four)
    (ht : s=.tetrahedron ∨ FourSubspaces.simplex t (slot 0)=FourSubspaces.simplex t (slot 5)) :
    read s (FourSubspaces.simplex t)∈formal s := by
  rw [valid_formal _ t ht]
  have eq : formalWord s t= ∑ a,coeff s t a • vgen s (masks s a) := by funext k; simp [formalWord,Finset.sum_apply,Pi.smul_apply,smul_eq_mul]
  rw [eq]
  apply Submodule.sum_mem
  intro k _
  exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨_,mask_mem _ k,rfl⟩)

private theorem opposite {c : Point→Bit} (ok : Colorable .doubled c) : c (slot 0)=c (slot 5) := by
  obtain ⟨x,hx⟩ := ok
  exact (hx 0).trans (by simpa only [hx] using (show color .doubled x 0=color .doubled x 5 from rfl))

theorem formal_cover {n : ℕ} (s : Shape) (i j : Point→Fin n) (placed : Placed s i j)
    (image : LinearMap.range (projected i j)=decode (Archive.basis 8 0)) :
    LinearMap.range (packedMap s i j)⊔formal s=⊤ := by
  have H := ArchivePhysical.expanded_eq_preimage (LinearMap.range (cutMap i j)) (decode (Archive.basis 8 0))
    (by rwa [←LinearMap.range_comp])
  apply top_unique
  intro x _
  have mem : write s x∈ArchivePhysical.expanded (LinearMap.range (cutMap i j)) := H.symm ▸ valid_write s x
  obtain ⟨c,hc,_,⟨t,rfl⟩,h⟩ := Submodule.mem_sup.mp mem
  have Ht : s=.tetrahedron ∨ FourSubspaces.simplex t (slot 0)=FourSubspaces.simplex t (slot 5) := by
    cases s
    · exact Or.inl rfl
    · right
      have hc' := opposite (cut_colorable _ i j placed c hc)
      have ht := congrFun h (slot 0)
      have ht' := congrFun h (slot 5)
      have hp : ∀ u : Cube (width .doubled), pattern .doubled u 0=pattern .doubled u 5 := by decide
      change c (slot 0)+FourSubspaces.simplex t (slot 0)=_ at ht
      change c (slot 5)+FourSubspaces.simplex t (slot 5)=_ at ht'
      rw [write_core,hp,←write_core,←ht',hc'] at ht
      exact add_left_cancel ht
  obtain ⟨y,hy⟩ := hc
  refine Submodule.mem_sup.mpr ⟨read s c,⟨y,congrArg (read s) hy⟩,_,read_formal s t Ht,?_⟩
  rw [←map_add,h,read_write]

/-- The packed score has average at most six over all physical
assignments for the indicated core, including arbitrary exterior hats. -/
theorem physical_mean {n : ℕ} (s : Shape) (i j : Point→Fin n) (placed : Placed s i j)
    (image : LinearMap.range (projected i j)=decode (Archive.basis 8 0)) :
    (∑ x : Observations n,score s (encode (packedMap s i j x)))≤6*(Fintype.card (Observations n) : ℤ) := by
  let F := packedMap s i j
  let g (v : Cube (dim s)) := score s (encode v)
  have cap := mean_le s (LinearMap.range F) (formal_cover s i j placed image) (physical_core s i j placed)
  have move (a b : Fintype ↥(LinearMap.range F))
      (h : (∑ x∈@univ ↥(LinearMap.range F) a,g x.val)≤6*(@Fintype.card ↥(LinearMap.range F) a : ℤ)) :
      (∑ x∈@univ ↥(LinearMap.range F) b,g x.val)≤6*(Nat.card (LinearMap.range F) : ℤ) := by
    cases Subsingleton.elim a b
    rw [@Nat.card_eq_fintype_card ↥(LinearMap.range F) a]
    exact h
  have rcap : QuotientBridge.rangeSum F g≤6*(Nat.card (LinearMap.range F) : ℤ) := move _ _ cap
  have count := uniform_image_sum F (fun _=>(1:ℤ))
  simp only [QuotientBridge.rangeSum,sum_const,card_univ,nsmul_eq_mul,mul_one,←Nat.card_eq_fintype_card] at count
  calc
    (∑ x, g (F x)) = (Nat.card (LinearMap.ker F):ℤ)*QuotientBridge.rangeSum F g := uniform_image_sum F g
    _ ≤ (Nat.card (LinearMap.ker F):ℤ)*(6*Nat.card (LinearMap.range F)) :=
      mul_le_mul_of_nonneg_left rcap (by positivity)
    _ = 6*((Nat.card (LinearMap.ker F):ℤ)*Nat.card (LinearMap.range F)) := by ring
    _ = _ := by rw [←count,Nat.card_eq_fintype_card]

end Levine.RankEight.Packing
