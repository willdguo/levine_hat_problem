import Levine.ChartWalshData.SignedPivot4_1304Batched.Batch002

namespace Levine.ChartWalshPrice.SignedPivot4_1304

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 1304 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1304 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1304

namespace Levine.ChartWalshPrice.SignedPivot4_1304

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 1304 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1304

namespace Levine.ChartWalshPrice.SignedPivot4_1304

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

end Levine.ChartWalshPrice.SignedPivot4_1304

namespace Levine.ChartWalshPrice.SignedPivot4_1304

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 4 0

def packet1 : Section.Packet :=
  ⟨4, masks 8 4 [0xa200320092003700a7006500e60092007300d6001100a700f2009200760011, 0x9d009d003d00aa003a00fa007b0038009d00fa00be00380029006800eb00b6], 3, ![
    ⟨extendPacket1 0x5000500050005000500050007000100070001000600030004000100070006, extendPacket1 0x2d2d2d2d2d2d2d2d2d2d2d2d4b4b55554b4b55551e1e3333787855554b4b1e1e⟩,
    ⟨extendPacket1 0x900090009000b000b000a00090004000b000e000a00050009000400090008, extendPacket1 0x2ad52ad52ad54cb34cb319e62ad578784cb3619e19e62d2d2ad578782ad57f80⟩,
    ⟨extendPacket1 0x11001300130011001300120011001a00110012001300180012001200130013, extendPacket1 0x555133373337555133376662555119e25551666233377f846662666233373337⟩], [
    ⟨16, [
      ⟨extendPacket1 0x5000500050005000b000500090001000b0013000c001b000900010014001b, extendPacket1 0x1000100010001000200010002000100020005000300050002000100050006, extendPacket1 0x242424242424280548032424280544444803111101e0003322444444186040a1⟩,
      ⟨extendPacket1 0x900090009000e0016000a000e0005001a001c0013001d000d0005001a001d, extendPacket1 0x2000200020003000500020003000300060006000400060003000300060007, extendPacket1 0x2244028502856006140a18066006242408a20198033040a142242424186040a1⟩,
      ⟨extendPacket1 0x11001300130011001800120011001a001d001d0019001e001200120014001b, extendPacket1 0x4000400040004000600040004000400070007000600070004000400050006, extendPacket1 0x14412222222241411e004422441101e040a1108902d040926060606000000000⟩,
      ⟨extendPacket1 0x1d001f001f001a001d00180016001e000b0013000c001b000900010014001b, extendPacket1 0x7000700070006000700060005000600020005000300050002000100050006, extendPacket1 0x1221048304830942420978000c12618000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x377515a125a77d17441a20062c366da415a15bdb70f026b3202460040f706291⟩,
      ⟨0, 2, extendPacket1 0x16f0642644220c901ad13c3244220a5844224196198064e86a21106816f06a21⟩,
      ⟨1, 2, extendPacket1 0x174003a723a3464350025002480360b5090941551be822224948742457600a58⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xc000c000c000b000500170018001b0007000100150005001b001300130013, extendPacket1 0x3000300030002000100050006000500010001000500020006000500040004, extendPacket1 0x660066006604803002d4209348004834803444424090c0c0483030312212121⟩,
      ⟨extendPacket1 0x14001600160014000e001d001f001f0011000e001f0006001f0017001d0015, extendPacket1 0x5000500050005000300070007000700040002000700030007000700070005, extendPacket1 0x60601e001e007800001e4209348004834411600624090c0c0483030312212121⟩,
      ⟨extendPacket1 0x18001a001a001f001300170018001b0016001200150005001b001300130013, extendPacket1 0x6000600060007000400050006000500050004000500020006000500040004, extendPacket1 0x660018601860300300330000000000000c122442000000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x22220f700f7038421259607964d00fc114452404270a0f4823a3678104330351⟩,
      ⟨0, 2, extendPacket1 0x442216f016f04803442200f416f06840489064d04982014d2697609816f06a21⟩,
      ⟨1, 2, extendPacket1 0x426a136013605002045f6235424841c6024364132e03035120384613166a0a58⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1304

namespace Levine.ChartWalshPrice.SignedPivot4_1304

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 1304 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1304 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1304

namespace Levine.ChartWalshPrice.SignedPivot4_1304

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 1304 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1304
