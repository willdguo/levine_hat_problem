import Levine.FiveHatJointBlocks.Group13

namespace Levine.FiveHats.Joint.Checked

open Finset
open Distinct (Label)
open scoped BigOperators

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

theorem block_28 : block 28 := by decide +kernel
theorem block_29 : block 29 := by decide +kernel

theorem model_14 : support 14 := by decide +kernel

end Levine.FiveHats.Joint.Checked
