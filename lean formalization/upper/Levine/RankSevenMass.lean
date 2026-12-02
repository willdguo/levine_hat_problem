import Levine.RankSevenDistance
import Levine.RankSevenAmbient
import Levine.RankSevenTotalPrice
import Levine.Bipartite

/-! Exact ordinary leader masses of the 37 rank-seven quotient rows.
For the two rows of mass 446 the improved physical distance test excludes
every cut lift and every orientation. -/

namespace Levine.RankSeven

open Anchor CutSpace QuotientBridge FiniteGame SpaceCensus Finset
open scoped Classical BigOperators
open private membersEquiv from Levine.Quotient.CensusCode

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 12000000

def rowMass : Fin 37→ℕ :=
  ![412,428,426,446,432,416,442,444,440,446,436,440,432,424,432,436,424,432,440,
    440,432,372,428,432,428,428,436,444,436,444,444,444,428,432,444,444,436]

private theorem numeric : ∀ k : Fin 37,
    Packed.value (Packed.costPlanes (Archive.basis 7 k.val)) 0=rowMass k := by decide +kernel

theorem mass_table (k : Fin 37) : mass (decode (Archive.basis 7 k.val))=rowMass k := by
  let b := Archive.basis 7 k.val
  have hr := pivotRank_sound (Archive.dims7 k.val (Nat.zero_le _) k.isLt)
  rw [CensusLayers.pivot_rows] at hr
  have sum : mass (decode b) = (cost b : ℤ) := by
    rw [mass,←(membersEquiv b).sum_comp (fun q : decode b=>Quotient.leader q.val)]
    change (∑ q : {w : Code // w∈items b}, Quotient.leader (vector q.val))=_
    simp only [leader_vector,cost,Nat.cast_sum]
    exact (sum_subtype (items b) (fun _=>Iff.rfl) (fun w=>(Quotient.leaderNat w.val : ℤ))).symm
  rw [sum,←Packed.raw_zero b hr,←Packed.cost_value]
  exact congrArg Nat.cast (numeric k)

theorem physical_rank {n : ℕ} (i j : Point→Fin n) (k : Fin 37)
    (image : LinearMap.range (projected i j)=decode (Archive.basis 7 k.val)) :
    let p := Module.finrank Bit (LinearMap.range (cutMap i j))
    7≤p ∧ p≤11 := by
  let S := LinearMap.range (cutMap i j)
  let R := decode (Archive.basis 7 k.val)
  let G := coordinates.comp S.subtype
  have eq : LinearMap.range G=R := by
    change LinearMap.range G=decode (Archive.basis 7 k.val)
    rw [←image]; ext q
    constructor
    · rintro ⟨⟨_,a,rfl⟩,rfl⟩;exact ⟨a,rfl⟩
    · rintro ⟨a,rfl⟩;exact ⟨⟨_,LinearMap.mem_range_self _ a⟩,rfl⟩
  have lo := G.finrank_range_le
  rw [eq,show Module.finrank Bit R=7 from Ambient.seven_rank k] at lo
  have sub : S≤LinearMap.range (Ambient.packed 7 k.val) := by
    rintro _ ⟨x,rfl⟩;apply (Ambient.packed_range _).mpr
    exact image ▸ LinearMap.mem_range_self _ x
  have hi := (Submodule.finrank_mono sub).trans (Ambient.packed 7 k.val).finrank_range_le
  exact ⟨lo,by simpa only [Quotient.Cube,Module.finrank_pi,Fintype.card_fin] using hi⟩

theorem price_mass {n : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 k.val))
    (heavy : 446≤rowMass k) : VisibleCensus.priceCheck d (fun _=>1) := by
  apply price_of_total
  intro f
  by_cases odd : ¬∃ side : Fin n→Bool,∀ v,side (d.first v)≠side (d.second v)
  · by_contra! high
    have screen := strict_distance d.first d.second f d.distinct odd high
    dsimp only at screen
    rw [image,Ambient.seven_rank k,mass_table] at screen
    let p := Module.finrank Bit (LinearMap.range (cutMap d.first d.second))
    have size := physical_rank _ _ k image
    change 7≤p ∧ p≤11 at size
    have reject : ∀ u : Fin 12, 7≤u.val →
        7*((2^u.val : ℕ) : ℤ) ≤ 2*(((2^(u.val-7) : ℕ) : ℤ)*446+8+max 0 (8*((u.val : ℤ)+1)-60)) := by decide
    have bad := reject ⟨p,by omega⟩ size.1
    have bound : ((2^(p-7):ℕ):ℤ)*446≤((2^(p-7):ℕ):ℤ)*(rowMass k : ℤ) :=
      mul_le_mul_of_nonneg_left (by exact_mod_cast heavy) (by positivity)
    change 2*(((2^(p-7):ℕ):ℤ)*(rowMass k : ℤ)+8+max 0 (8*((p:ℤ)+1)-60))<7*((2^p:ℕ):ℤ) at screen
    linarith only [screen,bad,bound]
  · push_neg at odd
    obtain ⟨s,hs⟩ := odd
    exact (total_le_hits _ _ _).trans (bipartite_sum d.first d.second s hs)

theorem rows_three_nine {n : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37)
    (row : k=3 ∨ k=9)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 k.val)) :
    VisibleCensus.priceCheck d (fun _=>1) := by
  apply price_mass d k image
  rcases row with rfl|rfl <;> decide

end Levine.RankSeven
