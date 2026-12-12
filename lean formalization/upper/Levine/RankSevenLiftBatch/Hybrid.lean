import Levine.RankSevenLiftBatch.Gain
import Levine.RankSevenLiftBatch.Exceptions
import Levine.ChartWalshMasks
import Levine.ChartEdgeColumns

/-! A prefix may be cleared by a Walsh price. If no price pays, the
remaining test runs on the exact cut mask, only after all seven tail
coordinates have been supplied. -/
namespace Levine.RankSeven.LiftBatch
open Anchor Quotient QuotientBridge ChartWalsh PhysicalCutMasks
open private normal_reads from Levine.ChartEdgeColumns
open scoped BigOperators Classical

def atLeaf (p : FourSubspaces.Index) (checkMask : ℕ → Bool) (path : List ℕ) :=
  path.length == 7 && checkMask (leafMask 7 (ChartPackedColumns.normal 7) p path)

def hybrid (bank : PriceBank) (p : FourSubspaces.Index) (checkMask : ℕ → Bool) :=
  visit p (Exceptions.accept bank p (atLeaf p checkMask)) 7 []

theorem gain_or_mask {k n : ℕ} (i j : CutSpace.Point → Fin n)
    (bank : PriceBank) (gain lower : Fin 7 → ℕ → ℤ)
    (read : Reads bank lower) (cache : ∀ a, cacheOK 7 (gain a) (lower a) = true)
    (p : FourSubspaces.Index) (checkMask : ℕ → Bool)
    (cover : Ambient.physicalSpace (r:=7) (k:=k) (LinearMap.range (cutMap i j)) ⊔
      LinearMap.range (Ambient.formal 7) = ⊤)
    (image : PhysicalFourierBounds.Image
      (Ambient.physicalSpace (r:=7) (k:=k) (LinearMap.range (cutMap i j))) p)
    (ok : hybrid bank p checkMask = true) :
    (∃ a, 0 ≤ ∑ x : Ambient.physicalSpace (r:=7) (k:=k) (LinearMap.range (cutMap i j)),
      gain a (encode x.val)) ∨ ∃ m, Represents 7 k m i j ∧ checkMask m = true := by
  let T := Ambient.physicalSpace (r:=7) (k:=k) (LinearMap.range (cutMap i j))
  let fits := fun path => Matches T path ∧ path.length ≤ 7
  have step (path : List ℕ) (h : fits path) (lt : path.length < 7) :
      ∃ a ∈ choices p, fits (a::path) := by
    obtain ⟨a, mem, next⟩ := extend T cover p image path h.1 lt
    exact ⟨a, mem, next, lt⟩
  obtain ⟨path, ⟨hit, len⟩, paid⟩ :=
    visit_sound 7 p (Exceptions.accept bank p (atLeaf p checkMask)) fits
      ⟨empty_matches T, Nat.zero_le _⟩ step ok
  rcases Bool.or_eq_true_iff.mp paid with first | second
  · obtain ⟨a, bound⟩ := exists_paid bank lower read p path first
    exact .inl ⟨a, nonnegative_at T cover p image path hit (gain a)
      (bound.trans (Finset.sum_le_sum (fun s _ => cached_le (cache a) path len s)))⟩
  · obtain ⟨full, checked⟩ := Bool.and_eq_true_iff.mp second
    exact .inr ⟨_, leaf_represents i j _ (normal_reads 7) p image path
      (beq_iff_eq.mp full) hit, checked⟩

end Levine.RankSeven.LiftBatch
