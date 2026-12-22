import Levine.RankThreeSparseUniform
import Levine.RankThreeLowProfiles
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCapShared
open SpaceCensus.CensusTable
set_option Elab.async false
set_option maxRecDepth 65536
set_option maxHeartbeats 0

theorem block11008 : Holds (RankThreeSparse.capTest RankThreeLowProfiles.profile) 11008 11264 :=
  @tile (RankThreeSparse.capTest RankThreeLowProfiles.profile) 11008 256 (by kernel_check_true)

end Levine.RankThreeLowCapShared
