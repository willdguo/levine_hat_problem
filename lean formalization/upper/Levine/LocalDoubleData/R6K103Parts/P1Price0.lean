import Levine.LocalDoubleData.R6K103Parts.Data

namespace Levine.LocalDoubleCut.R6K103.Parts
open SpaceCensus SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem okP1Price0 : Fast.precheck 218 103 P1Price0 = true := by kernel_check_true
end Levine.LocalDoubleCut.R6K103.Parts
