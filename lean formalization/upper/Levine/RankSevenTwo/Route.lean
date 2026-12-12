import Levine.RankSevenTwo.Page25
import Levine.RankSevenTwo.Page51
import Levine.RankSevenTwo.Page52
import Levine.RankSevenTwo.Page54
import Levine.RankSevenTwo.Page55
import Levine.RankSevenTwo.Page57
import Levine.RankSevenTwo.Page58
import Levine.RankSevenTwo.Page59
import Levine.RankSevenTwo.Page60
import Levine.RankSevenTwo.Page61
import Levine.RankSevenTwo.Page64
import Levine.RankSevenTwo.Page65
import Levine.RankSevenTwo.Page66
import Levine.RankSevenTwo.Reduction

namespace Levine.RankSeven.Two
open Anchor CutSpace QuotientBridge FiniteGame PhysicalCutMasks SpaceCensus

def route (p : FourSubspaces.Index) : Option (Page × ℕ) :=
  match p.val with
  | 25 => some (page25, 9)
  | 51 => some (page51, 8)
  | 52 => some (page52, 8)
  | 54 => some (page54, 8)
  | 55 => some (page55, 8)
  | 57 => some (page57, 8)
  | 58 => some (page58, 8)
  | 59 => some (page59, 8)
  | 60 => some (page60, 8)
  | 61 => some (page61, 8)
  | 64 => some (page64, 8)
  | 65 => some (page65, 8)
  | 66 => some (page66, 7)
  | _ => none

def other (p : FourSubspaces.Index) (m : ℕ) : Bool :=
  match route p with
  | none => false
  | some (q,count) => q.check count m

def left : List ℕ := [page25.remaining, page51.remaining, page52.remaining, page54.remaining, page55.remaining, page57.remaining, page58.remaining, page59.remaining, page60.remaining, page61.remaining, page64.remaining, page65.remaining, page66.remaining].flatten

theorem count : left.length = 77 := by decide +kernel

def Required : Prop :=
  ∀ m ∈ left, ∀ {n : ℕ} (i j : Point → Fin n), (∀ v, i v ≠ j v) → ArchivePhysical.IsOdd i j →
    LinearMap.range (projected i j) = decode (Archive.basis 7 2) →
    Represents 7 2 m i j →
    ∀ f : Word n → Four →ₗ[Bit] Bit, GraphRelabel.High i j f → VisibleCensus.Listed i j

set_option maxHeartbeats 0
set_option maxRecDepth 65536

private theorem includes (p : FourSubspaces.Index) (q : Page) (n : ℕ)
    (h : route p = some (q,n)) : q.remaining ⊆ left := by
  intro m hm
  refine List.mem_flatten.mpr ⟨q.remaining, ?_, hm⟩
  unfold route at h
  split at h <;> cases h <;> simp only [List.mem_cons, List.not_mem_nil] <;> tauto

theorem residual_of_required (h : Required) : Residual other := by
  intro p m ok n i j distinct odd image rep f high
  unfold other at ok
  cases eq : route p with
  | none => simp [eq] at ok
  | some pair =>
    obtain ⟨q,d⟩ := pair
    rw [eq] at ok
    have mem := q.mem_of_check rep image d ok
    exact h m (includes p q d eq mem) i j distinct odd image rep f high

end Levine.RankSeven.Two
