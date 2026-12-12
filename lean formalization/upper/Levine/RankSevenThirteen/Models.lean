import Levine.RankSevenThirteen.Values
import Levine.ChartLinearColumns

namespace Levine.RankSeven.Thirteen
open ChartWalshPrice ChartPackedColumns.Linear

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
set_option exponentiation.threshold 66000

theorem columns : matchesChart 7 13 = true := by kernel_check_true

private theorem first_valid : shape 7 (column 7 13) ext0 = true := by kernel_check_true

private theorem second_valid : shape 7 (column 7 13) ext1 = true := by kernel_check_true

theorem valid (j : Fin 7) : shape 7 (column 7 13) (model j) = true := by
  unfold model
  split
  · exact first_valid
  · exact second_valid

end Levine.RankSeven.Thirteen
