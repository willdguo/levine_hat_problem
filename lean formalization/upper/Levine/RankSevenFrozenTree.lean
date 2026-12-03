import Levine.RankSevenFrequencyTree

/-! Marked cycles force specified frequencies into the physical annihilator.
Their known translations can be taken before the first case split of the
frequency tree. This bounds all possible completions at once. -/

namespace Levine.RankSeven.FrequencyTree

open Anchor Quotient RankEight.Fourier SpaceCensus SpaceCensus.Packed Finset
open scoped BigOperators Classical
open private sound add_word from Levine.RankSevenFrequencyTree

def checkPresent (q : Planes) (offset domain limit : ℕ) (known : List Code) (t : Tree) : List Code→Bool
  | [] => check q offset domain limit known t
  | z::zs => checkPresent (shifted q z) (2*offset) (domain &&& shift z domain) (2*limit) (doubled known z) t zs

private theorem soundPresent {T : Submodule Bit Q} (cover : T⊔LinearMap.range (Ambient.formal 7)=⊤)
    (t : Tree) (zs : List Code) (q : Planes) (offset domain limit : ℕ) (known : List Code)
    (forced : ∀ z∈zs,vector z∈orthogonal T) (inside : ∀ z∈known,vector z∈orthogonal T)
    (valid : ∀ x : orthogonal T,domain.testBit (encoded x.val).val=true)
    (ok : checkPresent q offset domain limit known t zs=true) :
    (∑ x : orthogonal T,score q offset x.val)≤limit := by
  induction zs generalizing q offset domain limit known with
  | nil => exact sound cover t q offset domain limit known inside valid ok
  | cons z zs ih =>
    have mem := forced z (List.mem_cons_self ..)
    let u : orthogonal T := ⟨vector z,mem⟩
    have kin : ∀ v∈doubled known z,vector v∈orthogonal T := by
      intro v hv
      rcases List.mem_append.mp hv with h|h
      · exact inside _ h
      · obtain ⟨e,he,rfl⟩ := List.mem_map.mp h
        rw [vector_xor]
        exact (orthogonal T).add_mem (inside e he) mem
    have dom (x : orthogonal T) : (domain &&& shift z domain).testBit (encoded x.val).val=true := by
      rw [Nat.testBit_and,valid,shift_bit,←add_word]
      exact valid (x+u)
    have pay := ih _ _ _ _ _ (fun v h=>forced v (List.mem_cons_of_mem _ h)) kin dom ok
    have move (x : orthogonal T) : score (shifted q z) (2*offset) x.val =
        score q offset x.val + score q offset (x+u).val := by
      simp only [score,shifted,GradientPacked.plus_value,value_shift,←add_word,Nat.cast_add,Nat.cast_mul,Nat.cast_ofNat]
      change _ = _ + ((value q (encoded (x.val+vector z)):ℤ)-_)
      ring
    have again := Equiv.sum_comp (Equiv.addRight u) (fun x : orthogonal T=>score q offset x.val)
    change (∑ x : orthogonal T,score q offset (x+u).val)=_ at again
    simp only [move,sum_add_distrib,again,Nat.cast_mul,Nat.cast_ofNat] at pay
    omega

theorem with_present {T : Submodule Bit Q} (cover : T⊔LinearMap.range (Ambient.formal 7)=⊤)
    (zs : List Code) (forced : ∀ z∈zs,vector z∈orthogonal T)
    {q : Planes} {offset limit : ℕ} (t : Tree) (ok : checkPresent q offset startMask limit [0] t zs=true) :
    (∑ x : orthogonal T,score q offset x.val)≤limit := by
  apply soundPresent cover t zs q offset startMask limit [0] forced _ _ ok
  · intro v hv
    have h : v=0 := by simpa using hv
    subst v
    exact (show vector (0:Code)=(0:Q) by decide) ▸ (orthogonal T).zero_mem
  · intro x
    by_cases hz : Ambient.syndrome (r:=7) x.val=0
    · have h : x=(0:orthogonal T) := Ambient.syndrome_injective T cover
        (hz.trans (show (0:Fin 16)=Ambient.syndrome (r:=7) (0:Q) by decide))
      subst x
      have enc : encoded (0:Q)=0 := Fin.ext (by simp [encoded,encode])
      simp [startMask,enc]
    · simp [startMask,Nat.testBit_or,Nat.testBit_xor,Caps.scope_at,at_fullMask,hz]

end Levine.RankSeven.FrequencyTree
