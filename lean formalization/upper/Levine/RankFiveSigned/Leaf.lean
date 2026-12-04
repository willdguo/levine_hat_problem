import Levine.SignedStarTerminal
import Levine.PhysicalWideMoves

namespace Levine.RankFiveSigned

open Anchor CutSpace FiniteGame

/-- A checked leaf can appear in any order among the stars of a physical graph. -/
structure Leaf where
  stars : List ℕ
  listed : ∀ {n : ℕ} {i j : Point → Fin n} {s : List ℕ},
    LowStarChart.Pattern i j s → (∀ t ∈ stars, t ∈ s) →
    ∀ f : Word n → Four →ₗ[Bit] Bit, GraphRelabel.High i j f → VisibleCensus.Listed i j

def closeLeaf (stars : List ℕ) {b : ℕ → LowSigned.Profile} {p : ℕ → LowSigned.MatrixProfile}
    (target : SignedStarTerminal.Certificate b p) (turns : List (Fin 4)) (names : ℕ)
    (ok : (decide stars.Nodup && PhysicalWideMoves.test turns 4 names stars target.val.row.stars) = true) :
    Leaf where
  stars := stars
  listed := by
    intro n i j s pattern contains f high
    obtain ⟨distinct, moved⟩ := Bool.and_eq_true_iff.mp ok
    exact SignedStarTerminal.listed_of_members target (of_decide_eq_true distinct)
      (PhysicalWideMoves.transport moved) pattern contains f high

end Levine.RankFiveSigned
