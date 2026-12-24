import Levine.LocalDoubleData.R6K103Parts.P0Price0
import Levine.LocalDoubleData.R6K103Parts.P0Price1
import Levine.LocalDoubleData.R6K103Parts.P0Price2
import Levine.LocalDoubleData.R6K103Parts.P0Price3
import Levine.LocalDoubleData.R6K103Parts.P0Price4
import Levine.LocalDoubleData.R6K103Parts.P0Price5
import Levine.LocalDoubleData.R6K103Parts.P0Price6
import Levine.LocalDoubleData.R6K103Parts.P0Price7
import Levine.LocalDoubleData.R6K103Parts.P0Minor0
import Levine.LocalDoubleData.R6K103Parts.P0Minor3
import Levine.LocalDoubleData.R6K103Parts.P0Minor6

namespace Levine.LocalDoubleCut.R6K103.Parts
open SpaceCensus SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem ok0 : Fast.precheck 218 103 packet0 = true := by
  change Fast.precheck 218 103 (Fast.merge (Fast.merge (Fast.merge P0Price0 P0Price1) (Fast.merge P0Price2 (Fast.merge P0Price3 P0Price4))) (Fast.merge (Fast.merge P0Price5 (Fast.merge P0Price6 P0Price7)) (Fast.merge P0Minor0 (Fast.merge P0Minor3 P0Minor6)))) = true
  exact (Fast.precheck_merge (Fast.precheck_merge (Fast.precheck_merge okP0Price0 okP0Price1) (Fast.precheck_merge okP0Price2 (Fast.precheck_merge okP0Price3 okP0Price4))) (Fast.precheck_merge (Fast.precheck_merge okP0Price5 (Fast.precheck_merge okP0Price6 okP0Price7)) (Fast.precheck_merge okP0Minor0 (Fast.precheck_merge okP0Minor3 okP0Minor6))))

end Levine.LocalDoubleCut.R6K103.Parts
