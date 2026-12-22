import Levine.RankThreeLowCharts.LocalListed

namespace Levine.RankThreeLowCharts.Chart1093
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

def CheckedAddress (a : ℕ) : Prop :=
    moveTest a = true ∧
      let t := target (flat a)
      RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
      let q := RankThreeLowModel.row t
      ∀ x : Fin (2^q.layout.count),
        RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true

end Levine.RankThreeLowCharts.Chart1093
