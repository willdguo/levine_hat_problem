import Levine.RankSevenZero.Charges0
import Levine.RankSevenZero.Charges1
import Levine.RankSevenZero.Charges2
import Levine.RankSevenZero.Charges3
import Levine.RankSevenZero.Charges4

namespace Levine.RankSeven.Zero

theorem bounds : ∀ j, Accurate j := by
  intro j
  fin_cases j
  · exact bounds0
  · exact bounds1
  · exact bounds2
  · exact bounds3
  · exact bounds4
  · exact bounds0
  · exact bounds1

end Levine.RankSeven.Zero
