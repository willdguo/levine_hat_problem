import Levine.RankSixSigned.HubIndex
import Levine.RankSixSigned.HubSums52

namespace Levine.RankSixSigned.HubRoutes
open FixedSpaces
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 16384
set_option Elab.async false

private def links : Array Route := #[
  ⟨3, [0, 3, 0, 1, 0, 3, 0, 1], 0x7896243015⟩, ⟨3, [0, 2, 1, 3, 1, 0, 2], 0x9876543012⟩, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, ⟨3, [0, 2, 1, 3, 1, 2, 3, 0, 1, 0, 3, 0, 1], 0x7896243105⟩, ⟨3, [], 0x9876543102⟩, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default]

theorem routes52 : valid 52 skip52 links lookup = true := by kernel_check_true

theorem ready52 : Covered 52 skip52 :=
  covered_of_valid 52 skip52 links lookup routes52

end Levine.RankSixSigned.HubRoutes
