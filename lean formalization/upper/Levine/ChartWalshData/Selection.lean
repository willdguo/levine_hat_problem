import Levine.MiddleRankIndex
import Levine.ChartWalshData.Row4_3498
import Levine.ChartWalshData.Adaptive4_1102
import Levine.ChartWalshData.Adaptive4_3270
import Levine.ChartWalshData.Adaptive4_4648
import Levine.ChartWalshData.Adaptive4_5278
import Levine.ChartWalshData.Adaptive5_460
import Levine.ChartWalshData.Adaptive5_1094
import Levine.ChartWalshData.Adaptive6_20
import Levine.ChartWalshData.Group4_2043
import Levine.ChartWalshData.Group4_4818
import Levine.ChartWalshData.Group4_2700
import Levine.ChartWalshData.Group5_2383
import Levine.ChartWalshData.Group5_3923
import Levine.ChartWalshData.Group6_165
import Levine.ChartWalshData.Group6_418

namespace Levine.MiddleRankIndex

def walsh : (r : ℕ) → Verified r
  | 4 => Verified.ofList [
      Verified.single ChartWalshPrice.checked4_3498,
      Verified.single ChartWalshPrice.Adaptive.checked4_1102,
      Verified.single ChartWalshPrice.Adaptive.checked4_3270,
      Verified.single ChartWalshPrice.Adaptive.checked4_4648,
      Verified.single ChartWalshPrice.Adaptive.checked4_5278,
      Verified.single ChartWalshPrice.Adaptive.checked4_2043,
      Verified.single ChartWalshPrice.Adaptive.checked4_2135,
      Verified.single ChartWalshPrice.Adaptive.checked4_2744,
      Verified.single ChartWalshPrice.Adaptive.checked4_2828,
      Verified.single ChartWalshPrice.Adaptive.checked4_3136,
      Verified.single ChartWalshPrice.Adaptive.checked4_3279,
      Verified.single ChartWalshPrice.Adaptive.checked4_3753,
      Verified.single ChartWalshPrice.Adaptive.checked4_3777,
      Verified.single ChartWalshPrice.Adaptive.checked4_3878,
      Verified.single ChartWalshPrice.Adaptive.checked4_4790,
      Verified.single ChartWalshPrice.Adaptive.checked4_4818,
      Verified.single ChartWalshPrice.Adaptive.checked4_4825,
      Verified.single ChartWalshPrice.Adaptive.checked4_4853,
      Verified.single ChartWalshPrice.Adaptive.checked4_4915,
      Verified.single ChartWalshPrice.Adaptive.checked4_4955,
      Verified.single ChartWalshPrice.Adaptive.checked4_4986,
      Verified.single ChartWalshPrice.Adaptive.checked4_5116,
      Verified.single ChartWalshPrice.Adaptive.checked4_5368,
      Verified.single ChartWalshPrice.Adaptive.checked4_5474,
      Verified.single ChartWalshPrice.Adaptive.checked4_5912,
      Verified.single ChartWalshPrice.Adaptive.checked4_2700,
      Verified.single ChartWalshPrice.Adaptive.checked4_3100,
      Verified.single ChartWalshPrice.Adaptive.checked4_640,
      Verified.single ChartWalshPrice.Adaptive.checked4_4267,
      Verified.single ChartWalshPrice.Adaptive.checked4_3131,
      Verified.single ChartWalshPrice.Adaptive.checked4_3836,
      Verified.single ChartWalshPrice.Adaptive.checked4_5400]
  | 5 => Verified.ofList [
      Verified.single ChartWalshPrice.Adaptive.checked5_460,
      Verified.single ChartWalshPrice.Adaptive.checked5_1094,
      Verified.single ChartWalshPrice.Adaptive.checked5_2383,
      Verified.single ChartWalshPrice.Adaptive.checked5_2540,
      Verified.single ChartWalshPrice.Adaptive.checked5_2937,
      Verified.single ChartWalshPrice.Adaptive.checked5_3200,
      Verified.single ChartWalshPrice.Adaptive.checked5_3923,
      Verified.single ChartWalshPrice.Adaptive.checked5_3924,
      Verified.single ChartWalshPrice.Adaptive.checked5_3937,
      Verified.single ChartWalshPrice.Adaptive.checked5_4154]
  | 6 => Verified.ofList [
      Verified.single ChartWalshPrice.Adaptive.checked6_20,
      Verified.single ChartWalshPrice.Adaptive.checked6_165,
      Verified.single ChartWalshPrice.Adaptive.checked6_220,
      Verified.single ChartWalshPrice.Adaptive.checked6_303,
      Verified.single ChartWalshPrice.Adaptive.checked6_385,
      Verified.single ChartWalshPrice.Adaptive.checked6_418,
      Verified.single ChartWalshPrice.Adaptive.checked6_480,
      Verified.single ChartWalshPrice.Adaptive.checked6_542,
      Verified.single ChartWalshPrice.Adaptive.checked6_599]
  | r => Verified.empty r

end Levine.MiddleRankIndex
