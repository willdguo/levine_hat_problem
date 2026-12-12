import Levine.RankSevenFour.Charges0
import Levine.RankSevenFour.Charges1
import Levine.RankSevenFour.Charges2
import Levine.RankSevenFour.Charges3
import Levine.RankSevenFour.Charges4

namespace Levine.RankSeven.Fourth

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

end Levine.RankSeven.Fourth
