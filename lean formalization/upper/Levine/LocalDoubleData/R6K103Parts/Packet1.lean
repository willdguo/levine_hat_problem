import Levine.LocalDoubleData.R6K103Parts.P1Price0
import Levine.LocalDoubleData.R6K103Parts.P1Price1
import Levine.LocalDoubleData.R6K103Parts.P1Price2

namespace Levine.LocalDoubleCut.R6K103.Parts
open SpaceCensus SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem ok1 : Fast.precheck 218 103 packet1 = true := by
  change Fast.precheck 218 103 (Fast.merge P1Price0 (Fast.merge P1Price1 P1Price2)) = true
  exact (Fast.precheck_merge okP1Price0 (Fast.precheck_merge okP1Price1 okP1Price2))

end Levine.LocalDoubleCut.R6K103.Parts
