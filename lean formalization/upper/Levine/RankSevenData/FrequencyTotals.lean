import Levine.RankSevenFrequencyTree
import Levine.CutSpectrum

/-! For an exact physical annihilator at most sixteen Fourier terms remain.
After checking the complete list of their eleven-bit indices, negative
coefficients may be included with their signs. -/

namespace Levine.RankSeven.FrequencyTotals

open Anchor Quotient RankEight.Fourier SpaceCensus SpaceCensus.Packed Finset
open scoped BigOperators Classical

private theorem sum_list {α : Type*} [DecidableEq α] (g : α→ℤ) (l : List α) (nd : l.Nodup) :
    (∑ x∈l.toFinset,g x)=(l.map g).sum := by
  induction l with
  | nil => simp
  | cons u l ih =>
    obtain ⟨ne,tail⟩:=List.nodup_cons.mp nd
    simp [ne,ih tail]

theorem sum_exact (T : Submodule Bit Q) (g : Q→ℤ) (xs : List Code) (nd : xs.Nodup)
    (exact_ : ∀ v : Code,v∈xs ↔ vector v∈orthogonal T) :
    (∑ x : orthogonal T,g x.val) = (xs.map (fun v=>g (vector v))).sum := by
  let e (x : orthogonal T):=encoded x.val
  have inj : Function.Injective e := by
    intro a b h
    exact Subtype.ext (by simpa only [e,vector_encoded] using congrArg vector h)
  have all : univ.image e=xs.toFinset := by
    ext v
    simp only [mem_image,mem_univ,true_and,List.mem_toFinset,exact_]
    constructor
    · rintro ⟨x,h⟩
      rw [←h]
      simpa only [e,vector_encoded] using x.property
    · exact fun h=>⟨⟨vector v,h⟩,encoded_vector v⟩
  calc
    (∑ x : orthogonal T,g x.val) = ∑ x : orthogonal T,g (vector (e x)) := by simp only [e,vector_encoded]
    _ = ∑ v∈univ.image e,g (vector v) := (sum_image (s:=univ) (g:=e) (f:=fun v=>g (vector v)) (fun _ _ _ _ h=>inj h)).symm
    _ = _ := all ▸ sum_list _ xs nd

theorem unweighted (T : Submodule Bit Q) (p q : List ℕ) (offset : ℕ)
    (law : ∀ x,FrequencyTree.score q offset x=coefficient (fun z=>(value p (encoded z):ℤ)) x)
    (xs : List Code) (nd : xs.Nodup) (exact_ : ∀ v : Code,v∈xs ↔ vector v∈orthogonal T)
    (small : (xs.map (fun v=>(value q v:ℤ)-offset)).sum≤12288) :
    (∑ x:T,(value p (encoded x.val):ℤ))≤6*(Fintype.card T:ℤ) := by
  have cap:=sum_exact T (FrequencyTree.score q offset) xs nd exact_
  have vals (v : Code) : FrequencyTree.score q offset (vector v)=(value q v:ℤ)-offset := by
    simp only [FrequencyTree.score,encoded_vector]
  simp only [vals,law] at cap
  by_contra! high
  have needed:=required T (fun z=>(value p (encoded z):ℤ)) high
  rw [cap] at needed
  norm_num at needed
  exact (not_lt_of_ge small) needed

theorem mean (T : Submodule Bit Q) (p q : List ℕ) (offset N : ℕ)
    (law : ∀ x,FrequencyTree.score q offset x=coefficient (fun z=>(value p (encoded z):ℤ)) x)
    (xs : List Code) (nd : xs.Nodup) (exact_ : ∀ v : Code,v∈xs ↔ vector v∈orthogonal T)
    (small : 5*(xs.map (fun v=>(value q v:ℤ)-offset)).sum≤16*(N:ℤ)*2048) :
    5*(∑ x:T,(value p (encoded x.val):ℤ))≤16*(Fintype.card T:ℤ)*N := by
  let g (z : Q) : ℤ:=value p (encoded z)
  have cap:=sum_exact T (FrequencyTree.score q offset) xs nd exact_
  have vals (v : Code) : FrequencyTree.score q offset (vector v)=(value q v:ℤ)-offset := by
    simp only [FrequencyTree.score,encoded_vector]
  simp only [vals,law] at cap
  by_contra! high
  have large : (16*(N:ℤ))*(Fintype.card T)<5*∑ x:T,g x.val := by
    rw [show (16*(N:ℤ))*(Fintype.card T)=16*(Fintype.card T:ℤ)*N by ring]
    exact high
  letI:=CutSpectrum.dualFintype (V:=Q)
  let e : orthogonal T ≃ T.dualAnnihilator:=dual.toEquiv.subtypeEquiv (fun _=>Iff.rfl)
  have req:=(CutSpectrum.mean_test T g (16*N) 5).mp large
  have eq:=Equiv.sum_comp e (fun v:T.dualAnnihilator=>CutSpectrum.coefficient g v.val)
  have id (x:orthogonal T) : CutSpectrum.coefficient g (e x).val=coefficient g x.val := rfl
  rw [←eq] at req
  simp only [id,show Fintype.card Q=2048 by simp [Q,Cube,show Fintype.card Bit=2 by decide]] at req
  have upper : 5*(∑ x:orthogonal T,coefficient g x.val)≤16*(N:ℤ)*2048 := by
    rw [show (∑ x:orthogonal T,coefficient g x.val)=_ from cap];exact small
  have incompatible (u v : Fintype (orthogonal T))
      (lo : 16*(N:ℤ)*2048<5*∑ x∈@univ (orthogonal T) u,coefficient g x.val)
      (hi : 5*(∑ x∈@univ (orthogonal T) v,coefficient g x.val)≤16*(N:ℤ)*2048) : False := by
    cases Subsingleton.elim u v;exact (not_lt_of_ge hi) lo
  exact incompatible _ _ req upper

end Levine.RankSeven.FrequencyTotals
