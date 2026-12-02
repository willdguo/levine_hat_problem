import Levine.FiveHatExclusionData

/-! On each of sixteen designated normals, all 32 graph words and all
sixteen possible decoder outputs satisfy the stated integer cap. -/

namespace Levine.FiveHats.Exclusions

set_option maxHeartbeats 0 in
set_option maxRecDepth 32768 in
theorem checked_rejections : ∀ k x r, rowScore k x r ≤ cap k x := by
  intro k
  fin_cases k <;> decide +kernel

theorem rejected_impossible (k : Fin 16) (p : Law) : ¬ Possible (shape k) (anchor k) p :=
  excludes_of_support k (checked_rejections k) p

end Levine.FiveHats.Exclusions
