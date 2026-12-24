import Levine.LocalDoubleData.R6K103Parts.Packet0
import Levine.LocalDoubleData.R6K103Parts.Packet1

namespace Levine.LocalDoubleCut.R6K103.Parts
open SpaceCensus SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem valid : Fast.precheck 218 103 cert = true := Fast.precheck_merge ok0 ok1
end Levine.LocalDoubleCut.R6K103.Parts
