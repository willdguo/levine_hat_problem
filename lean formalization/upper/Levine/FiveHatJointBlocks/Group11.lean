import Levine.FiveHatJointBlocks.Group10

namespace Levine.FiveHats.Joint.Checked

open Finset
open Distinct (Label)
open scoped BigOperators

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

theorem block_22 : block 22 := by decide +kernel
theorem block_23 : block 23 := by decide +kernel

theorem model_11 : support 11 := by decide +kernel

end Levine.FiveHats.Joint.Checked
