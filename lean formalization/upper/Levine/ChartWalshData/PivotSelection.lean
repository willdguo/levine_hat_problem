import Levine.MiddleRankIndex
import Levine.ChartWalshData.Mixed4_2817
import Levine.ChartWalshData.MixedBatch4_1451
import Levine.ChartWalshData.MixedBatch4_2540
import Levine.ChartWalshData.Pivot5_1548
import Levine.ChartWalshData.Pivot5_1651
import Levine.ChartWalshData.Pivot5_2502
import Levine.ChartWalshData.Pivot5_2533
import Levine.ChartWalshData.Pivot5_2761
import Levine.ChartWalshData.Pivot6_112
import Levine.ChartWalshData.Pivot6_258
import Levine.ChartWalshData.Pivot6_587
import Levine.ChartWalshData.PivotBatch5_2944
import Levine.ChartWalshData.PivotBatch5_4106
import Levine.RankFourUnsigned.Chart5674.Checked

namespace Levine.MiddleRankIndex

def pivot : (r : ℕ) → Verified r
  | 4 => Verified.ofList [
      Verified.single ChartWalshPrice.Mixed4_2817.checked,
      Verified.single ChartWalshPrice.Mixed4_1451.checked,
      Verified.single ChartWalshPrice.Mixed4_5271.checked,
      Verified.single ChartWalshPrice.Mixed4_912.checked,
      Verified.single ChartWalshPrice.Mixed4_2540.checked,
      Verified.single ChartWalshPrice.Mixed4_3591.checked,
      Verified.single ChartWalshPrice.Mixed4_3590.checked,
      Verified.single RankFourUnsigned.Chart5674.checked]
  | 5 => Verified.ofList [
      Verified.single ChartWalshPrice.Pivot5_1548.checked,
      Verified.single ChartWalshPrice.Pivot5_1651.checked,
      Verified.single ChartWalshPrice.Pivot5_2502.checked,
      Verified.single ChartWalshPrice.Pivot5_2533.checked,
      Verified.single ChartWalshPrice.Pivot5_2761.checked,
      Verified.single ChartWalshPrice.Pivot5_2944.checked,
      Verified.single ChartWalshPrice.Pivot5_2762.checked,
      Verified.single ChartWalshPrice.Pivot5_3698.checked,
      Verified.single ChartWalshPrice.Pivot5_3719.checked,
      Verified.single ChartWalshPrice.Pivot5_4106.checked,
      Verified.single ChartWalshPrice.Pivot5_3453.checked,
      Verified.single ChartWalshPrice.Pivot5_3979.checked,
      Verified.single ChartWalshPrice.Pivot5_3350.checked]
  | 6 => Verified.ofList [
      Verified.single ChartWalshPrice.Pivot6_112.checked,
      Verified.single ChartWalshPrice.Pivot6_258.checked,
      Verified.single ChartWalshPrice.Pivot6_587.checked]
  | r => Verified.empty r

end Levine.MiddleRankIndex
