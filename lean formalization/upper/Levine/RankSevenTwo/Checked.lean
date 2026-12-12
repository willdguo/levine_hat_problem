import Levine.RankSevenTwo.Proper
import Levine.RankSevenTwo.Full
import Levine.RankSevenTwo.Safe

namespace Levine.RankSeven.Two

theorem checked : PhysicalChartRanks.Checked (SpaceCensus.Archive.basis 7 2) :=
  checked_of_residual other proper Full.all (residual_of_required masks_safe)

end Levine.RankSeven.Two
