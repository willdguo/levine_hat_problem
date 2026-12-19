import Levine.ChartWalshFixed
import Levine.SignedStarTerminal
import Levine.PhysicalWideMoves

/-! A table of signed certificates can be shared by many terminal layouts.
Before using one, verify a change of the four coordinates and an injection
of the relevant hats. The proof of a transport uses the actual leaf list. -/
namespace Levine.FixedSpaces

open Anchor CutSpace FiniteGame GraphRankOne GraphRelabel
open GraphCutSpan GraphCutSpan.Kernel ChartWalshPrice.Adaptive.Pivot

structure Destination where
  stars : List ℕ
  listed : ∀ {s : List ℕ}, GraphRankOne.Transport s stars →
    ∀ {n : ℕ} {i j : Point → Fin n}, Carries s i j →
    ∀ f : Word n → Four →ₗ[Bit] Bit, High i j f → VisibleCensus.Listed i j

def destination {bank : ℕ → LowSigned.Profile} {prices : ℕ → LowSigned.MatrixProfile}
    (t : SignedStarTerminal.Certificate bank prices) : Destination :=
  ⟨t.val.row.stars, fun {_} move {_ _ _} h f high => SignedStarTerminal.listed t move h f high⟩

structure Route where
  target : ℕ
  turns : List (Fin 4)
  names : ℕ
  deriving Inhabited

def test (rows : Array (List ℕ)) (route : ℕ → Route) (lookup : ℕ → Destination) (a : ℕ) :=
  let t := route a
  PhysicalWideMoves.test t.turns 4 t.names (rows[a]?.getD []) (lookup t.target).stars

theorem safe {r k target : ℕ} (small : r+4 ≤ 11)
    (t : Table r) (tags : t.agrees = true) (good : Fixed.valid t.chart k target = true)
    (leaf : List ℕ → Bool) (run : t.run (Table.onSpan r target leaf) = true)
    (rows : Array (List ℕ)) (locate : List ℕ → ℕ)
    (exactRow : ∀ s, leaf s = true → rows[locate s]?.getD [] = s)
    (route : ℕ → Route) (lookup : ℕ → Destination)
    (checked : Segment (test rows route lookup) 0 rows.size) :
    Spaces.Safe r k (Fixed.gate target) := by
  apply Fixed.safe small t tags good leaf run
  intro s pass n i j p f high
  have eq := exactRow s pass
  have bound : locate s < rows.size := by
    by_contra outside
    rw [Array.getElem?_eq_none (Nat.le_of_not_lt outside)] at eq
    have noHats : p.hats = [] := List.map_eq_nil_iff.mp (p.names.trans eq.symm)
    have h := (p.ends (QuotientBridge.numbered 0)).1
    simp [noHats] at h
  have verified := checked (locate s) (Nat.zero_le _) bound
  unfold test at verified
  rw [eq] at verified
  exact (lookup (route (locate s)).target).listed
    (PhysicalWideMoves.transport verified) p.carries f high

end Levine.FixedSpaces
