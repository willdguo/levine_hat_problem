import Levine.FiveHatPhysicalCuts
import Levine.FiveHatInputLayout

/-! Apply the merged-pair certificates to two high, actual finite-game
exteriors. The common strategy reads all its hats. The six-slot input
has an independent dummy bit whenever the two fifth hats coincide. -/

namespace Levine.FiveHats.Joint

open Anchor CutSpace FiniteGame Finset
open Distinct (Label)
open Exclusions (Slot)
open scoped BigOperators Classical

variable {n : ℕ} {hn : 0<n} {g : Strategy n} {T : Three →ₗ[Bit] Observations n}
    {y z : Observations n} {s t : Bool}

private theorem score_in_layout (C : CycleChart hn g T y s) (frame : Fin 3 → Three)
    (pos : Head → Head) (rev : Bool) (shift : Fin 8) (layout : Layout n) (fresh : Bool)
    (place : ∀ i, layout.site ((viewOfChange s C.change frame pos rev shift).place fresh i) = some (C.hats i))
    (cut : Slot) (x : Word 6) (h : Word n) :
    (viewOfChange s C.change frame pos rev shift).score fresh cut x
      (siteCode C.change (extend T y) (g (layout.sample rev x h))) = C.raw cut (layout.sample rev x h) := by
  let d := viewOfChange s C.change frame pos rev shift
  have words : d.word fresh x = FiveHatAnchor.code (fun j =>
      (layout.sample rev x h (C.hats j)).xor C.change.reverseAll) := by
    apply congrArg FiveHatAnchor.code
    funext j
    rw [layout.sample_bit rev x h (d.place fresh j) (C.hats j) (place j)]
    exact (by decide : ∀ b r z : Bool, b.xor (r.xor z) = (b.xor z).xor r) _ _ _
  change Exclusions.exterior (cycleShape s) cut (d.word fresh x) _ = _
  rw [words]
  rfl

theorem row_in_layout (C : CycleChart hn g T y s) (hT : Maximizes (halfRange hn g) T)
    (high : 16/5 < exterior (halfRange hn g) T y)
    (frame : Fin 3 → Three) (pos : Head → Head) (rev : Bool) (shift : Fin 8)
    (layout : Layout n) (fresh : Bool)
    (place : ∀ i, layout.site ((viewOfChange s C.change frame pos rev shift).place fresh i) = some (C.hats i))
    (cut : Slot) : (16/5 : ℚ) ≤ ∑ x : Word 6, (1/64 : ℚ) * ∑ h : Word n, (Fintype.card (Word n) : ℚ)⁻¹ *
      ((viewOfChange s C.change frame pos rev shift).score fresh cut x
        (siteCode C.change (extend T y) (g (layout.sample rev x h))) : ℚ) := by
  simp only [score_in_layout C frame pos rev shift layout fresh place]
  rw [layout.average rev (fun w => (C.raw cut w : ℚ))]
  let mean : ℚ := 𝔼 w : Word n, (C.raw cut w : ℚ)
  change 16/5 ≤ mean
  have eq : (mean : ℝ) = 𝔼 w : Word n, (C.raw cut w : ℝ) := by
    simp only [mean,Fintype.expect_eq_sum_div_card, Rat.cast_div, Rat.cast_sum, Rat.cast_intCast,Rat.cast_natCast]
  have hr : (((16/5 : ℚ) : ℝ)) ≤ (mean : ℝ) := by
    rw [eq]
    exact (by norm_num : ((16/5:ℚ):ℝ) = 16/5) |>.trans_le (high.le.trans ((C.rows hT).1 cut))
  exact Rat.cast_le.mp hr

end Levine.FiveHats.Joint
