import Levine.RankSevenSixteen.Special
import Levine.RankSevenSixteen.Price5
import Levine.RankSevenSixteen.Price6
import Levine.RankSevenSixteen.Price7
import Levine.RankSevenSixteen.Price8
import Levine.RankSevenSixteen.Price0
import Levine.RankSevenSixteen.Price4
import Levine.RankSevenSixteen.Price2
import Levine.RankSevenSixteen.Price3
import Levine.RankSevenSixteen.Price1
import Levine.RankSevenSixteen.Price9
import Levine.RankSevenSixteen.TenCases

/-! Ten systematic forms cover the retained masks. The fourth one switches
to a second price on orientation four. -/
namespace Levine.RankSeven.Sixteen
open GradientLanes

theorem safe0 : Sign0.form.Safe := by
  apply GradientLanes.safe _ _ _ Sign0.signed
  exact Price0.paid

theorem safe1 : Sign1.form.Safe := by
  apply GradientLanes.safe _ _ _ Sign1.signed
  exact Price1.paid

theorem safe2 : Sign2.form.Safe := by
  apply GradientLanes.safe _ _ _ Sign2.signed
  exact Price2.paid

theorem safe3 : Sign3.form.Safe := by
  apply GradientLanes.safe _ _ _ Sign3.signed
  intro active z
  by_cases h : z = 4
  · subst z
    exact Special.paid active
  · exact Price3.paid active z h

theorem safe4 : Sign4.form.Safe := by
  apply GradientLanes.safe _ _ _ Sign4.signed
  exact Price4.paid

theorem safe5 : Sign5.form.Safe := by
  apply GradientLanes.safe _ _ _ Sign5.signed
  exact Price5.paid

theorem safe6 : Sign6.form.Safe := by
  apply GradientLanes.safe _ _ _ Sign6.signed
  exact Price6.paid

theorem safe7 : Sign7.form.Safe := by
  apply GradientLanes.safe _ _ _ Sign7.signed
  exact Price7.paid

theorem safe8 : Sign8.form.Safe := by
  apply GradientLanes.safe _ _ _ Sign8.signed
  exact Price8.paid

theorem safe9 : Sign9.form.Safe := by
  apply GradientLanes.safe _ _ _ Sign9.signed
  exact Price9.paid

theorem ten : ∀ t, (forms t).form.Safe := by
  intro t
  fin_cases t
  · exact safe0
  · exact safe1
  · exact safe2
  · exact safe3
  · exact safe4
  · exact safe5
  · exact safe6
  · exact safe7
  · exact safe8
  · exact safe9

theorem masks_safe : Required := required_of_ten ten

end Levine.RankSeven.Sixteen
