import Levine.ChartWalshData.Parallel6_60Parts.Price1Head
import Levine.ChartWalshData.Parallel6_60Parts.Price1Bits0
import Levine.ChartWalshData.Parallel6_60Parts.Price1Bits4
import Levine.ChartWalshData.Parallel6_60Parts.Price1Bits8
import Levine.ChartWalshData.Parallel6_60Parts.Price1Bits12

namespace Levine.ChartWalshPrice.Adaptive.Parallel6_60Parts
open SpaceCensus PhysicalChartRanks SevenProduct PhysicalCutMasks.Exterior ChartWalsh
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem shape1 : shape 6 (fastColumn 6 60) price1 = true :=
  shape_of_parts price1 head1 (join (join bits1_0 bits1_4) (join bits1_8 bits1_12))
end Levine.ChartWalshPrice.Adaptive.Parallel6_60Parts
