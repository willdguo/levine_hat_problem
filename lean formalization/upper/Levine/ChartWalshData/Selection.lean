import Levine.MiddleRankIndex
import Levine.ChartWalshData.Row4_3498
import Levine.ChartWalshData.Adaptive4_1102
import Levine.ChartWalshData.Adaptive5_460

namespace Levine.MiddleRankIndex

def walsh : (r : ℕ) → Verified r
  | 4 => Verified.ofList [
      Verified.single ChartWalshPrice.checked4_3498,
      Verified.single ChartWalshPrice.Adaptive.checked4_1102]
  | 5 => Verified.ofList [
      Verified.single ChartWalshPrice.Adaptive.checked5_460]
  | r => Verified.empty r

end Levine.MiddleRankIndex
