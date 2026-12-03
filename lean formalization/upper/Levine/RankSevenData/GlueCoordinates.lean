import Levine.RankSevenData.MarkedCycles

/-! Contracting a connected marked graph leaves one exterior coordinate for
each unmarked edge. Its frequency lifts uniquely across the old vertices.
The lift pairs to zero on the entire diagram exactly when the exterior
frequency has even incidence at every vertex outside the marked graph. -/

namespace Levine.RankSeven.GlueCoordinates

open Anchor CutSpace Quotient QuotientBridge RankEight.Fourier SpaceCensus GraphReduction Finset
open scoped BigOperators Classical

def combination {d : ℕ} (columns : Fin d → Q) (u : Cube d) : Q :=
  ∑ i, u i • columns i

def lifted {t c n : ℕ} (edge : Fin t → Q) (old : Fin c → Q)
    (incidence : Fin n → Cube t) (hat : Fin c ↪ Fin n) (u : Cube t) : Q :=
  combination edge u + combination old (fun j => dot (incidence (hat j)) u)

private theorem add_pair (x y z : Q) : pairing (x+y) z=pairing x z + pairing y z := by
  change dual (x+y) z=_
  rw [map_add]
  rfl

/-- One old hat is distinguished as a root. The other old hats give
independent coordinate tests. The total parity of all the star tests
supplies the remaining equation at the root. -/
theorem membership {t c n : ℕ} (edge : Fin t → Q) (old : Fin c → Q)
    (incidence : Fin n → Cube t) (hat : Fin c ↪ Fin n) (root : Fin n)
    (stars : Fin n → Q) (H : Submodule Bit Q)
    (determine : ∀ z, z∈H ↔ ∀ a, pairing z (stars a)=0)
    (total : ∀ z, ∑ a, pairing z (stars a)=0)
    (ext_read : ∀ u a, pairing (combination edge u) (stars a)=dot (incidence a) u)
    (old_read : ∀ b j, pairing (combination old b) (stars (hat j))=b j)
    (elsewhere : ∀ b a, a≠root → a∉Set.range hat → pairing (combination old b) (stars a)=0)
    (span : ∀ z, ∃ u b, z=combination edge u + combination old b) (z : Q) :
    z∈H ↔ ∃ u : Cube t,
      (∀ a, a≠root → a∉Set.range hat → dot (incidence a) u=0) ∧
      z=lifted edge old incidence hat u := by
  have cancel : ∀ a b : Bit, a+b=0 → b=a := by decide
  have twice : ∀ a : Bit, a+a=0 := by decide
  constructor
  · intro hz
    obtain ⟨u,b,rfl⟩:=span z
    have tests:=(determine _).mp hz
    have seen : b=fun j=>dot (incidence (hat j)) u := by
      funext j
      have s:=tests (hat j)
      rw [add_pair,ext_read,old_read] at s
      exact cancel _ _ s
    refine ⟨u,?_,by rw [seen];rfl⟩
    intro a nr no
    have s:=tests a
    rw [add_pair,ext_read,elsewhere _ _ nr no,add_zero] at s
    exact s
  · rintro ⟨u,out,rfl⟩
    apply (determine _).mpr
    let z:=lifted edge old incidence hat u
    have off (a : Fin n) (nr : a≠root) : pairing z (stars a)=0 := by
      by_cases inside : a∈Set.range hat
      · obtain ⟨j,rfl⟩:=inside
        rw [show z=combination edge u+combination old (fun j=>dot (incidence (hat j)) u) from rfl,
          add_pair,ext_read,old_read,twice]
      · rw [show z=combination edge u+combination old (fun j=>dot (incidence (hat j)) u) from rfl,
          add_pair,ext_read,elsewhere _ _ nr inside,out _ nr inside,add_zero]
    intro a
    by_cases eq:a=root
    · subst a
      have unique : (∑ a, pairing z (stars a))=pairing z (stars root) :=
        sum_eq_single root (fun a _ ne=>off a ne) (fun absent=>(absent (mem_univ _)).elim)
      exact unique.symm.trans (total z)
    · exact off a eq

/-- The vertex stars determine the annihilator in the physical chart.
This includes vertices that do not occur in the diagram. -/
theorem physical {n : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 k.val)) :
    ∃ L : Observations n →ₗ[Bit] Q,
      (∀ x, Ambient.packed 7 k.val (L x)=cutMap d.first d.second x) ∧
      (∀ z, z∈orthogonal (Frozen.physical d k) ↔ ∀ a, pairing z (L (vertex a))=0) ∧
      ∀ z, ∑ a, pairing z (L (vertex a))=0 := by
  let T:=Frozen.physical d k
  let E:=Spectrum.charts d.first d.second image (Ambient.seven_rank k)
  let L : Observations n →ₗ[Bit] Q := T.subtype.comp (E.symm.toLinearMap.comp (cutMap d.first d.second).rangeRestrict)
  have lifts (x : Observations n) : Ambient.packed 7 k.val (L x)=cutMap d.first d.second x := by
    let c : LinearMap.range (cutMap d.first d.second):=⟨_,LinearMap.mem_range_self _ x⟩
    exact (Spectrum.charts_apply d.first d.second image (Ambient.seven_rank k) (E.symm c)).symm.trans
      (congrArg Subtype.val (E.apply_symm_apply c))
  refine ⟨L,lifts,?_,?_⟩
  · intro z
    rw [mem_orthogonal]
    constructor
    · exact fun all a=>all _ ⟨vertex a,(lifts _).symm⟩
    · intro all x hx
      obtain ⟨u,hu⟩:=hx
      have eq : L u=x := Ambient.packed_injective (Ambient.seven_rank k) ((lifts _).trans hu)
      rw [←eq,←sum_vertices u,map_sum,map_sum]
      simp only [map_smul,all,smul_zero,sum_const_zero]
  · intro z
    have sumStars : (∑ a : Fin n,vertex a)=(fun _=>1 : Observations n) := by
      simpa only [one_smul] using sum_vertices (fun _=>1 : Observations n)
    have ker : cutMap d.first d.second (fun _=>1 : Observations n)=0 := by
      funext p
      change (1+1:Bit)=0
      decide
    have zero : L (∑ a : Fin n,vertex a)=0 := Ambient.packed_injective (Ambient.seven_rank k) (by
      rw [lifts,sumStars,ker,map_zero])
    rw [←map_sum,←map_sum,zero,map_zero]

end Levine.RankSeven.GlueCoordinates
