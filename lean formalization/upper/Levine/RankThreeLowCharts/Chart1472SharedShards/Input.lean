import Levine.RankThreeLowCharts.SharedListed

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

def CheckedAddress (a : ℕ) : Prop :=
    moveTest a = true ∧
      let t := target (flat a)
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true

end Levine.RankThreeLowCharts.Chart1472
