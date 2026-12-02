import Levine.FiveHatJointBlocks.Group06

namespace Levine.FiveHats.Joint.Checked

open Finset
open Distinct (Label)
open scoped BigOperators

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

theorem block_14 : block 14 := by decide +kernel
theorem block_15 : block 15 := by decide +kernel

theorem model_7 : support 7 := by decide +kernel

end Levine.FiveHats.Joint.Checked
