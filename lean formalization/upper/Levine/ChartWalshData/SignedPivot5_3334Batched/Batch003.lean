import Levine.ChartWalshData.SignedPivot5_3334Batched.Batch002

namespace Levine.ChartWalshPrice.SignedPivot5_3334

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3334 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3334 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3334

namespace Levine.ChartWalshPrice.SignedPivot5_3334

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 3334 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3334

namespace Levine.ChartWalshPrice.SignedPivot5_3334

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3334

namespace Levine.ChartWalshPrice.SignedPivot5_3334

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 9 3 [0x9e009e013c013b01650133006301d1], 3, ![
    ⟨extendPacket1 0xf100f100b3000300f2000300030002, extendPacket1 0x74017401134733334732333333336666⟩,
    ⟨extendPacket1 0x120012000e4004001200040009c00d1, extendPacket1 0x44404440593801204440012027c87445⟩,
    ⟨extendPacket1 0x34003400a500800034008001f001d8, extendPacket1 0x782878280d4d20247828202465501a94⟩], [
    ⟨8, [
      ⟨extendPacket1 0x340034005700030034000300030002, extendPacket1 0x40004000300010004000100010001, extendPacket1 0x78007800484803307800033012214224⟩,
      ⟨extendPacket1 0x114011400a5008301140083009f00d1, extendPacket1 0x60006000400050006000500030002, extendPacket1 0x304830480c0c11113048111114415005⟩,
      ⟨extendPacket1 0x1e501e5004100c301e600c301f300d3, extendPacket1 0x70007000600070007000700050003, extendPacket1 0x48484848444412214848122106601221⟩], [
      ⟨0, 1, extendPacket1 0x605460546c85320560693285785540b9⟩,
      ⟨0, 2, extendPacket1 0x888088850d806d00888065020e81145⟩,
      ⟨1, 2, extendPacket1 0x180118015c092121392021212e56034e⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3334

namespace Levine.ChartWalshPrice.SignedPivot5_3334

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 3334 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3334 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3334

namespace Levine.ChartWalshPrice.SignedPivot5_3334

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 5 3334 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3334
