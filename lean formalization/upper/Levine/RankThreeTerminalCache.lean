import Levine.RankThreeLowData
import Levine.GraphSpanIndexCore
import Lean.Elab.Tactic.Omega

/-! A small per-row cache for the global packed array of terminal stars.
The cache values are untrusted literals; cacheOK and the out-of-range
argument give a kernel proof of equality at every possible index. -/
namespace Levine.RankThreeTerminalCache
open RankThreeLowData

def localStars (xs : Array (List Nat)) (i : Nat) : List Nat :=
  xs[i]?.getD []

def cacheOK (k : Nat) (xs : Array (List Nat)) : Bool :=
  (upper k == address k 0 + xs.size) &&
    (List.range xs.size).all (fun i => stars k i == localStars xs i)

theorem local_eq (k : Nat) (xs : Array (List Nat)) (ok : cacheOK k xs = true) :
    localStars xs = stars k := by
  unfold cacheOK at ok
  have facts := Bool.and_eq_true_iff.mp ok
  have endEq := beq_iff_eq.mp facts.1
  funext i
  by_cases inside : i < xs.size
  · exact (beq_iff_eq.mp
      (List.all_eq_true.mp facts.2 i (List.mem_range.mpr inside))).symm
  · have ai : address k i = address k 0 + i := by simp [address]
    have outside : ¬ (address k i < 116067 ∧ address k i < upper k) := by
      rw [ai, endEq]
      omega
    simp only [localStars, Array.getElem?_eq_none (Nat.le_of_not_lt inside),
      stars, record, if_neg outside]
    rfl

/-- The caller may use the local lookup in a replay; the original terminal
function remains unchanged in every theorem that consumes its result. -/
theorem terminal_eq (k : Nat) (xs : Array (List Nat)) (ok : cacheOK k xs = true)
    (idx : GraphCutSpan.LayoutIndex) :
    (fun (_ : Nat) (s : List Nat) => idx.findStars (localStars xs) s) =
      (fun (_ : Nat) (s : List Nat) => idx.findStars (stars k) s) := by
  rw [local_eq k xs ok]

end Levine.RankThreeTerminalCache
