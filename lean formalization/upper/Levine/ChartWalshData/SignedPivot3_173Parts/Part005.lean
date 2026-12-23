import Levine.ChartWalshData.SignedPivot3_173Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 7 2 [0x36003600740036, 0x780078002a007a], 5, ![
    ⟨extendPacket1 0x31003100390031, extendPacket1 0x540154012b815401⟩,
    ⟨extendPacket1 0x520052005a005a, extendPacket1 0x7602760209820982⟩,
    ⟨extendPacket1 0x30003000500030, extendPacket1 0x154015410640154⟩,
    ⟨extendPacket1 0x640064002c0064, extendPacket1 0x6948694806a86948⟩,
    ⟨extendPacket1 0x48004800680048, extendPacket1 0x6fe06fe06eb06fe0⟩], [
    ⟨16, [
      ⟨extendPacket1 0x10001000a0001, extendPacket1 0x5000500060005, extendPacket1 0x5555555501e01441⟩,
      ⟨extendPacket1 0x700070015000f, extendPacket1 0xb000b0009000b, extendPacket1 0x4848484809093003⟩,
      ⟨extendPacket1 0x60006001f0012, extendPacket1 0xe000e000f0012, extendPacket1 0x1e001e004b2442⟩,
      ⟨extendPacket1 0x1a001a000b0001, extendPacket1 0x12001200130005, extendPacket1 0x1980198008a20000⟩,
      ⟨extendPacket1 0x1b001b000a0001, extendPacket1 0x17001700060005, extendPacket1 0x483048300000000⟩], [
      ⟨0, 1, extendPacket1 0x100310030b095527⟩,
      ⟨0, 2, extendPacket1 0x517c517c017b554b⟩,
      ⟨0, 3, extendPacket1 0x828082809107421⟩,
      ⟨0, 4, extendPacket1 0x10cf10cf08884408⟩,
      ⟨1, 2, extendPacket1 0x235c235c009b0968⟩,
      ⟨1, 3, extendPacket1 0x4047404702be40e7⟩,
      ⟨1, 4, extendPacket1 0x44f044f00a70142⟩,
      ⟨2, 3, extendPacket1 0x203e203e00784803⟩,
      ⟨2, 4, extendPacket1 0x3c203c200000142⟩,
      ⟨3, 4, extendPacket1 0x844084400a76482⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x2c002c002c000e, extendPacket1 0x1800180008000e, extendPacket1 0x2a802a802a84114⟩,
      ⟨extendPacket1 0x1c001c00010013, extendPacket1 0x1c001c00150017, extendPacket1 0x78007841140330⟩,
      ⟨extendPacket1 0x640064001e001c, extendPacket1 0x80008001a001c, extendPacket1 0x4848484861800660⟩,
      ⟨extendPacket1 0x5400540014006b, extendPacket1 0xc000c001c0003, extendPacket1 0x6018601800784c80⟩,
      ⟨extendPacket1 0x4800480039006a, extendPacket1 0x10001000010006, extendPacket1 0x2a802a802a8008c4⟩,
      ⟨extendPacket1 0x2c002c0069000e, extendPacket1 0x1800180005000e, extendPacket1 0x8c40000⟩], [
      ⟨0, 1, extendPacket1 0x23904c80⟩,
      ⟨0, 2, extendPacket1 0x4408440809684532⟩,
      ⟨0, 3, extendPacket1 0x2b240000⟩,
      ⟨0, 4, extendPacket1 0x609a4628⟩,
      ⟨1, 2, extendPacket1 0x2409240900000968⟩,
      ⟨1, 3, extendPacket1 0x22541a5⟩,
      ⟨1, 4, extendPacket1 0x402c0220⟩,
      ⟨2, 3, extendPacket1 0x780014⟩,
      ⟨2, 4, extendPacket1 0x78007840cf0198⟩,
      ⟨3, 4, extendPacket1 0x2a802a80483f46e6⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x1d001d004f001d, extendPacket1 0x190019000b0019, extendPacket1 0x4209420904834209⟩,
      ⟨extendPacket1 0x52005200450055, extendPacket1 0x20002000d0009, extendPacket1 0x6600660028052409⟩,
      ⟨extendPacket1 0x55005500260048, extendPacket1 0x90009000e0010, extendPacket1 0x2409240906066600⟩,
      ⟨extendPacket1 0x1d001d0038001d, extendPacket1 0x19001900140019, extendPacket1 0x2a800000⟩], [
      ⟨0, 1, extendPacket1 0x66006600009b0000⟩,
      ⟨0, 2, extendPacket1 0xa70000⟩,
      ⟨0, 3, extendPacket1 0x446444642ea46420⟩,
      ⟨0, 4, extendPacket1 0x404740472a800601⟩,
      ⟨1, 2, extendPacket1 0xa70000⟩,
      ⟨1, 3, extendPacket1 0x2250000⟩,
      ⟨1, 4, extendPacket1 0x2208220800000000⟩,
      ⟨2, 3, extendPacket1 0x4830000⟩,
      ⟨3, 4, extendPacket1 0x2208220800002208⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_173


namespace Levine.ChartWalshPrice.SignedPivot3_173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 173 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 173 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_173


namespace Levine.ChartWalshPrice.SignedPivot3_173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 173 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_173


namespace Levine.ChartWalshPrice.SignedPivot3_173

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

end Levine.ChartWalshPrice.SignedPivot3_173
