import Levine.ChartWalshData.SignedPivot5_3025Batched.Batch002

namespace Levine.ChartWalshPrice.SignedPivot5_3025

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3025 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3025 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3025

namespace Levine.ChartWalshPrice.SignedPivot5_3025

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 3025 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3025

namespace Levine.ChartWalshPrice.SignedPivot5_3025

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

end Levine.ChartWalshPrice.SignedPivot5_3025

namespace Levine.ChartWalshPrice.SignedPivot5_3025

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 4 0

def packet1 : Section.Packet :=
  ⟨4, masks 9 4 [0x16b015b0165015500d500d3015100d100b7016301d401d4016700e7, 0xeb000000eb00bb013b00bb], 3, ![
    ⟨extendPacket1 0x1000100030003000200020002000300020002000300030003000300030003, extendPacket1 0x5555555533333333666666666666333366666666333333333333333333333333⟩,
    ⟨extendPacket1 0x100010019200d90193019200080004019200080021000401880009000d000d, extendPacket1 0x14001402522fe1570702527f80787802527f80551178781ba02ad552ad52ad⟩,
    ⟨extendPacket1 0x20002001aa001601aa01ab0011000801ab00110045000801cd001500150015, extendPacket1 0x4400447d821e0a7d8228d755417f8028d755412c297f8037892d392d392d39⟩], [
    ⟨16, [
      ⟨extendPacket1 0x1000100030003000201ab0008000b01ab00080003000b00030015000e0016, extendPacket1 0x1000100010001000100040002000500040002000100050001000400030005, extendPacket1 0x55005533003300606008917800048308917800303004b01212240961801e00⟩,
      ⟨extendPacket1 0x11001101aa001601aa01a90013000c01a900130046000c0046001f00180018, extendPacket1 0x3000300040004000400050005000600050005000500060007000700060006, extendPacket1 0x1441144161801e00618004b0300304c804b03003181804b01212240961801e00⟩,
      ⟨extendPacket1 0x2100210038001501a8003b001b000f003b001b0064000b00030015000e0016, extendPacket1 0x5000500060005000500070007000700070007000600050001000400030005, extendPacket1 0x4411441152802d0001e00c214803004b0c214803282800000000000000000000⟩,
      ⟨extendPacket1 0x31003100030003000201ab0008000b01ab00080003000b00030015000e0016, extendPacket1 0x7000700010001000100040002000500040002000100050001000400030005, extendPacket1 0x5005500500000000000000000000000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x64a864a8720a0a0a708825b27d1252cf25ba7d1a24cd1ab457934d1068891659⟩,
      ⟨0, 2, extendPacket1 0x14201420314a14c531fd1a83079054e41a8307987ca91ca85bb26e1d23c95ccd⟩,
      ⟨1, 2, extendPacket1 0x2174217462832313603c6a0b7e2b16a26a0b7e2b08fb16a20127271b62831c53⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3025

namespace Levine.ChartWalshPrice.SignedPivot5_3025

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 3025 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3025 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3025

namespace Levine.ChartWalshPrice.SignedPivot5_3025

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 5 3025 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3025
