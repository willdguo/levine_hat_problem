import Levine.ChartWalshData.SignedPivot4_5617Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_5617

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 5617 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5617


namespace Levine.ChartWalshPrice.SignedPivot4_5617

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5617 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x6700670067006700c1003400c20011, 0x69006900690069000e005a0054005e], 6, ![
    ⟨extendPacket0 0x2a002a002a002a002a00f100f100c2, extendPacket0 0x18821882188218821882204120411202⟩,
    ⟨extendPacket0 0xb100b100b100b1003c00c200080044, extendPacket0 0xa410a410a410a41068812027f805278⟩,
    ⟨extendPacket0 0x8000800080008000c00080002000f1, extendPacket0 0x5e645e645e645e6474645e6401642041⟩,
    ⟨extendPacket0 0x3c003c003c003c00d0007000340080, extendPacket0 0x68806880688068874702b7079085e64⟩,
    ⟨extendPacket0 0x9000900090009000b10048008200e8, extendPacket0 0x5e705e705e705e700a41558038020a80⟩,
    ⟨extendPacket0 0xe000e000e000e000e000d400d000a0, extendPacket0 0x750075007500750075000c0874705f00⟩], [
    ⟨16, [
      ⟨extendPacket0 0xb100b100b100b10016000100080006, extendPacket0 0x20002000200020003000d0002000b, extendPacket0 0xa410a410a410a410a0a05052a801818⟩,
      ⟨extendPacket0 0xaa00aa00aa00aa000a000a001400ac, extendPacket0 0x500050005000500250016000c0012, extendPacket0 0x6600660066006608a2018628281818⟩,
      ⟨extendPacket0 0x16001600160016001c000b001c0006, extendPacket0 0x90009000900090026001b000e000b, extendPacket0 0xa0a0a0a0a0a0a0a02a8048302a80000⟩,
      ⟨extendPacket0 0xd000d000d000d0016000100080006, extendPacket0 0xe000e000e000e0003000d0002000b, extendPacket0 0x2d002d002d002d0000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x19541954195419541e8a024321420018⟩,
      ⟨0, 2, extendPacket0 0xbe00be00be00be0d2b220700000000⟩,
      ⟨0, 3, extendPacket0 0xa0a0a0a0a0a0a0a0000000021421280⟩,
      ⟨0, 4, extendPacket0 0x1c500001b04⟩,
      ⟨0, 5, extendPacket0 0x803000000000000⟩,
      ⟨1, 2, extendPacket0 0x1177117711771177132b06cf2af00000⟩,
      ⟨1, 3, extendPacket0 0x21d021d021d021d000003860e9a0018⟩,
      ⟨1, 4, extendPacket0 0x18⟩,
      ⟨1, 5, extendPacket0 0x209000000000000⟩,
      ⟨2, 3, extendPacket0 0xbe00be00be00be0000220700610000⟩,
      ⟨2, 4, extendPacket0 0x4ed00000000⟩,
      ⟨3, 4, extendPacket0 0x1a400000a0a⟩,
      ⟨3, 5, extendPacket0 0x4a40000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5617


namespace Levine.ChartWalshPrice.SignedPivot4_5617

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 5617 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5617 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5617


namespace Levine.ChartWalshPrice.SignedPivot4_5617

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 5617 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5617
