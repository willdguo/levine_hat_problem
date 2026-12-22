import Levine.NewPhysicalVerifiedBatch5
import Levine.ChartWalshData.SignedPivot4_3858
import Levine.ChartWalshData.SignedPivot4_4123
import Levine.ChartWalshData.SignedPivot4_4529
import Levine.ChartWalshData.SignedPivot4_4697
import Levine.ChartWalshData.SignedPivot4_5537
import Levine.ChartWalshData.SignedPivot5_1480
import Levine.ChartWalshData.SignedPivot5_2259
import Levine.ChartWalshData.SignedPivot5_2586
import Levine.ChartWalshData.SignedPivot5_2601
import Levine.ChartWalshData.SignedPivot5_2616
import Levine.ChartWalshData.SignedPivot5_890
import Levine.ChartWalshData.SignedPivot6_254
import Levine.ChartWalshData.SignedPivot6_370
import Levine.RankThreeLowCharts.Row1152Local
import Levine.RankThreeLowCharts.Row1471Local
import Levine.RankThreeLowCharts.Row1475Local
import Levine.RankThreeLowCharts.Row245Local
import Levine.RankThreeLowCharts.Row448Local

namespace Levine.NewPhysicalVerifiedBatch6
open MiddleRankIndex (Verified)

def rank3 : Verified 3 := Verified.ofList [
  NewPhysicalVerifiedBatch5.index 3,
  Verified.single RankThreeLowCharts.Chart1152.checked1152Local,
  Verified.single RankThreeLowCharts.Chart1471.checked1471Local,
  Verified.single RankThreeLowCharts.Chart1475.checked1475Local,
  Verified.single RankThreeLowCharts.Chart245.checked245Local,
  Verified.single RankThreeLowCharts.Chart448.checked448Local]

def rank4 : Verified 4 := Verified.ofList [
  NewPhysicalVerifiedBatch5.index 4,
  Verified.single ChartWalshPrice.SignedPivot4_3858.checked,
  Verified.single ChartWalshPrice.SignedPivot4_4123.checked,
  Verified.single ChartWalshPrice.SignedPivot4_4529.checked,
  Verified.single ChartWalshPrice.SignedPivot4_4697.checked,
  Verified.single ChartWalshPrice.SignedPivot4_5537.checked]

def rank5 : Verified 5 := Verified.ofList [
  NewPhysicalVerifiedBatch5.index 5,
  Verified.single ChartWalshPrice.SignedPivot5_1480.checked,
  Verified.single ChartWalshPrice.SignedPivot5_2259.checked,
  Verified.single ChartWalshPrice.SignedPivot5_2586.checked,
  Verified.single ChartWalshPrice.SignedPivot5_2601.checked,
  Verified.single ChartWalshPrice.SignedPivot5_2616.checked,
  Verified.single ChartWalshPrice.SignedPivot5_890.checked]

def rank6 : Verified 6 := Verified.ofList [
  NewPhysicalVerifiedBatch5.index 6,
  Verified.single ChartWalshPrice.SignedPivot6_254.checked,
  Verified.single ChartWalshPrice.SignedPivot6_370.checked]

def index : (r : ℕ) → Verified r
  | 3 => rank3
  | 4 => rank4
  | 5 => rank5
  | 6 => rank6
  | r => NewPhysicalVerifiedBatch5.index r

theorem accepted :
  ([1152, 1471, 1475, 245, 448] : List ℕ).all rank3.bits.testBit = true ∧
  ([3858, 4123, 4529, 4697, 5537] : List ℕ).all rank4.bits.testBit = true ∧
  ([1480, 2259, 2586, 2601, 2616, 890] : List ℕ).all rank5.bits.testBit = true ∧
  ([254, 370] : List ℕ).all rank6.bits.testBit = true := by
  decide +kernel

end Levine.NewPhysicalVerifiedBatch6
