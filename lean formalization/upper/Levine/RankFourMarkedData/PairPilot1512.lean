import Levine.RankFourMarkedPairFast
import Levine.Quotient.CensusBoolean

namespace Levine.RankFourMarked
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem pairPilot1512 : Holds test 1512 1536 := by
  simpa only [Fast.pairAccept_eq] using
    (@tile Fast.pairAccept 1512 24 (by kernel_check_true))

#print axioms pairPilot1512

end Levine.RankFourMarked
