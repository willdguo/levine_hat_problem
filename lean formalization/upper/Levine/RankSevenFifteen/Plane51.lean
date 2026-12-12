import Levine.RankSevenFifteen.Fast

namespace Levine.RankSeven.Fifteen

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem plane51 : covered 51 = true :=
  Batch.covered_of_planes 51 (by kernel_check_true)

end Levine.RankSeven.Fifteen
