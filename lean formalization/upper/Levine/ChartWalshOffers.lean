import Levine.ChartWalsh
import Levine.FourTableTests

namespace Levine.ChartWalsh

def sumFloors (c : Fin 16 → ℤ) (p : FourSubspaces.Index) : ℤ :=
  (List.ofFn fun s : Fin 16 => if FourSubspaces.has p s then c s else 0).sum

/-- Test all tagged restriction spaces using a common table of sixteen floors. -/
def paid (r : ℕ) (g : ℕ → ℤ) (images : ℕ) : Bool :=
  let bounds := Array.ofFn (floor r (spectrum r g))
  (List.finRange 67).all fun p =>
    !images.testBit p.val || decide (0 ≤ sumFloors (fun s => bounds[s.val]!) p)

theorem pays {r : ℕ} {g : ℕ → ℤ} {images : ℕ} (ok : paid r g images = true)
    (p : FourSubspaces.Index) (covered : images.testBit p.val = true) :
    0 ≤ sumFloors (floor r (spectrum r g)) p := by
  have h := List.all_eq_true.mp ok p (List.mem_finRange p)
  simp only [covered, Bool.not_true, Bool.false_or, decide_eq_true_eq] at h
  simpa [getElem!_pos] using h

end Levine.ChartWalsh
