import Levine.RankSevenLiftBatch.Fast
import Levine.RankSevenFifteen.SmallImages

namespace Levine.RankSeven.Fifteen

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def prices : LiftBatch.PriceBank := ⟨word, fun _ => Nat.mod_lt _ (by decide)⟩

theorem plane51 : covered 51 = true :=
  LiftBatch.covered_of_planes prices 51 (by kernel_check_true)

end Levine.RankSeven.Fifteen
