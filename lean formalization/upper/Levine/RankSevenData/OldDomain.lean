import Levine.RankSevenData.GluePhysical
import Levine.RankSevenData.GlueCost

/-! A nonzero frequency supported on the marked paths cannot vanish on all
physical cuts. Removing these frequencies from the search domain can suffice
to price a signed graph before its exterior endpoints are specified. -/

namespace Levine.RankSeven.OldDomain

open Anchor CutSpace Quotient QuotientBridge GraphicMinor RankEight.Fourier SpaceCensus
open LowSigned CoreProfile SpaceCensus.Packed Finset
open scoped BigOperators Classical
open private FrequencyTree.sound from Levine.RankSevenFrequencyTree

def domain (banned : List Code) := FrequencyTree.startMask &&& (fullMask ^^^ SumFree.excMask banned)

theorem bound {T : Submodule Bit Q} (cover : T ⊔ LinearMap.range (Ambient.formal 7) = ⊤)
    (banned : List Code) (absent : ∀ v ∈ banned,vector v ∉ orthogonal T)
    (q : List ℕ) (offset limit : ℕ) (tree : FrequencyTree.Tree)
    (ok : FrequencyTree.check q offset (domain banned) limit [0] tree = true) :
    (∑ x : orthogonal T, FrequencyTree.score q offset x.val) ≤ limit := by
  apply FrequencyTree.sound cover tree q offset (domain banned) limit [0] _ _ ok
  · intro v hv
    have hv' : v = 0 := by simpa using hv
    subst v
    exact (show vector (0:Code)=(0:Q) by decide) ▸ (orthogonal T).zero_mem
  · intro x
    have miss : encoded x.val ∉ banned := fun h => absent _ h (by simpa only [vector_encoded] using x.property)
    have start := GlueCost.admissible cover x
    simp [domain,Nat.testBit_and,Nat.testBit_xor,at_fullMask,SumFree.mask_mem,miss,start]

end Levine.RankSeven.OldDomain
