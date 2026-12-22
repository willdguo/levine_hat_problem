import Levine.RankThreeLowCharts.OvernightRank3
import Levine.RankThreeLowCharts.Row983Local
import Levine.RankThreeLowCharts.Row1293Local
import Levine.RankThreeLowCharts.Row379Local
import Levine.RankThreeLowCharts.Row795Local
import Levine.RankThreeLowCharts.Row138Local
import Levine.RankThreeLowCharts.Row442Local
import Levine.RankThreeLowCharts.Row1160Local
import Levine.RankFourUnsigned.Verified
import Levine.RankFourUnsigned.Chart5648.Checked
import Levine.RankFourUnsigned.Chart5644.Checked
import Levine.ChartWalshData.OvernightRank5
import Levine.ChartWalshData.Mixed5_2438
import Levine.ChartWalshData.SignedPivot6_251

namespace Levine.NewPhysicalVerified

open MiddleRankIndex (Verified)

def three : Verified 3 := Verified.ofList [
  RankThreeLowCharts.overnightRank3,
  Verified.single RankThreeLowCharts.Chart983.checked983Local,
  Verified.single RankThreeLowCharts.Chart1293.checked1293Local,
  Verified.single RankThreeLowCharts.Chart379.checked379Local,
  Verified.single RankThreeLowCharts.Chart795.checked795Local,
  Verified.single RankThreeLowCharts.Chart138.checked138Local,
  Verified.single RankThreeLowCharts.Chart442.checked442Local,
  Verified.single RankThreeLowCharts.Chart1160.checked1160Local]

def four : Verified 4 := Verified.ofList [
  RankFourUnsigned.verified,
  Verified.single RankFourUnsigned.Chart5648.checked,
  Verified.single RankFourUnsigned.Chart5644.checked]

def five : Verified 5 := Verified.ofList [
  ChartWalshData.overnightRank5,
  Verified.single ChartWalshPrice.Mixed5_2438.checked]

def six : Verified 6 :=
  Verified.single ChartWalshPrice.SignedPivot6_251.checked

def index : (r : ℕ) → Verified r
  | 3 => three
  | 4 => four
  | 5 => five
  | 6 => six
  | r => Verified.empty r

theorem accepted :
    ([983,1293,379,795,138,442,1160] : List ℕ).all three.bits.testBit = true ∧
    four.bits.testBit 5648 = true ∧ four.bits.testBit 5644 = true ∧
    five.bits.testBit 2438 = true ∧ six.bits.testBit 251 = true := by
  decide +kernel

end Levine.NewPhysicalVerified
