import Levine.ChartWalshData.SignedPivot3_592Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_592

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 7 2 [0x72007200240013, 0x780078001a002d], 5, ![
    ⟨extendPacket1 0x51005100590059, extendPacket1 0x7b017b0104810481⟩,
    ⟨extendPacket1 0x3400340052004c, extendPacket1 0x79287928483229b8⟩,
    ⟨extendPacket1 0x2a002a00180052, extendPacket1 0x18a218a27f944832⟩,
    ⟨extendPacket1 0x300030003c0068, extendPacket1 0x150015006a85084⟩,
    ⟨extendPacket1 0x60006000400040, extendPacket1 0x2f042f042e402e40⟩], [
    ⟨16, [
      ⟨extendPacket1 0x2a002a00520015, extendPacket1 0x4000400020003, extendPacket1 0x8a208a248302409⟩,
      ⟨extendPacket1 0x1e001e000b000b, extendPacket1 0x6000600030005, extendPacket1 0x6180618004b004b0⟩,
      ⟨extendPacket1 0x4000400180019, extendPacket1 0xa000a00040011, extendPacket1 0x78007800660020c1⟩,
      ⟨extendPacket1 0x1a001a0019000c, extendPacket1 0xc000c00110012, extendPacket1 0x112211222a800078⟩,
      ⟨extendPacket1 0x5000500520015, extendPacket1 0x13001300020003, extendPacket1 0x505050500000000⟩,
      ⟨extendPacket1 0x1000100520015, extendPacket1 0x19001900020003, extendPacket1 0x505050500000000⟩], [
      ⟨0, 1, extendPacket1 0x102110210cac0c3b⟩,
      ⟨0, 2, extendPacket1 0x71387138205204cc⟩,
      ⟨0, 3, extendPacket1 0x680b680b00000000⟩,
      ⟨0, 4, extendPacket1 0x68c08c7⟩,
      ⟨1, 2, extendPacket1 0x990099048400030⟩,
      ⟨1, 4, extendPacket1 0x404040400002078⟩,
      ⟨2, 3, extendPacket1 0x2a002a00000000⟩,
      ⟨2, 4, extendPacket1 0x2e030000⟩,
      ⟨3, 4, extendPacket1 0x404040400000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x1b001b00130052, extendPacket1 0x15001500070004, extendPacket1 0x4803480312214830⟩,
      ⟨extendPacket1 0x1f001f00120012, extendPacket1 0x1f001f00120014, extendPacket1 0x3003300306606060⟩,
      ⟨extendPacket1 0x51005100010007, extendPacket1 0x1000100150017, extendPacket1 0x7800780000554848⟩,
      ⟨extendPacket1 0x1b001b000a0024, extendPacket1 0x1500150016000a, extendPacket1 0x18066018⟩,
      ⟨extendPacket1 0x1b001b006e0052, extendPacket1 0x150015000a0004, extendPacket1 0xc120000⟩], [
      ⟨0, 1, extendPacket1 0x3823382300b1001a⟩,
      ⟨0, 2, extendPacket1 0x7138713814c444d0⟩,
      ⟨0, 3, extendPacket1 0x3809380904c00000⟩,
      ⟨0, 4, extendPacket1 0x7800780002c1084a⟩,
      ⟨1, 2, extendPacket1 0x912091202d72818⟩,
      ⟨1, 3, extendPacket1 0x825082508462048⟩,
      ⟨1, 4, extendPacket1 0x2662078⟩,
      ⟨2, 3, extendPacket1 0x2a002a00b14091⟩,
      ⟨2, 4, extendPacket1 0x1ed80c11⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_592


namespace Levine.ChartWalshPrice.SignedPivot3_592

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 592 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 592 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_592


namespace Levine.ChartWalshPrice.SignedPivot3_592

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 592 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_592


namespace Levine.ChartWalshPrice.SignedPivot3_592

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_592
