import Levine.ChartWalshData.SignedPivot5_2120Batched.Batch001

namespace Levine.ChartWalshPrice.SignedPivot5_2120

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 5 2120 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 2120 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2120

namespace Levine.ChartWalshPrice.SignedPivot5_2120

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 5 16 ![0x20aa8a0, 0x400000000000000000000000000000000000000000000000000000000000c808c8, 0x8000000000000000000000000000600000000000000000000000000000006000000000000000000000000000000004, 0xb000000000000000000000000000600000000000000000000000000000006000000000000000000000000000c0f060, 0xa000000000000000000000000000400000000000000000000000000000000000000000000000000000000002024a48, 0x300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000180c, 0x2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008204, 0x300ea00, 0x2000000000000000000000000000000020000000000000000000000000008a502a, 0x800000000000000000000000000000000000000000000000000000000000400000000000000000000000000108034c, 0x8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000429906, 0xb000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000af0, 0x800000000000000000000000000000000000000000000000000000000000400000000000000000000000000142205a, 0x300000000000000000000000000020000000000000000000000000000000200000000000000000000000000000c31c, 0x1824992]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2120

namespace Levine.ChartWalshPrice.SignedPivot5_2120

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 5 2120 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 2120 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2120

namespace Levine.ChartWalshPrice.SignedPivot5_2120

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2120

namespace Levine.ChartWalshPrice.SignedPivot5_2120

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 2120 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2120

namespace Levine.ChartWalshPrice.SignedPivot5_2120

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2120 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 4 0

def packet0 : Section.Packet :=
  ⟨4, masks 9 4 [0x1d9019900d6011f019d011b019701150094019301530091], 3, ![
    ⟨extendPacket0 0x1000100010001000200020001000300020003000300020001000300030002, extendPacket0 0x5555555555555555666666665555333366663333333366665555333333336666⟩,
    ⟨extendPacket0 0x20002000200020009000400060086000501b3000801b200d80008010601b2, extendPacket0 0x66666666666666662ad578781e1e121e2d2d2b477f807e1272a47f800a3e7e12⟩,
    ⟨extendPacket0 0x400040004000400110009000801f0000900c7001100c70017001100fb00c7, extendPacket0 0x787878787878787855512ad57f8019542ad5466b5551466b4b4f555141c7466b⟩], [
    ⟨16, [
      ⟨extendPacket0 0x3000300030003000b000600080003000b0003000b00020001000b00030002, extendPacket0 0x3000300030003000300030004000100050001000300010001000300010001, extendPacket0 0x3300330033003300048318186600330004b030304c80242455004c8021120660⟩,
      ⟨extendPacket0 0x40004000400040011000900090086000c0174001101750017001101060175, extendPacket0 0x4000400040004000400040005000200060006000400060004000400020006, extendPacket0 0x78007800780078005500285002d0120c0528282844112828410a4411001e0078⟩,
      ⟨extendPacket0 0x50005000500050013000d000e0085000e0177001901770016001901050177, extendPacket0 0x5000500050005000500060006000300070007000600070005000600030007, extendPacket0 0x909090909090909030310896018210c0198181808910c0c140a0891210c0618⟩,
      ⟨extendPacket0 0x60006000600060018000f000f0003000b0003000b00020001000b00030002, extendPacket0 0x6000600060006000600070007000100050001000300010001000300010001, extendPacket0 0xa0a0a0a0a0a0a0a528020c104c8000000000000000000000000000000000000⟩,
      ⟨extendPacket0 0x7000700070007000b000600080003000b0003000b00020001000b00030002, extendPacket0 0x7000700070007000300030004000100050001000300010001000300010001, extendPacket0 0x4803480348034803000000000000000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x532b532b532b532b0282380d20d82208157d3c5a58d46c040a0558dc20d802d0⟩,
      ⟨0, 2, extendPacket0 0x31a831a831a831a8070640d90626508e040d31fa1e005dac472e1e00002e3378⟩,
      ⟨1, 2, extendPacket0 0x220822082208220856af585e64a5112244d411225e8b61a414055e8b112225a4⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2120
