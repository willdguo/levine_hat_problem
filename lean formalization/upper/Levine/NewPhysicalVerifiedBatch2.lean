import Levine.NewPhysicalVerified
import Levine.RankThreeLowCharts.Row645Local
import Levine.RankThreeLowCharts.Row375Local
import Levine.RankThreeLowCharts.Row823Local
import Levine.RankThreeLowCharts.Row1183Local
import Levine.RankThreeLowCharts.Row1520Local
import Levine.RankFourUnsigned.Chart3528.Checked
import Levine.RankFourUnsigned.Chart4225.Checked
import Levine.RankFourUnsigned.Chart5371.Checked
import Levine.ChartWalshData.SignedPivot4_5857
import Levine.ChartWalshData.SignedPivot4_5844
import Levine.ChartWalshData.SignedPivot4_5822
import Levine.ChartWalshData.SignedPivot4_5824
import Levine.ChartWalshData.Mixed5_2109
import Levine.ChartWalshData.SignedPivot5_264
import Levine.ChartWalshData.Mixed6_173

namespace Levine.NewPhysicalVerifiedBatch2
open MiddleRankIndex (Verified)

def rank3 : Verified 3 := Verified.ofList [
  NewPhysicalVerified.index 3,
  Verified.single RankThreeLowCharts.Chart645.checked645Local,
  Verified.single RankThreeLowCharts.Chart375.checked375Local,
  Verified.single RankThreeLowCharts.Chart823.checked823Local,
  Verified.single RankThreeLowCharts.Chart1183.checked1183Local,
  Verified.single RankThreeLowCharts.Chart1520.checked1520Local]

def rank4 : Verified 4 := Verified.ofList [
  NewPhysicalVerified.index 4,
  Verified.single RankFourUnsigned.Chart3528.checked,
  Verified.single RankFourUnsigned.Chart4225.checked,
  Verified.single RankFourUnsigned.Chart5371.checked,
  Verified.single ChartWalshPrice.SignedPivot4_5857.checked,
  Verified.single ChartWalshPrice.SignedPivot4_5844.checked,
  Verified.single ChartWalshPrice.SignedPivot4_5822.checked,
  Verified.single ChartWalshPrice.SignedPivot4_5824.checked]

def rank5 : Verified 5 := Verified.ofList [
  NewPhysicalVerified.index 5,
  Verified.single ChartWalshPrice.Mixed5_2109.checked,
  Verified.single ChartWalshPrice.SignedPivot5_264.checked]

def rank6 : Verified 6 := Verified.ofList [
  NewPhysicalVerified.index 6,
  Verified.single ChartWalshPrice.Mixed6_173.checked]

def index : (r : ℕ) → Verified r
  | 3 => rank3
  | 4 => rank4
  | 5 => rank5
  | 6 => rank6
  | r => NewPhysicalVerified.index r

theorem accepted :
  ([645, 375, 823, 1183, 1520] : List ℕ).all rank3.bits.testBit = true ∧
  ([3528, 4225, 5371, 5857, 5844, 5822, 5824] : List ℕ).all rank4.bits.testBit = true ∧
  ([2109, 264] : List ℕ).all rank5.bits.testBit = true ∧
  ([173] : List ℕ).all rank6.bits.testBit = true := by
  decide +kernel

end Levine.NewPhysicalVerifiedBatch2
