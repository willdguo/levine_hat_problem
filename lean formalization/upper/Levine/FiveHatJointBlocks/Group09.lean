import Levine.FiveHatJointBlocks.Group08

namespace Levine.FiveHats.Joint.Checked

open Finset
open Distinct (Label)
open scoped BigOperators

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

theorem block_18 : block 18 := by decide +kernel
theorem block_19 : block 19 := by decide +kernel

theorem model_9 : support 9 := by decide +kernel

end Levine.FiveHats.Joint.Checked
