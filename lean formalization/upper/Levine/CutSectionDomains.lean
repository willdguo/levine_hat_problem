import Levine.RankSevenPacked
import Levine.WeightedCuts

/-! When the physical cuts and the four formal characters span the
ambient space, the first four bits of an annihilating character determine
it uniquely. Its remaining bits therefore form an additive function on a
subspace of the four-bit cube. This permits two finite tests. Two proposed
values must support the value at their sum, and assigning a proposed value
must leave enough room for the strict Fourier inequality. -/

namespace Levine.CutSectionDomains

open Anchor CutSpace Quotient QuotientBridge SpaceCensus RankSeven.Ambient
open RankEight.Fourier FourSubspaces Finset
open private zero_mem add_mem from Levine.FourSubspaces
open scoped BigOperators Classical

abbrev Syndrome := FourSubspaces.Code

theorem syndrome_add {r : ℕ} (x y : Cube (r+4)) :
    syndrome (x+y)=FourSubspaces.xor (syndrome x) (syndrome y) :=
  (by decide +kernel : ∀ a b : Four,fourCode (a+b)=FourSubspaces.xor (fourCode a) (fourCode b))
    (low x) (low y)

structure Section {r : ℕ} (p : FourSubspaces.Index) (T : Submodule Bit (Cube (r+4))) where
  atSyndrome : Syndrome → orthogonal T
  read : ∀ s, has p s=true → syndrome (atSyndrome s).val=s
  zero : atSyndrome 0=0
  add : ∀ s t,has p s=true → has p t=true →
    atSyndrome (FourSubspaces.xor s t)=atSyndrome s+atSyndrome t
  all : ∀ z : orthogonal T,has p (syndrome z.val)=true ∧ atSyndrome (syndrome z.val)=z

theorem exists_section {r : ℕ} (T : Submodule Bit (Cube (r+4)))
    (span : T⊔LinearMap.range (formal r)=⊤) : ∃ p,Nonempty (Section p T) := by
  classical
  obtain ⟨p,hp⟩ := syndrome_image T
  let choose (s : Syndrome) : orthogonal T := if h : has p s=true then Classical.choose ((hp s).mp h) else 0
  have reads (s : Syndrome) (hs : has p s=true) : syndrome (choose s).val=s := by
    simp only [choose,dif_pos hs]; exact Classical.choose_spec ((hp s).mp hs)
  have unique := syndrome_injective T span
  refine ⟨p,⟨choose,reads,unique (reads 0 (zero_mem p)),?_,?_⟩⟩
  · intro s t hs ht
    apply unique
    change syndrome (choose (FourSubspaces.xor s t)).val=syndrome ((choose s).val+(choose t).val)
    rw [reads _ (add_mem p s t hs ht),syndrome_add,reads s hs,reads t ht]
  · intro z
    have hz := (hp _).mpr ⟨z,rfl⟩
    exact ⟨hz,unique (reads _ hz)⟩

theorem Section.sum {r : ℕ} {p : FourSubspaces.Index} {T : Submodule Bit (Cube (r+4))}
    (S : Section p T) (f : Cube (r+4) → ℤ) :
    (∑ z : orthogonal T,f z.val)=∑ s ∈ (univ.filter fun s => has p s=true), f (S.atSyndrome s).val := by
  classical
  let A : Finset Syndrome := univ.filter fun s => has p s=true
  have rows : (univ : Finset (orthogonal T)).image (fun z => syndrome z.val)=A := by
    ext s
    simp only [A,mem_image,mem_univ,true_and,mem_filter]
    constructor
    · rintro ⟨z,rfl⟩; exact (S.all z).1
    · intro h;exact ⟨_,S.read s h⟩
  have inj : Function.Injective (fun z : orthogonal T => syndrome z.val) := fun x y eq =>
    (S.all x).2.symm.trans ((congrArg S.atSyndrome eq).trans (S.all y).2)
  change _=∑ s∈A,f (S.atSyndrome s).val
  rw [←rows,sum_image (fun _ _ _ _ e => inj e)]
  exact sum_congr rfl (fun x _ => by rw [(S.all x).2])

/-- A linear relation on two syndrome fibers may remove an unsupported
candidate. The actual tail has the two actual tails as witnesses. -/
theorem Section.support {r : ℕ} {p : FourSubspaces.Index} {T : Submodule Bit (Cube (r+4))}
    (S : Section p T) (allowed : Syndrome → Set (Cube r))
    (inside : ∀ s,has p s=true → tail (S.atSyndrome s).val∈allowed s)
    (s t : Syndrome) (hs : has p s=true) (ht : has p t=true) :
    ∃ b∈allowed t,tail (S.atSyndrome s).val+b∈allowed (FourSubspaces.xor s t) := by
  refine ⟨_,inside t ht,?_⟩
  have h := inside _ (add_mem p s t hs ht)
  rw [S.add s t hs ht] at h
  exact h

/-- Fixing one value replaces the upper bound for that syndrome by its
actual contribution. All other syndromes retain their separate bounds. -/
theorem required_at {I : Type*} [DecidableEq I] (ids : Finset I) (actual upper : I → ℤ)
    (threshold : ℤ) (high : threshold<∑ j∈ids,actual j) (cap : ∀ j∈ids,actual j≤upper j)
    (i : I) (hi : i∈ids) : threshold+upper i < actual i+∑ j∈ids,upper j := by
  have le := sum_le_sum (s:=ids.erase i) (fun j hj => cap j (mem_of_mem_erase hj))
  have eq₁ := ids.sum_erase_add actual hi
  have eq₂ := ids.sum_erase_add upper hi
  omega

end Levine.CutSectionDomains
