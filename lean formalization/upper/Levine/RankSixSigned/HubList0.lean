import Levine.RankSixSigned.HubIndex
import Levine.RankSixSigned.HubSums0

namespace Levine.RankSixSigned.HubRoutes
open FixedSpaces
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 16384
set_option Elab.async false

private def links : Array Route := #[
  ⟨0, [0, 3, 0], 0xa9874652013⟩, ⟨0, [0, 1, 3, 1, 0], 0xa9874653012⟩, ⟨0, [0, 2, 1, 3, 1, 0, 2], 0xa9876453012⟩, ⟨0, [0, 1, 2, 1, 3, 1, 2, 3, 1, 3, 0], 0xa9876452013⟩, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  ⟨0, [0, 1, 2, 1, 3, 1, 2, 3, 1, 0], 0xa9874653102⟩, ⟨0, [0, 2, 1, 3, 1, 2, 3, 0], 0xa9874652103⟩, ⟨0, [0, 1, 3, 1, 3, 0], 0xa9876452103⟩, ⟨0, [], 0xa9876453102⟩, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default]

theorem routes0 : valid 0 skip0 links lookup = true := by kernel_check_true

theorem ready0 : Covered 0 skip0 :=
  covered_of_valid 0 skip0 links lookup routes0

end Levine.RankSixSigned.HubRoutes
