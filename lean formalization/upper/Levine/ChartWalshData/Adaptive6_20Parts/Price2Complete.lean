import Levine.ChartWalshData.Adaptive6_20Parts.Price2Head
import Levine.ChartWalshData.Adaptive6_20Parts.Price2Bits0
import Levine.ChartWalshData.Adaptive6_20Parts.Price2Bits4
import Levine.ChartWalshData.Adaptive6_20Parts.Price2Bits8
import Levine.ChartWalshData.Adaptive6_20Parts.Price2Bits12

namespace Levine.ChartWalshPrice.Adaptive.Adaptive6_20Parts
open SpaceCensus PhysicalChartRanks SevenProduct PhysicalCutMasks.Exterior ChartWalsh
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem shape2 : shape 6 (fastColumn 6 20) price2 = true :=
  shape_of_parts price2 head2 (join (join bits2_0 bits2_4) (join bits2_8 bits2_12))
end Levine.ChartWalshPrice.Adaptive.Adaptive6_20Parts
