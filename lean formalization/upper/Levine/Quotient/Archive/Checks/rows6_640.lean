import Levine.Quotient.CensusBoolean
import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable PackedActions

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem tile_rows6_640 : Holds (rowTest 6) 640 648 := @tile (rowTest 6) 640 8 (by kernel_check_true)

theorem rows6_640 : Holds (rowTest 6) 640 648 :=
  tile_rows6_640

end Levine.SpaceCensus.Archive
