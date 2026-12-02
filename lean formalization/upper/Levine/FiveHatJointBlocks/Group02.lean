import Levine.FiveHatJointBlocks.Group01

namespace Levine.FiveHats.Joint.Checked

open Finset
open Distinct (Label)
open scoped BigOperators

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

theorem block_4 : block 4 := by decide +kernel
theorem block_5 : block 5 := by decide +kernel

theorem model_2 : support 2 := by decide +kernel

end Levine.FiveHats.Joint.Checked
