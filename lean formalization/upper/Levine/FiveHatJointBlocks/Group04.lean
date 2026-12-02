import Levine.FiveHatJointBlocks.Group03

namespace Levine.FiveHats.Joint.Checked

open Finset
open Distinct (Label)
open scoped BigOperators

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

theorem block_8 : block 8 := by decide +kernel
theorem block_9 : block 9 := by decide +kernel

theorem model_4 : support 4 := by decide +kernel

end Levine.FiveHats.Joint.Checked
