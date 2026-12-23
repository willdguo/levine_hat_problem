import Levine.ChartWalshData.SignedPivot4_4807Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_4807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4807 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4807 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4807


namespace Levine.ChartWalshPrice.SignedPivot4_4807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 4807 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4807


namespace Levine.ChartWalshPrice.SignedPivot4_4807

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

end Levine.ChartWalshPrice.SignedPivot4_4807


namespace Levine.ChartWalshPrice.SignedPivot4_4807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0xa5005100e40067, 0x99003c00d8005b], 6, ![
    ⟨extendPacket1 0xf2008200b100b1, extendPacket1 0x2312262214411441⟩,
    ⟨extendPacket1 0x8100d400c200c2, extendPacket1 0x15113c4822422242⟩,
    ⟨extendPacket1 0xb000b100c00080, extendPacket1 0x4114144144244044⟩,
    ⟨extendPacket1 0xd40080009400d4, extendPacket1 0x3c48404438283c48⟩,
    ⟨extendPacket1 0x40007000700098, extendPacket1 0x460053005303fd0⟩,
    ⟨extendPacket1 0xa800a800a800e8, extendPacket1 0x3e803e803e803ae0⟩], [
    ⟨16, [
      ⟨extendPacket1 0xf2000200b100a7, extendPacket1 0x100090001000b, extendPacket1 0x2112600614410a0a⟩,
      ⟨extendPacket1 0x810031000300a9, extendPacket1 0x2000c00130015, extendPacket1 0x1111500530032a80⟩,
      ⟨extendPacket1 0xa700f20019000e, extendPacket1 0xb00110021001e, extendPacket1 0xa0a211220c1208a⟩,
      ⟨extendPacket1 0x200a4001b00a7, extendPacket1 0x1500120027000b, extendPacket1 0x2222181804830000⟩,
      ⟨extendPacket1 0x15001500b100a7, extendPacket1 0x1a00160001000b, extendPacket1 0x909090900000000⟩,
      ⟨extendPacket1 0x1a000200b100a7, extendPacket1 0x3100090001000b, extendPacket1 0x1122000000000000⟩], [
      ⟨0, 1, extendPacket1 0x3296000036140232⟩,
      ⟨0, 2, extendPacket1 0x28220b804a90000⟩,
      ⟨0, 3, extendPacket1 0x98f608e20b6203a⟩,
      ⟨0, 4, extendPacket1 0x2208219a10890282⟩,
      ⟨0, 5, extendPacket1 0x107000006540000⟩,
      ⟨1, 2, extendPacket1 0x388b02820232⟩,
      ⟨1, 3, extendPacket1 0x2423141200002a30⟩,
      ⟨1, 4, extendPacket1 0x108911d4208a0282⟩,
      ⟨1, 5, extendPacket1 0x14200000208a0000⟩,
      ⟨2, 3, extendPacket1 0x20e2449f00000838⟩,
      ⟨2, 4, extendPacket1 0x68016f00000000⟩,
      ⟨2, 5, extendPacket1 0x2820000⟩,
      ⟨3, 4, extendPacket1 0x888000000000888⟩,
      ⟨3, 5, extendPacket1 0x643000000000000⟩,
      ⟨4, 5, extendPacket1 0x68000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1700a600020016, extendPacket1 0xf001b0006000a, extendPacket1 0x4b001e0022221e00⟩,
      ⟨extendPacket1 0xa800a800a80018, extendPacket1 0x20002000200014, extendPacket1 0x2a801e002a801e00⟩,
      ⟨extendPacket1 0x1800a600aa0016, extendPacket1 0x24001b0026000a, extendPacket1 0x6180000008a20000⟩], [
      ⟨0, 1, extendPacket1 0x1101ab122081420⟩,
      ⟨0, 2, extendPacket1 0x6099000014201420⟩,
      ⟨0, 3, extendPacket1 0xfa4061920b61420⟩,
      ⟨0, 4, extendPacket1 0x220800001420⟩,
      ⟨0, 5, extendPacket1 0x72c061906540000⟩,
      ⟨1, 2, extendPacket1 0x44ba000026a12208⟩,
      ⟨1, 3, extendPacket1 0xc36180108b40a75⟩,
      ⟨1, 4, extendPacket1 0x3c220000024d⟩,
      ⟨1, 5, extendPacket1 0x63c180126de0000⟩,
      ⟨2, 3, extendPacket1 0x4c32000018012802⟩,
      ⟨2, 5, extendPacket1 0x4291000004a90000⟩,
      ⟨3, 4, extendPacket1 0x847⟩,
      ⟨3, 5, extendPacket1 0xc21000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4807
