import Levine.RankSevenRowCover
import Levine.RankSevenData.R06M00
import Levine.RankSevenData.R07M00
import Levine.RankSevenData.R08M00
import Levine.RankSevenData.R11M00
import Levine.RankSevenData.R11M03
import Levine.RankSevenData.R19M00
import Levine.RankSevenData.R27M00
import Levine.RankSevenData.R29M00
import Levine.RankSevenData.R30M00
import Levine.RankSevenData.R31M00
import Levine.RankSevenData.R34M00
import Levine.RankSevenData.R35M00

/-! Complete cut-space and exterior-price checks for fourteen of the
37 rank-seven quotient representatives. -/

namespace Levine.RankSeven.ShortRows

open Anchor CutSpace QuotientBridge SpaceCensus Finset
open scoped BigOperators
set_option maxRecDepth 32768
set_option maxHeartbeats 16000000
set_option exponentiation.threshold 4096

private def Small (k : Fin 37) (p : FourSubspaces.Index) (a : Fin 12) : Prop :=
  2*(((2^(a.val-7):ℕ):ℤ)*(rowMass k:ℤ)+8+max 0 (8*((a.val:ℤ)+1)-60))<7*((2^a.val:ℕ):ℤ)

private def Budget (p : FourSubspaces.Index) (m : Fin 16) (c : Fin 16→ℤ) : Prop :=
  5*(∑ w∈Spectrum.syndromes p,c w)≤BitScores.threshold m*2048

private instance (k p a) : Decidable (Small k p a) := by unfold Small;infer_instance
private instance (p m c) : Decidable (Budget p m c) := by unfold Budget;infer_instance

private theorem tested6 : ∀ (p : FourSubspaces.Index) (a : Fin 12),7≤a.val →
    (Spectrum.syndromes p).card*2^a.val=2048 → Small 6 p a →
    Budget p 0 Data.R06M00.upper := by decide +kernel

theorem cover6 : RowCover 6 := by
  intro p a lo size dist
  exact ⟨0,Data.R06M00.upper,Data.R06M00.certificate,tested6 p a lo size dist⟩

private theorem tested7 : ∀ (p : FourSubspaces.Index) (a : Fin 12),7≤a.val →
    (Spectrum.syndromes p).card*2^a.val=2048 → Small 7 p a →
    Budget p 0 Data.R07M00.upper := by decide +kernel

theorem cover7 : RowCover 7 := by
  intro p a lo size dist
  exact ⟨0,Data.R07M00.upper,Data.R07M00.certificate,tested7 p a lo size dist⟩

private theorem tested8 : ∀ (p : FourSubspaces.Index) (a : Fin 12),7≤a.val →
    (Spectrum.syndromes p).card*2^a.val=2048 → Small 8 p a →
    Budget p 0 Data.R08M00.upper := by decide +kernel

theorem cover8 : RowCover 8 := by
  intro p a lo size dist
  exact ⟨0,Data.R08M00.upper,Data.R08M00.certificate,tested8 p a lo size dist⟩

private theorem tested11 : ∀ (p : FourSubspaces.Index) (a : Fin 12),7≤a.val →
    (Spectrum.syndromes p).card*2^a.val=2048 → Small 11 p a →
    Budget p 0 Data.R11M00.upper ∨ Budget p 3 Data.R11M03.upper := by decide +kernel

theorem cover11 : RowCover 11 := by
  intro p a lo size dist
  rcases tested11 p a lo size dist with first|second
  · exact ⟨0,Data.R11M00.upper,Data.R11M00.certificate,first⟩
  · exact ⟨3,Data.R11M03.upper,Data.R11M03.certificate,second⟩

private theorem tested19 : ∀ (p : FourSubspaces.Index) (a : Fin 12),7≤a.val →
    (Spectrum.syndromes p).card*2^a.val=2048 → Small 19 p a →
    Budget p 0 Data.R19M00.upper := by decide +kernel

theorem cover19 : RowCover 19 := by
  intro p a lo size dist
  exact ⟨0,Data.R19M00.upper,Data.R19M00.certificate,tested19 p a lo size dist⟩

private theorem tested27 : ∀ (p : FourSubspaces.Index) (a : Fin 12),7≤a.val →
    (Spectrum.syndromes p).card*2^a.val=2048 → Small 27 p a →
    Budget p 0 Data.R27M00.upper := by decide +kernel

theorem cover27 : RowCover 27 := by
  intro p a lo size dist
  exact ⟨0,Data.R27M00.upper,Data.R27M00.certificate,tested27 p a lo size dist⟩

private theorem tested29 : ∀ (p : FourSubspaces.Index) (a : Fin 12),7≤a.val →
    (Spectrum.syndromes p).card*2^a.val=2048 → Small 29 p a →
    Budget p 0 Data.R29M00.upper := by decide +kernel

theorem cover29 : RowCover 29 := by
  intro p a lo size dist
  exact ⟨0,Data.R29M00.upper,Data.R29M00.certificate,tested29 p a lo size dist⟩

private theorem tested30 : ∀ (p : FourSubspaces.Index) (a : Fin 12),7≤a.val →
    (Spectrum.syndromes p).card*2^a.val=2048 → Small 30 p a →
    Budget p 0 Data.R30M00.upper := by decide +kernel

theorem cover30 : RowCover 30 := by
  intro p a lo size dist
  exact ⟨0,Data.R30M00.upper,Data.R30M00.certificate,tested30 p a lo size dist⟩

private theorem tested31 : ∀ (p : FourSubspaces.Index) (a : Fin 12),7≤a.val →
    (Spectrum.syndromes p).card*2^a.val=2048 → Small 31 p a →
    Budget p 0 Data.R31M00.upper := by decide +kernel

theorem cover31 : RowCover 31 := by
  intro p a lo size dist
  exact ⟨0,Data.R31M00.upper,Data.R31M00.certificate,tested31 p a lo size dist⟩

private theorem tested34 : ∀ (p : FourSubspaces.Index) (a : Fin 12),7≤a.val →
    (Spectrum.syndromes p).card*2^a.val=2048 → Small 34 p a →
    Budget p 0 Data.R34M00.upper := by decide +kernel

theorem cover34 : RowCover 34 := by
  intro p a lo size dist
  exact ⟨0,Data.R34M00.upper,Data.R34M00.certificate,tested34 p a lo size dist⟩

private theorem tested35 : ∀ (p : FourSubspaces.Index) (a : Fin 12),7≤a.val →
    (Spectrum.syndromes p).card*2^a.val=2048 → Small 35 p a →
    Budget p 0 Data.R35M00.upper := by decide +kernel

theorem cover35 : RowCover 35 := by
  intro p a lo size dist
  exact ⟨0,Data.R35M00.upper,Data.R35M00.certificate,tested35 p a lo size dist⟩

def verified : List (Fin 37) := [3,6,7,8,9,11,19,21,27,29,30,31,34,35]

theorem price {n : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37) (member : k∈verified)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 k.val)) :
    ∃ w,VisibleCensus.priceCheck d w := by
  simp only [verified,List.mem_cons,List.not_mem_nil,or_false] at member
  rcases member with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact ⟨_,price_mass d 3 image (by decide)⟩
  · exact price_of_row d 6 image cover6
  · exact price_of_row d 7 image cover7
  · exact price_of_row d 8 image cover8
  · exact ⟨_,price_mass d 9 image (by decide)⟩
  · exact price_of_row d 11 image cover11
  · exact price_of_row d 19 image cover19
  · exact (row21 d.first d.second d.distinct image.le).elim
  · exact price_of_row d 27 image cover27
  · exact price_of_row d 29 image cover29
  · exact price_of_row d 30 image cover30
  · exact price_of_row d 31 image cover31
  · exact price_of_row d 34 image cover34
  · exact price_of_row d 35 image cover35

end Levine.RankSeven.ShortRows
