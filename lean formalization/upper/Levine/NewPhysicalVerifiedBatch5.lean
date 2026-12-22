import Levine.NewPhysicalVerifiedBatch4
import Levine.ChartWalshData.SignedPivot4_3439
import Levine.ChartWalshData.SignedPivot4_3775
import Levine.ChartWalshData.SignedPivot4_4290
import Levine.ChartWalshData.SignedPivot4_4311
import Levine.ChartWalshData.SignedPivot4_4313
import Levine.ChartWalshData.SignedPivot4_4926
import Levine.ChartWalshData.SignedPivot4_5253
import Levine.ChartWalshData.SignedPivot5_557
import Levine.ChartWalshData.SignedPivot5_606
import Levine.ChartWalshData.SignedPivot5_733
import Levine.ChartWalshData.SignedPivot6_443
import Levine.ChartWalshData.SignedPivot6_451
import Levine.ChartWalshData.SignedPivot6_48
import Levine.ChartWalshData.SignedPivot6_70
import Levine.RankThreeLowCharts.Row1034Local
import Levine.RankThreeLowCharts.Row278Local
import Levine.RankThreeLowCharts.Row41Local
import Levine.RankThreeLowCharts.Row502Local
import Levine.RankThreeLowCharts.Row6Local
import Levine.RankThreeLowCharts.Row701Local
import Levine.RankThreeLowCharts.Row820Local

namespace Levine.NewPhysicalVerifiedBatch5
open MiddleRankIndex (Verified)

def rank3 : Verified 3 := Verified.ofList [
  NewPhysicalVerifiedBatch4.index 3,
  Verified.single RankThreeLowCharts.Chart1034.checked1034Local,
  Verified.single RankThreeLowCharts.Chart278.checked278Local,
  Verified.single RankThreeLowCharts.Chart41.checked41Local,
  Verified.single RankThreeLowCharts.Chart502.checked502Local,
  Verified.single RankThreeLowCharts.Chart6.checked6Local,
  Verified.single RankThreeLowCharts.Chart701.checked701Local,
  Verified.single RankThreeLowCharts.Chart820.checked820Local]

def rank4 : Verified 4 := Verified.ofList [
  NewPhysicalVerifiedBatch4.index 4,
  Verified.single ChartWalshPrice.SignedPivot4_3439.checked,
  Verified.single ChartWalshPrice.SignedPivot4_3775.checked,
  Verified.single ChartWalshPrice.SignedPivot4_4290.checked,
  Verified.single ChartWalshPrice.SignedPivot4_4311.checked,
  Verified.single ChartWalshPrice.SignedPivot4_4313.checked,
  Verified.single ChartWalshPrice.SignedPivot4_4926.checked,
  Verified.single ChartWalshPrice.SignedPivot4_5253.checked]

def rank5 : Verified 5 := Verified.ofList [
  NewPhysicalVerifiedBatch4.index 5,
  Verified.single ChartWalshPrice.SignedPivot5_557.checked,
  Verified.single ChartWalshPrice.SignedPivot5_606.checked,
  Verified.single ChartWalshPrice.SignedPivot5_733.checked]

def rank6 : Verified 6 := Verified.ofList [
  NewPhysicalVerifiedBatch4.index 6,
  Verified.single ChartWalshPrice.SignedPivot6_443.checked,
  Verified.single ChartWalshPrice.SignedPivot6_451.checked,
  Verified.single ChartWalshPrice.SignedPivot6_48.checked,
  Verified.single ChartWalshPrice.SignedPivot6_70.checked]

def index : (r : ℕ) → Verified r
  | 3 => rank3
  | 4 => rank4
  | 5 => rank5
  | 6 => rank6
  | r => NewPhysicalVerifiedBatch4.index r

theorem accepted :
  ([1034, 278, 41, 502, 6, 701, 820] : List ℕ).all rank3.bits.testBit = true ∧
  ([3439, 3775, 4290, 4311, 4313, 4926, 5253] : List ℕ).all rank4.bits.testBit = true ∧
  ([557, 606, 733] : List ℕ).all rank5.bits.testBit = true ∧
  ([443, 451, 48, 70] : List ℕ).all rank6.bits.testBit = true := by
  decide +kernel

end Levine.NewPhysicalVerifiedBatch5
