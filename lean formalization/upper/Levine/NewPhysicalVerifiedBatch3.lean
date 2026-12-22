import Levine.NewPhysicalVerifiedBatch2
import Levine.RankThreeLowCharts.Row1142Local
import Levine.RankThreeLowCharts.Row1139Local
import Levine.RankThreeLowCharts.Row539Local
import Levine.RankThreeLowCharts.Row580Local
import Levine.RankThreeLowCharts.Row249Local
import Levine.RankThreeLowCharts.Row130Local
import Levine.RankThreeLowCharts.Row816Local
import Levine.RankThreeLowCharts.Row121Local
import Levine.RankThreeLowCharts.Row513Local
import Levine.RankThreeLowCharts.Row1138Local
import Levine.RankThreeLowCharts.Row34Local
import Levine.RankThreeLowCharts.Row541Local
import Levine.RankThreeLowCharts.Row557Local
import Levine.ChartWalshData.SignedPivot4_4109
import Levine.ChartWalshData.SignedPivot4_3893
import Levine.ChartWalshData.ForcedK4_205
import Levine.ChartWalshData.ForcedK4_96
import Levine.ChartWalshData.SignedPivot5_143
import Levine.ChartWalshData.SignedPivot5_74
import Levine.ChartWalshData.SignedPivot5_468
import Levine.ChartWalshData.SignedPivot6_37
import Levine.ChartWalshData.SignedPivot6_181
import Levine.ChartWalshData.SignedPivot6_326
import Levine.ChartWalshData.Mixed6_38

namespace Levine.NewPhysicalVerifiedBatch3
open MiddleRankIndex (Verified)

def rank3 : Verified 3 := Verified.ofList [
  NewPhysicalVerifiedBatch2.index 3,
  Verified.single RankThreeLowCharts.Chart1142.checked1142Local,
  Verified.single RankThreeLowCharts.Chart1139.checked1139Local,
  Verified.single RankThreeLowCharts.Chart539.checked539Local,
  Verified.single RankThreeLowCharts.Chart580.checked580Local,
  Verified.single RankThreeLowCharts.Chart249.checked249Local,
  Verified.single RankThreeLowCharts.Chart130.checked130Local,
  Verified.single RankThreeLowCharts.Chart816.checked816Local,
  Verified.single RankThreeLowCharts.Chart121.checked121Local,
  Verified.single RankThreeLowCharts.Chart513.checked513Local,
  Verified.single RankThreeLowCharts.Chart1138.checked1138Local,
  Verified.single RankThreeLowCharts.Chart34.checked34Local,
  Verified.single RankThreeLowCharts.Chart541.checked541Local,
  Verified.single RankThreeLowCharts.Chart557.checked557Local]

def rank4 : Verified 4 := Verified.ofList [
  NewPhysicalVerifiedBatch2.index 4,
  Verified.single ChartWalshPrice.SignedPivot4_4109.checked,
  Verified.single ChartWalshPrice.SignedPivot4_3893.checked,
  Verified.single ChartWalshPrice.ForcedK4_205.checked,
  Verified.single ChartWalshPrice.ForcedK4_96.checked]

def rank5 : Verified 5 := Verified.ofList [
  NewPhysicalVerifiedBatch2.index 5,
  Verified.single ChartWalshPrice.SignedPivot5_143.checked,
  Verified.single ChartWalshPrice.SignedPivot5_74.checked,
  Verified.single ChartWalshPrice.SignedPivot5_468.checked]

def rank6 : Verified 6 := Verified.ofList [
  NewPhysicalVerifiedBatch2.index 6,
  Verified.single ChartWalshPrice.SignedPivot6_37.checked,
  Verified.single ChartWalshPrice.SignedPivot6_181.checked,
  Verified.single ChartWalshPrice.SignedPivot6_326.checked,
  Verified.single ChartWalshPrice.Mixed6_38.checked]

def index : (r : ℕ) → Verified r
  | 3 => rank3
  | 4 => rank4
  | 5 => rank5
  | 6 => rank6
  | r => NewPhysicalVerifiedBatch2.index r

theorem accepted :
  ([1142, 1139, 539, 580, 249, 130, 816, 121, 513, 1138, 34, 541, 557] : List ℕ).all rank3.bits.testBit = true ∧
  ([4109, 3893, 205, 96] : List ℕ).all rank4.bits.testBit = true ∧
  ([143, 74, 468] : List ℕ).all rank5.bits.testBit = true ∧
  ([37, 181, 326, 38] : List ℕ).all rank6.bits.testBit = true := by
  decide +kernel

end Levine.NewPhysicalVerifiedBatch3
