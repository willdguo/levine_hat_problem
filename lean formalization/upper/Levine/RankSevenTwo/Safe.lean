import Levine.RankSevenTwo.Price0
import Levine.RankSevenTwo.Price1
import Levine.RankSevenTwo.Price2
import Levine.RankSevenTwo.Price3
import Levine.RankSevenTwo.Price4
import Levine.RankSevenTwo.Price5
import Levine.RankSevenTwo.Price6
import Levine.RankSevenTwo.Price7
import Levine.RankSevenTwo.Price8
import Levine.RankSevenTwo.Price9
import Levine.RankSevenTwo.Price10
import Levine.RankSevenTwo.Price11
import Levine.RankSevenTwo.TwelveCases

namespace Levine.RankSeven.Two

theorem twelve : ∀ t, (forms t).form.Safe := by
  intro t
  fin_cases t
  · exact GradientLanes.safe _ _ _ Sign0.signed Price0.paid
  · exact GradientLanes.safe _ _ _ Sign1.signed Price1.paid
  · exact GradientLanes.safe _ _ _ Sign2.signed Price2.paid
  · exact GradientLanes.safe _ _ _ Sign3.signed Price3.paid
  · exact GradientLanes.safe _ _ _ Sign4.signed Price4.paid
  · exact GradientLanes.safe _ _ _ Sign5.signed Price5.paid
  · exact GradientLanes.safe _ _ _ Sign6.signed Price6.paid
  · exact GradientLanes.safe _ _ _ Sign7.signed Price7.paid
  · exact GradientLanes.safe _ _ _ Sign8.signed Price8.paid
  · exact GradientLanes.safe _ _ _ Sign9.signed Price9.paid
  · exact GradientLanes.safe _ _ _ Sign10.signed Price10.paid
  · exact GradientLanes.safe _ _ _ Sign11.signed Price11.paid

theorem masks_safe : Required := required_of_twelve twelve

end Levine.RankSeven.Two
