import Levine.LocalDoubleData.R6K103Parts.Data

namespace Levine.LocalDoubleCut.R6K103.Parts
open SpaceCensus SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem part56 : Holds atRow 56 57 := @tile atRow 56 1 (by kernel_check_true)
end Levine.LocalDoubleCut.R6K103.Parts
