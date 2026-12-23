import Levine.ChartWalshData.SignedPivot3_592Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot3_592

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 7 1 0

def packet5 : Section.Packet :=
  ⟨1, masks 7 1 [0x1a006a], 6, ![
    ⟨extendPacket5 0x590059, extendPacket5 0x4810481⟩,
    ⟨extendPacket5 0x3c003c, extendPacket5 0x6a806a8⟩,
    ⟨extendPacket5 0x2a0022, extendPacket5 0x18a26722⟩,
    ⟨extendPacket5 0x600060, extendPacket5 0x2f042f04⟩,
    ⟨extendPacket5 0x780070, extendPacket5 0x50902f10⟩,
    ⟨extendPacket5 0x400048, extendPacket5 0x2e4051c0⟩], [
    ⟨16, [
      ⟨extendPacket5 0x1d0005, extendPacket5 0x13000b, extendPacket5 0x40a12805⟩,
      ⟨extendPacket5 0xb001b, extendPacket5 0x15000d, extendPacket5 0x334803⟩,
      ⟨extendPacket5 0xe0056, extendPacket5 0x1e0026, extendPacket5 0x60183048⟩,
      ⟨extendPacket5 0x190014, extendPacket5 0x21002a, extendPacket5 0x20c15028⟩,
      ⟨extendPacket5 0xf000a, extendPacket5 0x27002c, extendPacket5 0x4b0066⟩], [
      ⟨0, 1, extendPacket5 0x24c0435⟩,
      ⟨0, 2, extendPacket5 0x14c46537⟩,
      ⟨0, 3, extendPacket5 0x22080156⟩,
      ⟨0, 4, extendPacket5 0x54d40000⟩,
      ⟨1, 2, extendPacket5 0x46745e8⟩,
      ⟨1, 3, extendPacket5 0x220808dd⟩,
      ⟨1, 4, extendPacket5 0x69a0000⟩,
      ⟨1, 5, extendPacket5 0x2fd0156⟩,
      ⟨2, 3, extendPacket5 0x22082954⟩,
      ⟨2, 4, extendPacket5 0x408b0000⟩,
      ⟨2, 5, extendPacket5 0x266718b⟩,
      ⟨3, 4, extendPacket5 0x62180000⟩,
      ⟨3, 5, extendPacket5 0x220811df⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x56001e, extendPacket5 0x260006, extendPacket5 0x3048410a⟩,
      ⟨extendPacket5 0x1c0011, extendPacket5 0x2a0021, extendPacket5 0x2a84141⟩,
      ⟨extendPacket5 0xa000f, extendPacket5 0x2c0027, extendPacket5 0x8a2004b⟩,
      ⟨extendPacket5 0x4001e, extendPacket5 0x320006, extendPacket5 0x18600000⟩,
      ⟨extendPacket5 0x12001e, extendPacket5 0x340006, extendPacket5 0x22220000⟩], [
      ⟨0, 1, extendPacket5 0x41f⟩,
      ⟨0, 2, extendPacket5 0x14c4450b⟩,
      ⟨0, 4, extendPacket5 0x14c40000⟩,
      ⟨1, 2, extendPacket5 0xedc4494⟩,
      ⟨1, 3, extendPacket5 0x22080000⟩,
      ⟨1, 4, extendPacket5 0x6010000⟩,
      ⟨1, 5, extendPacket5 0x17c⟩,
      ⟨2, 3, extendPacket5 0xa0a0000⟩,
      ⟨2, 4, extendPacket5 0x18cf0000⟩,
      ⟨2, 5, extendPacket5 0x24c41f7⟩,
      ⟨3, 4, extendPacket5 0x22080000⟩,
      ⟨4, 5, extendPacket5 0x24c0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x3c0015, extendPacket5 0x20013, extendPacket5 0x2a80c21⟩,
      ⟨extendPacket5 0x2a000b, extendPacket5 0x40015, extendPacket5 0x8a20483⟩,
      ⟨extendPacket5 0x5001a, extendPacket5 0xb0034, extendPacket5 0x90908a2⟩,
      ⟨extendPacket5 0x130015, extendPacket5 0xd0013, extendPacket5 0x3030000⟩], [
      ⟨0, 1, extendPacket5 0x2fd00e3⟩,
      ⟨0, 2, extendPacket5 0x8f7019f⟩,
      ⟨0, 3, extendPacket5 0x942⟩,
      ⟨1, 2, extendPacket5 0xa200435⟩,
      ⟨1, 3, extendPacket5 0x34809a1⟩,
      ⟨1, 5, extendPacket5 0x1b5⟩,
      ⟨2, 3, extendPacket5 0x9420968⟩,
      ⟨2, 5, extendPacket5 0x19f⟩,
      ⟨3, 5, extendPacket5 0x98b⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x16000e, extendPacket5 0x6001e, extendPacket5 0x1e00001e⟩,
      ⟨extendPacket5 0x180001, extendPacket5 0x180039, extendPacket5 0x1e000055⟩,
      ⟨extendPacket5 0x16001f, extendPacket5 0x6003f, extendPacket5 0x4b⟩], [
      ⟨0, 1, extendPacket5 0x41f⟩,
      ⟨0, 2, extendPacket5 0x14c4041f⟩,
      ⟨0, 3, extendPacket5 0x156⟩,
      ⟨0, 4, extendPacket5 0x14c40156⟩,
      ⟨1, 2, extendPacket5 0x18540580⟩,
      ⟨1, 3, extendPacket5 0x60101b5⟩,
      ⟨1, 4, extendPacket5 0x26601b5⟩,
      ⟨1, 5, extendPacket5 0x17c⟩,
      ⟨2, 3, extendPacket5 0x1a18017c⟩,
      ⟨2, 4, extendPacket5 0x18e5017c⟩,
      ⟨2, 5, extendPacket5 0xe3⟩,
      ⟨3, 5, extendPacket5 0x19f⟩,
      ⟨4, 5, extendPacket5 0x19f⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x1003c, extendPacket5 0x390002, extendPacket5 0x50502a8⟩,
      ⟨extendPacket5 0x600052, extendPacket5 0x80014, extendPacket5 0x2d004830⟩,
      ⟨extendPacket5 0x390004, extendPacket5 0x90032, extendPacket5 0x28056018⟩,
      ⟨extendPacket5 0x10039, extendPacket5 0x390009, extendPacket5 0x2a80⟩], [
      ⟨0, 1, extendPacket5 0x26606e2⟩,
      ⟨0, 2, extendPacket5 0x86c25bc⟩,
      ⟨0, 3, extendPacket5 0x21400942⟩,
      ⟨0, 4, extendPacket5 0x44d0000⟩,
      ⟨0, 5, extendPacket5 0x6010000⟩,
      ⟨1, 2, extendPacket5 0x67e0⟩,
      ⟨1, 3, extendPacket5 0xe3⟩,
      ⟨1, 4, extendPacket5 0x19f⟩,
      ⟨1, 5, extendPacket5 0x2a⟩,
      ⟨2, 3, extendPacket5 0x2b60⟩,
      ⟨2, 4, extendPacket5 0x203c⟩,
      ⟨2, 5, extendPacket5 0x6128⟩,
      ⟨3, 4, extendPacket5 0x1040942⟩,
      ⟨3, 5, extendPacket5 0x1040000⟩,
      ⟨4, 5, extendPacket5 0x19f⟩]⟩]⟩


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
theorem packet5_ok : packet5.valid 3 592 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 592 ledger0.rates packet5 = true)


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
def block5 : Section.Block 3 592 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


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
theorem paid5 : Section.Scores.paid block5 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_592
