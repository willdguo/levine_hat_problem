import Levine.RankSevenSixteen.Page29
import Levine.RankSevenSixteen.Page30
import Levine.RankSevenSixteen.Page31
import Levine.RankSevenSixteen.Page32
import Levine.RankSevenSixteen.Page37
import Levine.RankSevenSixteen.Page42
import Levine.RankSevenSixteen.Page48
import Levine.RankSevenSixteen.Page53
import Levine.RankSevenSixteen.Page54
import Levine.RankSevenSixteen.Page55
import Levine.RankSevenSixteen.Page56
import Levine.RankSevenSixteen.Page59
import Levine.RankSevenSixteen.Page60
import Levine.RankSevenSixteen.Page65
import Levine.RankSevenSixteen.Reduction

namespace Levine.RankSeven.Sixteen
open Anchor CutSpace QuotientBridge FiniteGame PhysicalCutMasks SpaceCensus

def route (p : FourSubspaces.Index) : Option (Page × ℕ) :=
  match p.val with
  | 29 => some (page29, 9)
  | 30 => some (page30, 9)
  | 31 => some (page31, 9)
  | 32 => some (page32, 9)
  | 37 => some (page37, 9)
  | 42 => some (page42, 9)
  | 48 => some (page48, 9)
  | 53 => some (page53, 8)
  | 54 => some (page54, 8)
  | 55 => some (page55, 8)
  | 56 => some (page56, 8)
  | 59 => some (page59, 8)
  | 60 => some (page60, 8)
  | 65 => some (page65, 8)
  | _ => none

def other (p : FourSubspaces.Index) (m : ℕ) : Bool :=
  match route p with
  | none => false
  | some (q,count) => q.check count m

def left : List ℕ := [page29.remaining, page30.remaining, page31.remaining, page32.remaining, page37.remaining, page42.remaining, page48.remaining, page53.remaining, page54.remaining, page55.remaining, page56.remaining, page59.remaining, page60.remaining, page65.remaining].flatten

theorem count : left.length = 194 := by decide +kernel

def Required : Prop :=
  ∀ m ∈ left, ∀ {n : ℕ} (i j : Point → Fin n), (∀ v, i v ≠ j v) → ArchivePhysical.IsOdd i j →
    LinearMap.range (projected i j) = decode (Archive.basis 7 16) →
    Represents 7 16 m i j →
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
  intro p _ m ok n i j distinct odd image rep f high
  unfold other at ok
  cases eq : route p with
  | none => simp [eq] at ok
  | some pair =>
    obtain ⟨q,d⟩ := pair
    rw [eq] at ok
    have mem := q.mem_of_check rep image d ok
    exact h m (includes p q d eq mem) i j distinct odd image rep f high

end Levine.RankSeven.Sixteen
