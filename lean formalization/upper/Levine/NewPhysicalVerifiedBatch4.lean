import Levine.NewPhysicalVerifiedBatch3
import Levine.ChartWalshData.SignedPivot4_3437
import Levine.ChartWalshData.SignedPivot4_3926
import Levine.ChartWalshData.SignedPivot4_3953
import Levine.ChartWalshData.SignedPivot4_3966
import Levine.ChartWalshData.SignedPivot4_4024
import Levine.ChartWalshData.SignedPivot4_4582
import Levine.ChartWalshData.SignedPivot4_4754
import Levine.ChartWalshData.SignedPivot4_5003
import Levine.ChartWalshData.SignedPivot4_5022
import Levine.ChartWalshData.SignedPivot4_5028
import Levine.ChartWalshData.SignedPivot4_5076
import Levine.ChartWalshData.SignedPivot4_5158
import Levine.ChartWalshData.SignedPivot4_5358
import Levine.ChartWalshData.SignedPivot4_5420
import Levine.ChartWalshData.SignedPivot5_112
import Levine.ChartWalshData.SignedPivot5_455
import Levine.ChartWalshData.SignedPivot5_496
import Levine.ChartWalshData.SignedPivot6_22
import Levine.ChartWalshData.SignedPivot6_357
import Levine.RankThreeLowCharts.Row1024Local
import Levine.RankThreeLowCharts.Row1043Local
import Levine.RankThreeLowCharts.Row1044Local
import Levine.RankThreeLowCharts.Row1119Local
import Levine.RankThreeLowCharts.Row1175Local
import Levine.RankThreeLowCharts.Row1375Local
import Levine.RankThreeLowCharts.Row1385Local
import Levine.RankThreeLowCharts.Row156Local
import Levine.RankThreeLowCharts.Row277Local
import Levine.RankThreeLowCharts.Row290Local
import Levine.RankThreeLowCharts.Row300Local
import Levine.RankThreeLowCharts.Row331Local
import Levine.RankThreeLowCharts.Row332Local
import Levine.RankThreeLowCharts.Row451Local
import Levine.RankThreeLowCharts.Row512Local
import Levine.RankThreeLowCharts.Row525Local
import Levine.RankThreeLowCharts.Row526Local
import Levine.RankThreeLowCharts.Row569Local
import Levine.RankThreeLowCharts.Row577Local
import Levine.RankThreeLowCharts.Row711Local
import Levine.RankThreeLowCharts.Row72Local
import Levine.RankThreeLowCharts.Row887Local
import Levine.RankThreeLowCharts.Row971Local
import Levine.RankThreeLowCharts.Row97Local

namespace Levine.NewPhysicalVerifiedBatch4
open MiddleRankIndex (Verified)

def rank3 : Verified 3 := Verified.ofList [
  NewPhysicalVerifiedBatch3.index 3,
  Verified.single RankThreeLowCharts.Chart1024.checked1024Local,
  Verified.single RankThreeLowCharts.Chart1043.checked1043Local,
  Verified.single RankThreeLowCharts.Chart1044.checked1044Local,
  Verified.single RankThreeLowCharts.Chart1119.checked1119Local,
  Verified.single RankThreeLowCharts.Chart1175.checked1175Local,
  Verified.single RankThreeLowCharts.Chart1375.checked1375Local,
  Verified.single RankThreeLowCharts.Chart1385.checked1385Local,
  Verified.single RankThreeLowCharts.Chart156.checked156Local,
  Verified.single RankThreeLowCharts.Chart277.checked277Local,
  Verified.single RankThreeLowCharts.Chart290.checked290Local,
  Verified.single RankThreeLowCharts.Chart300.checked300Local,
  Verified.single RankThreeLowCharts.Chart331.checked331Local,
  Verified.single RankThreeLowCharts.Chart332.checked332Local,
  Verified.single RankThreeLowCharts.Chart451.checked451Local,
  Verified.single RankThreeLowCharts.Chart512.checked512Local,
  Verified.single RankThreeLowCharts.Chart525.checked525Local,
  Verified.single RankThreeLowCharts.Chart526.checked526Local,
  Verified.single RankThreeLowCharts.Chart569.checked569Local,
  Verified.single RankThreeLowCharts.Chart577.checked577Local,
  Verified.single RankThreeLowCharts.Chart711.checked711Local,
  Verified.single RankThreeLowCharts.Chart72.checked72Local,
  Verified.single RankThreeLowCharts.Chart887.checked887Local,
  Verified.single RankThreeLowCharts.Chart971.checked971Local,
  Verified.single RankThreeLowCharts.Chart97.checked97Local]

def rank4 : Verified 4 := Verified.ofList [
  NewPhysicalVerifiedBatch3.index 4,
  Verified.single ChartWalshPrice.SignedPivot4_3437.checked,
  Verified.single ChartWalshPrice.SignedPivot4_3926.checked,
  Verified.single ChartWalshPrice.SignedPivot4_3953.checked,
  Verified.single ChartWalshPrice.SignedPivot4_3966.checked,
  Verified.single ChartWalshPrice.SignedPivot4_4024.checked,
  Verified.single ChartWalshPrice.SignedPivot4_4582.checked,
  Verified.single ChartWalshPrice.SignedPivot4_4754.checked,
  Verified.single ChartWalshPrice.SignedPivot4_5003.checked,
  Verified.single ChartWalshPrice.SignedPivot4_5022.checked,
  Verified.single ChartWalshPrice.SignedPivot4_5028.checked,
  Verified.single ChartWalshPrice.SignedPivot4_5076.checked,
  Verified.single ChartWalshPrice.SignedPivot4_5158.checked,
  Verified.single ChartWalshPrice.SignedPivot4_5358.checked,
  Verified.single ChartWalshPrice.SignedPivot4_5420.checked]

def rank5 : Verified 5 := Verified.ofList [
  NewPhysicalVerifiedBatch3.index 5,
  Verified.single ChartWalshPrice.SignedPivot5_112.checked,
  Verified.single ChartWalshPrice.SignedPivot5_455.checked,
  Verified.single ChartWalshPrice.SignedPivot5_496.checked]

def rank6 : Verified 6 := Verified.ofList [
  NewPhysicalVerifiedBatch3.index 6,
  Verified.single ChartWalshPrice.SignedPivot6_22.checked,
  Verified.single ChartWalshPrice.SignedPivot6_357.checked]

def index : (r : ℕ) → Verified r
  | 3 => rank3
  | 4 => rank4
  | 5 => rank5
  | 6 => rank6
  | r => NewPhysicalVerifiedBatch3.index r

theorem accepted :
  ([1024, 1043, 1044, 1119, 1175, 1375, 1385, 156, 277, 290, 300, 331, 332, 451, 512, 525, 526, 569, 577, 711, 72, 887, 971, 97] : List ℕ).all rank3.bits.testBit = true ∧
  ([3437, 3926, 3953, 3966, 4024, 4582, 4754, 5003, 5022, 5028, 5076, 5158, 5358, 5420] : List ℕ).all rank4.bits.testBit = true ∧
  ([112, 455, 496] : List ℕ).all rank5.bits.testBit = true ∧
  ([22, 357] : List ℕ).all rank6.bits.testBit = true := by
  decide +kernel

end Levine.NewPhysicalVerifiedBatch4
