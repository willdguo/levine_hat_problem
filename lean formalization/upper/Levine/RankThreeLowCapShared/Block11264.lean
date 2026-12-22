import Levine.RankThreeSparseUniform
import Levine.RankThreeLowProfiles
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCapShared
open SpaceCensus.CensusTable
set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 0

theorem block11264 : Holds (RankThreeSparse.capTest RankThreeLowProfiles.profile) 11264 11520 :=
  @tile (RankThreeSparse.capTest RankThreeLowProfiles.profile) 11264 256 (by kernel_check_true)

end Levine.RankThreeLowCapShared
