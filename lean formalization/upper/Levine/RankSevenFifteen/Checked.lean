import Levine.RankSevenFifteen.Planes
import Levine.RankSevenFifteen.Reduction

namespace Levine.RankSeven.Fifteen

/-- No high-scoring physical graph above row 15 can occur, independently
of the number of hats and of the rule on the ambient word. -/
theorem checked : PhysicalChartRanks.Checked (SpaceCensus.Archive.basis 7 15) :=
  checked_of_planes all_planes

end Levine.RankSeven.Fifteen
