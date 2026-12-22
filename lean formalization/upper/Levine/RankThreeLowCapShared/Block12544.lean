import Levine.RankThreeSparseUniform
import Levine.RankThreeLowProfiles
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCapShared
open SpaceCensus.CensusTable
set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 0

theorem block12544 : Holds (RankThreeSparse.capTest RankThreeLowProfiles.profile) 12544 12800 :=
  @tile (RankThreeSparse.capTest RankThreeLowProfiles.profile) 12544 256 (by kernel_check_true)

end Levine.RankThreeLowCapShared
