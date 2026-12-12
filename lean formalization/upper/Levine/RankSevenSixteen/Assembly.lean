import Levine.RankSevenSixteen.TenCases
import Levine.RankSevenSixteen.Proper
import Levine.RankSevenSixteen.Full

namespace Levine.RankSeven.Sixteen

theorem checked_of_ten (safe : ∀ t, (forms t).form.Safe) :
    PhysicalChartRanks.Checked (SpaceCensus.Archive.basis 7 16) :=
  checked_of_residual other proper full (residual_of_required (required_of_ten safe))

end Levine.RankSeven.Sixteen
