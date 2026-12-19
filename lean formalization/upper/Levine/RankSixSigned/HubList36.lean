import Levine.RankSixSigned.HubIndex
import Levine.RankSixSigned.HubSums36

namespace Levine.RankSixSigned.HubRoutes
open FixedSpaces
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 16384
set_option Elab.async false

private def links : Array Route := #[
  ⟨1, [], 0x9876542103⟩, ⟨2, [0, 2, 1, 3, 1, 0, 2], 0x9876542013⟩, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, ⟨1, [2, 1, 3, 1, 2], 0x8967542013⟩, ⟨2, [], 0x9876542103⟩, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default]

theorem routes36 : valid 36 skip36 links lookup = true := by kernel_check_true

theorem ready36 : Covered 36 skip36 :=
  covered_of_valid 36 skip36 links lookup routes36

end Levine.RankSixSigned.HubRoutes
