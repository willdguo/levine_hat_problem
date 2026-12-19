import Levine.RankSixSigned.HubIndex
import Levine.RankSixSigned.HubSums136

namespace Levine.RankSixSigned.HubRoutes
open FixedSpaces
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 16384
set_option Elab.async false

private def links : Array Route := #[
  ⟨4, [], 0x9865342107⟩, ⟨5, [0, 1, 3, 1, 0], 0x9863542017⟩, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, ⟨4, [0, 1, 3, 1, 0], 0x9863542017⟩, ⟨5, [], 0x9865342107⟩, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default,
  default, default, default, default, default, default, default, default]

theorem routes136 : valid 136 skip136 links lookup = true := by kernel_check_true

theorem ready136 : Covered 136 skip136 :=
  covered_of_valid 136 skip136 links lookup routes136

end Levine.RankSixSigned.HubRoutes
