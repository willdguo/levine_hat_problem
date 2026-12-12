import Levine.RankSevenFifteen.Bank
import Levine.SevenProductPacked

namespace Levine.RankSeven.Fifteen
open SevenProduct

set_option maxRecDepth 32768
set_option maxHeartbeats 20000000

/-- No sum of sixteen entries can carry into the adjacent price. -/
theorem small_data : ∀ i : Fin 4096, ∀ j : Fin 7,
    Packed.digit (atWord i) j.val ≤ 524288 := by decide +kernel

end Levine.RankSeven.Fifteen
