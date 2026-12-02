import Levine.RankSevenMass
import Levine.Quotient.Archive.Dims6

/-! A graph's quotient dimension determines a five-integer interval for
the dimension of its cut space. If its quotient already has a large
sum of Hamming distances, the cost of the zero cut and the vertex stars
rules out every dimension in that interval. -/

namespace Levine.PhysicalLeaderMass

open Anchor CutSpace QuotientBridge FiniteGame SpaceCensus RankSeven Finset
open scoped Classical BigOperators
open private membersEquiv from Levine.Quotient.CensusCode

theorem packed_mass {r k : ℕ} (ok : Archive.rankTest r k=true) :
    mass (decode (Archive.basis r k))=(Packed.value (Packed.costPlanes (Archive.basis r k)) 0 : ℤ) := by
  let b := Archive.basis r k
  have h := pivotRank_sound ok
  rw [CensusLayers.pivot_rows] at h
  have sum : mass (decode b)=(cost b : ℤ) := by
    rw [mass,←(membersEquiv b).sum_comp (fun q : decode b => Quotient.leader q.val)]
    change (∑ q : {w : Code // w∈items b},Quotient.leader (vector q.val))=_
    simp only [leader_vector,cost,Nat.cast_sum]
    exact (sum_subtype (items b) (fun _ => Iff.rfl) (fun w => (Quotient.leaderNat w.val : ℤ))).symm
  rw [sum,←Packed.raw_zero b h,←Packed.cost_value]

theorem cut_dimension {r k n : ℕ} (i j : Point → Fin n)
    (im : LinearMap.range (projected i j)=decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k))=r) :
    let p := Module.finrank Bit (LinearMap.range (cutMap i j))
    r≤p ∧ p≤r+4 := by
  let S := LinearMap.range (cutMap i j)
  let G := coordinates.comp S.subtype
  have eq : LinearMap.range G=decode (Archive.basis r k) := by
    rw [←im]
    ext q
    constructor
    · rintro ⟨⟨_,a,rfl⟩,rfl⟩;exact ⟨a,rfl⟩
    · rintro ⟨a,rfl⟩;exact ⟨⟨_,LinearMap.mem_range_self _ a⟩,rfl⟩
  have lo := G.finrank_range_le
  rw [eq,rank] at lo
  have sub : S≤LinearMap.range (Ambient.packed r k) := by
    rintro _ ⟨a,rfl⟩
    apply (Ambient.packed_range _).mpr
    exact im ▸ LinearMap.mem_range_self _ a
  have hi := (Submodule.finrank_mono sub).trans (Ambient.packed r k).finrank_range_le
  exact ⟨lo,by simpa only [Quotient.Cube,Module.finrank_pi,Fintype.card_fin] using hi⟩

theorem price {r k n : ℕ} (d : Levine.Catalogue.Diagram n)
    (im : LinearMap.range (projected d.first d.second)=decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k))=r)
    (bound : ℤ) (heavy : bound≤mass (decode (Archive.basis r k)))
    (test : ∀ p : ℕ,r≤p → p≤r+4 →
      7*((2^p : ℕ):ℤ)≤2*(((2^(p-r):ℕ):ℤ)*bound+8+max 0 (8*((p:ℤ)+1)-60))) :
    VisibleCensus.priceCheck d (fun _=>1) := by
  apply price_of_total
  intro f
  by_cases odd : ¬∃ side : Fin n→Bool,∀ v,side (d.first v)≠side (d.second v)
  · by_contra! high
    have screen := strict_distance d.first d.second f d.distinct odd high
    dsimp only at screen
    rw [im,rank] at screen
    let p := Module.finrank Bit (LinearMap.range (cutMap d.first d.second))
    have dim := cut_dimension _ _ im rank
    have bad := test p dim.1 dim.2
    have factor := mul_le_mul_of_nonneg_left heavy (by positivity : 0≤((2^(p-r):ℕ):ℤ))
    change 2*(((2^(p-r):ℕ):ℤ)*mass (decode (Archive.basis r k))+8+max 0 (8*((p:ℤ)+1)-60))<7*((2^p:ℕ):ℤ) at screen
    linarith only [screen,bad,factor]
  · push_neg at odd
    obtain ⟨s,hs⟩ := odd
    exact (total_le_hits _ _ _).trans (bipartite_sum d.first d.second s hs)

end Levine.PhysicalLeaderMass
