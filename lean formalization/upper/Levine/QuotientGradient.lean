import Levine.PhysicalCycleSigns
import Levine.PhysicalEdgeEquations
import Levine.GradientScreen

/-! A single list of pivot slots can be chosen from the quotient chart,
before the physical graph is known. The signed coefficients depend on the
graph, but each coefficient on the specified support is a unit and all of
them work for every coloring. -/

namespace Levine.QuotientGradient

open Anchor CutSpace QuotientBridge GradientScreen PhysicalEdgeEquations
open RankSeven.Ambient RankEight.Fourier PhysicalCutMasks
open GraphicMinor.Codes (Code vector word)
open private edge_pair from Levine.PhysicalCutEdgeColumns
open scoped BigOperators

private theorem readSum {d : ℕ} {α : Type*} (x : Quotient.Cube d) (f : α → Code d) (l : List α) :
    pairing x (vector (combine f l)) = (l.map fun a => pairing x (vector (f a))).sum := by
  induction l with
  | nil => simp [combine, GraphicMinor.Codes.vector, pairing, Quotient.dot]
  | cons a l ih => simp [combine, GraphicMinor.Codes.vector_xor, map_add, ih]

private theorem readCut {r k n : ℕ} (i j : Point → Fin n)
    (image : LinearMap.range (projected i j) = SpaceCensus.decode (SpaceCensus.Archive.basis r k))
    (x : Observations n) : ∃ u : Quotient.Cube (r+4), ∀ v : Slot,
      pairing u (vector (column r k v)) = x (i (numbered v)) + x (j (numbered v)) := by
  have inside : cutMap i j x ∈ LinearMap.range (packed r k) :=
    (packed_range _).mpr (image ▸ LinearMap.mem_range_self (projected i j) x)
  obtain ⟨u, hu⟩ := inside
  refine ⟨u,fun v => ?_⟩
  have h := edge_pair (field (r := r) k) (field_read k) v (word u)
  simp only [GraphicMinor.Codes.vector_word, hu] at h
  exact (show pairing u (vector (column r k v)) = pairing (vector (column r k v)) u by
    simp [pairing,Quotient.dot,mul_comm]).trans h

def sign (b : Bool) : ℤ := if b then -1 else 1

private theorem sign_mul (b : Bool) (x : ℤ) : sign b * x = if b then -x else x := by
  cases b <;> simp [sign]

private theorem sign_square (b : Bool) : sign b * sign b = 1 := by cases b <;> decide

private theorem along {r k n d : ℕ} (i j : Point → Fin n)
    (image : LinearMap.range (projected i j) = SpaceCensus.decode (SpaceCensus.Archive.basis r k))
    (piv : Fin d → Slot) (v : Slot) (s : Finset (Fin d))
    (decomp : column r k v = combine (fun t => column r k (piv t)) s.toList) :
    ∃ coeff : Fin d → ℤ, (∀ t, |coeff t| = if t ∈ s then 1 else 0) ∧
      ∀ z : Fin n → ℤ, z (i (numbered v)) - z (j (numbered v)) =
        ∑ h, coeff h * (z (i (numbered (piv h))) - z (j (numbered (piv h)))) := by
  classical
  let atSlot (t : Slot) := (i (numbered t), j (numbered t))
  let edge : Option (Fin d) → Fin n × Fin n := fun t => atSlot (t.elim v piv)
  let l := none :: s.toList.map some
  have nd : l.Nodup := by
    simp [l, List.Nodup.map (Option.some_injective _) s.nodup_toList]
  have closed : PhysicalCycleSigns.Closed (l.map edge) := by
    intro x
    obtain ⟨u, read⟩ := readCut i j image x
    have eq : pairing u (vector (PhysicalEdgeEquations.column r k v)) =
        pairing u (vector (combine (fun t => PhysicalEdgeEquations.column r k (piv t)) s.toList)) :=
      congrArg (fun w => pairing u (vector w)) decomp
    rw [readSum, read] at eq
    simp only [read] at eq
    change (x (i (numbered v))+x (j (numbered v))) +
        (((s.toList.map some).map edge).map (fun p => x p.1 + x p.2)).sum = 0
    simp only [List.map_map, Function.comp_def, edge, Option.elim_some, atSlot]
    rw [←eq]
    exact (by decide : ∀ y : Bit, y+y = 0) _
  obtain ⟨flip, eq⟩ := PhysicalCycleSigns.signed edge l nd closed
  let c (t : Fin d) := if t ∈ s then -sign (flip none) * sign (flip (some t)) else 0
  refine ⟨c,fun t => ?_,fun z => ?_⟩
  · by_cases ht : t ∈ s <;> cases h : flip none <;> cases h' : flip (some t) <;> simp [c,ht,h,h',sign]
  · let grad (t : Slot) := z (i (numbered t)) - z (j (numbered t))
    have h := eq z
    simp only [l,List.map_cons,List.sum_cons,←sign_mul,List.map_map,Function.comp_def,
      edge,Option.elim_none,Option.elim_some,PhysicalCycleSigns.flow,atSlot, Finset.sum_map_toList] at h
    change sign (flip none)*grad v + (∑ t ∈ s, sign (flip (some t))*grad (piv t)) = 0 at h
    change grad v = ∑ t, c t * grad (piv t)
    calc
      grad v = (-sign (flip none)) * (∑ t ∈ s, sign (flip (some t))*grad (piv t)) := by
        have hh := congrArg (fun a : ℤ => sign (flip none) * a) h
        simpa only [mul_add,←mul_assoc,sign_square,one_mul,mul_zero,add_eq_zero_iff_eq_neg,
          neg_mul] using hh
      _ = _ := by simp [Finset.mul_sum,c,ite_mul,mul_assoc]

/-- The physical coefficient array is an integer signing of the binary
dependencies on the displayed pivots. The pivot list can be used at
the full quotient rank even when the actual cut space has smaller rank. -/
theorem exists_basis {r k n d : ℕ} (i j : Point → Fin n)
    (image : LinearMap.range (projected i j) = SpaceCensus.decode (SpaceCensus.Archive.basis r k))
    (piv : Fin d → Slot) (s : Slot → Finset (Fin d))
    (rows : ∀ v, PhysicalEdgeEquations.column r k v =
      combine (fun t => PhysicalEdgeEquations.column r k (piv t)) (s v).toList) :
    ∃ B : GradientScreen.Basis d, B.pivot = numbered ∘ piv ∧ B.represents i j ∧
      ∀ v t, |B.coeff (numbered v) t| = if t ∈ s v then 1 else 0 := by
  choose coeff supports exactRows using fun v => along i j image piv v (s v) (rows v)
  let B : GradientScreen.Basis d := ⟨numbered ∘ piv,fun v => coeff (numbered.symm v)⟩
  refine ⟨B,rfl,?_,fun v t => by simpa only [B, Equiv.symm_apply_apply] using supports v t⟩
  intro v h
  let z (a : Fin n) : ℤ := if h=a then 1 else 0
  simpa only [B,Function.comp_apply,Equiv.apply_symm_apply,GradientScreen.incidence,z] using exactRows (numbered.symm v) z

end Levine.QuotientGradient
