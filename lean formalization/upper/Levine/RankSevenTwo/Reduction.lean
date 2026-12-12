import Levine.RankSevenTwo.Model2
import Levine.RankSevenTwo.Model3
import Levine.RankSevenTwo.Cache0
import Levine.RankSevenTwo.Cache1
import Levine.RankSevenTwo.Cache2
import Levine.RankSevenTwo.Cache3
import Levine.RankSevenTwo.Digits
import Levine.RankSevenLiftBatch.Hybrid
import Levine.PhysicalChartPredicate

/-! Use the star price for rank seven only when the annihilator projects
onto all four simplex coordinates. A proper projection forces cut rank
at least eight and gives the stronger price. -/
namespace Levine.RankSeven.Two
open Anchor CutSpace Quotient QuotientBridge FiniteGame SpaceCensus
open RankEight.Fourier ChartWalshPrice LiftBatch
open private image_exists from Levine.PhysicalFourierBounds
open private syndrome_card from Levine.ChartWalshPrice
open scoped BigOperators Classical

set_option maxHeartbeats 1200000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem cache (full : Bool) (j : Fin 7) :
    ChartWalsh.cacheOK 7 (gain (lane full j)) (lower (lane full j)) = true := by
  unfold lane
  split
  · exact Cache0.verified
  split
  · exact Cache1.verified
  split
  · exact Cache3.verified
  · exact Cache2.verified

def floorRank (full : Bool) : ℕ := if full then 7 else 8

private theorem rank : Module.finrank Bit (decode (Archive.basis 7 2)) = 7 :=
  Archive.dim_of_rank (Archive.dims7 2 (Nat.zero_le _) (by decide))

private theorem star_values (full : Bool) (x : Fin 2048) :
    gain (if full then 3 else 2) x.val =
      ChartStarProfit.score 7 2 (floorRank full) star x.val := by
  cases full
  · exact agrees2 x
  · exact agrees3 x

private theorem rejects {n : ℕ} (i j : Point → Fin n) (distinct : ∀ v, i v ≠ j v)
    (odd : ArchivePhysical.IsOdd i j)
    (image : LinearMap.range (projected i j) = decode (Archive.basis 7 2))
    (full : Bool) (dim : floorRank full ≤ Module.finrank Bit (LinearMap.range (cutMap i j)))
    (a : Fin 7)
    (pays : 0 ≤ ∑ x : Ambient.physicalSpace (r:=7) (k:=2) (LinearMap.range (cutMap i j)),
      gain (lane full a) (encode x.val)) (f : Word n → Four →ₗ[Bit] Bit) :
    ¬GraphRelabel.High i j f := by
  unfold lane at pays
  split at pays
  · exact rejects_of_sum image rank ext0 _ (ChartPackedColumns.columns_read 7 2) valid0 pays f
  split at pays
  · exact rejects_of_sum image rank ext1 _ (ChartPackedColumns.columns_read 7 2) valid1 pays f
  exfalso
  apply ChartStarProfit.excludes i j distinct odd image rank (floorRank full) dim star rfl
  apply pays.trans_eq
  apply Finset.sum_congr rfl
  intro x _
  have eq := star_values full (GraphicMinor.Codes.word x.val)
  rw [word_val] at eq
  exact eq

/-- The remaining callback has to dispose only of exact physical masks
that survive the first comparison in any syndrome image. -/
def Residual (other : FourSubspaces.Index → ℕ → Bool) : Prop :=
  ∀ p : FourSubspaces.Index, ∀ m, other p m = true →
  ∀ {n : ℕ} (i j : Point → Fin n), (∀ v, i v ≠ j v) → ArchivePhysical.IsOdd i j →
    LinearMap.range (projected i j) = decode (Archive.basis 7 2) →
    PhysicalCutMasks.Represents 7 2 m i j →
    ∀ f : Word n → Four →ₗ[Bit] Bit, GraphRelabel.High i j f → VisibleCensus.Listed i j

theorem checked_of_residual (other : FourSubspaces.Index → ℕ → Bool)
    (proper : ∀ p : FourSubspaces.Index, p.val < 66 → hybrid (prices false) p (other p) = true)
    (full : hybrid (prices true) 66 (other 66) = true)
    (residual : Residual other) : PhysicalChartRanks.Checked (Archive.basis 7 2) := by
  intro n i j distinct odd image f high
  let S := LinearMap.range (cutMap i j)
  let T := Ambient.physicalSpace (r:=7) (k:=2) S
  have cover := Ambient.covers i j image rank
  obtain ⟨p,hp⟩ := image_exists T
  have cardinal := PhysicalFourierBounds.card T cover p hp
  have count : Fintype.card T = 2^(Module.finrank Bit S) := by
    rw [Fintype.card_congr (Spectrum.charts i j image rank).toEquiv,
      Module.card_eq_pow_finrank (K:=Bit), show Fintype.card Bit = 2 by decide]
  rw [count, syndrome_card, ← pow_add] at cardinal
  have dim : (FourSubspaces.basis p).length + Module.finrank Bit S = 11 :=
    Nat.pow_right_injective (a:=2) (by decide) cardinal
  by_cases small : p.val < 66
  · have bound : ∀ p : FourSubspaces.Index, p.val < 66 → (FourSubspaces.basis p).length ≤ 3 :=
      by decide +kernel
    have minimum : 8 ≤ Module.finrank Bit S := by have := bound p small; omega
    rcases gain_or_mask (k:=2) i j (prices false) (fun a => gain (lane false a)) _ (reads false) (cache false)
        p (other p) cover hp (proper p small) with ⟨a,paid⟩ | ⟨m,rep,tested⟩
    · exact (rejects i j distinct odd image false minimum a paid f high).elim
    · exact residual p m tested i j distinct odd image rep f high
  · have top : p = 66 := Fin.ext (by have h : p.val < 67 := p.isLt; change p.val = 66; omega)
    subst p
    have minimum : 7 ≤ Module.finrank Bit S := by
      rw [show (FourSubspaces.basis 66).length = 4 by decide] at dim
      omega
    rcases gain_or_mask (k:=2) i j (prices true) (fun a => gain (lane true a)) _ (reads true) (cache true)
        66 (other 66) cover hp full with ⟨a,paid⟩ | ⟨m,rep,tested⟩
    · exact (rejects i j distinct odd image true minimum a paid f high).elim
    · exact residual 66 m tested i j distinct odd image rep f high

end Levine.RankSeven.Two
