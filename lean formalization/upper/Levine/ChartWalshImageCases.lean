import Levine.ChartWalshImageTransport
import Levine.ChartWalshStarTail

/-! A chart automorphism can send a syndrome image to a smaller one.
Strict descent on the fifteen-bit image mask reduces the number of
independent tables without a list of orbit representatives as input. -/
namespace Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Star

open Anchor CutSpace QuotientBridge SpaceCensus PhysicalChartRanks
open PhysicalCutMasks LocalDoubleCut.Grid RankSeven ChartWalsh
open GraphCutSpan.Fixed.Symmetry
open private odd_change distinct_change from Levine.ArchivePhysicalBase
open private compose from Levine.CensusPruning

variable {r k : ℕ}

/-- An image can either descend under a chart symmetry or use its own
graph proof. The second option lets a full image close a set of lifts
under its stabilizer before individual masks are tested. -/
inductive Redirect (r k : ℕ) (w : Plan) (p : FourSubspaces.Index) : Prop where
  | smaller (a : Action r) (ok : a.valid k = true)
      (less : LowUnsigned.maskWord a.labels (key p) % 32768 < key p)
  | other {guard : ℕ → ℕ → Bool} (safe : Spaces.Safe r k guard)
      (paid : Resolved r k w guard p)

theorem smaller {w : Plan} {a : Action r} {p : FourSubspaces.Index} (ok : a.valid k = true)
    (less : decide (LowUnsigned.maskWord a.labels (key p) % 32768 < key p) = true) :
    Redirect r k w p := .smaller a ok (of_decide_eq_true less)

theorem checked_of_descent (rank : Archive.rankTest r k = true)
    (patterns : Patterns r) (w : Plan) (pool : Pool) (guard : ℕ → ℕ → Bool) (g : Guide)
    (zero : cachedField (r:=r) k 0 = 0) (vg : pool.valid r k = true)
    (hv : fastValid r k w = true) (valid : Spaces.Safe r k guard)
    {rot : List (Move (r+4))} (ok : Rotates rot) (bank : Bank)
    (ht : ∀ p, (test rot w pool guard g bank p = true ∨
      Resolved r k (pool.extend w p) guard p) ∨ Redirect r k (pool.extend w p) p) :
    Checked (Archive.basis r k) := by
  have dim := Archive.dim_of_rank rank
  have lower := lower_of_fast rank patterns w hv
  intro n i j distinct odd image f high
  obtain ⟨p,hp,ad⟩ := admissible_image distinct odd image dim _ lower high
  suffices aux : ∀ b : ℕ, ∀ (i j : Point → Fin n), (∀ v, i v ≠ j v) → ArchivePhysical.IsOdd i j →
      LinearMap.range (projected i j) = decode (Archive.basis r k) →
      ∀ f : FiniteGame.Word n → Four →ₗ[Bit] Bit, GraphRelabel.High i j f →
      ∀ p : FourSubspaces.Index, key p < b → PhysicalFourierBounds.Image
        (Ambient.physicalSpace (r:=r) (k:=k) (LinearMap.range (cutMap i j))) p →
      allowed r w.lower (FourSubspaces.basis p).length = true → VisibleCensus.Listed i j by
    exact aux (key p + 1) i j distinct odd image f high p (Nat.lt_succ_self _) hp ad
  intro b
  induction b with
  | zero =>
    intro i j _ _ _ f _ p lt
    exact (Nat.not_lt_zero _ lt).elim
  | succ b ih =>
    intro i j distinct odd image f high p lt hp ad
    rcases ht p with pass|redirect
    · exact checked_at rank patterns w pool guard g zero vg hv valid ok bank
        distinct odd image high p hp ad pass
    cases redirect with
    | other safe paid =>
      exact checked_at rank patterns w pool _ g zero vg hv safe ok bank
        distinct odd image high p hp ad (Or.inr paid)
    | smaller a safe small =>
      let c := a.change
      have d := distinct_change c i j distinct
      have o := odd_change c i j odd
      have im := a.chart safe image
      have h := GraphRelabel.high_change c i j f high
      obtain ⟨q,hq,aq⟩ := admissible_image d o im dim _ lower h
      have new : key q < key p := (key_after a hp hq).trans_lt small
      obtain ⟨s,hs,g,real⟩ := ih _ _ d o im _ h q (by omega) hq aq
      obtain ⟨e,same⟩ := compose c g
      exact ⟨s,hs,e,by rw [same,same]; exact real⟩

end Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Star
