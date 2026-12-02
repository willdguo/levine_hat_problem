import Levine.FiveHatJointBlocks.Group14

namespace Levine.FiveHats.Joint.Checked

open Finset
open Distinct (Label)
open scoped BigOperators

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 32768

theorem block_30 : block 30 := by decide +kernel
theorem block_31 : block 31 := by decide +kernel

theorem model_15 : support 15 := by decide +kernel

end Levine.FiveHats.Joint.Checked
