import Levine.ChartWalshData.SignedPivot3_993Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 2 0

def packet3 : Section.Packet :=
  ⟨2, masks 7 2 [0x42004200720042, 0x19005800580014], 5, ![
    ⟨extendPacket3 0x24003900390015, extendPacket3 0x7d382f812f812d39⟩,
    ⟨extendPacket3 0x31002400540008, extendPacket3 0x50017d3860087f80⟩,
    ⟨extendPacket3 0x180018004a0034, extendPacket3 0x7f947f9401827d2c⟩,
    ⟨extendPacket3 0x20002000680020, extendPacket3 0x540054062a40540⟩,
    ⟨extendPacket3 0x42004a00500042, extendPacket3 0x7e02018218707e02⟩], [
    ⟨8, [
      ⟨extendPacket3 0x3c001d001e0015, extendPacket3 0x5000300060001, extendPacket3 0x2a8502861800909⟩,
      ⟨extendPacket3 0xd0021003c0008, extendPacket3 0x70005000a0002, extendPacket3 0x408c500502a87800⟩,
      ⟨extendPacket3 0x11001900050021, extendPacket3 0xa0009000b0005, extendPacket3 0x414120c128285005⟩,
      ⟨extendPacket3 0x90004006d0034, extendPacket3 0xe000a00030004, extendPacket3 0x2d000784b00210c⟩,
      ⟨extendPacket3 0x5a0038001e0015, extendPacket3 0x14000c00060001, extendPacket3 0x186209400000000⟩,
      ⟨extendPacket3 0x57001d001e0015, extendPacket3 0x13000300060001, extendPacket3 0x33000000000000⟩], [
      ⟨0, 1, extendPacket3 0x116b0028400c7800⟩,
      ⟨0, 2, extendPacket3 0x447521c50184214f⟩,
      ⟨0, 3, extendPacket3 0x5000014f2aaa0000⟩,
      ⟨0, 4, extendPacket3 0x1723000000000000⟩,
      ⟨1, 2, extendPacket3 0x206515360015000⟩,
      ⟨1, 3, extendPacket3 0x100f017b00000000⟩,
      ⟨1, 4, extendPacket3 0x100f000000000000⟩,
      ⟨2, 3, extendPacket3 0x3d2001c00000000⟩,
      ⟨2, 4, extendPacket3 0x4d6000000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x150018001b001d, extendPacket3 0x30004000d0003, extendPacket3 0x528198048031221⟩,
      ⟨extendPacket3 0x18003c00040001, extendPacket3 0x400060012000d, extendPacket3 0x1e0002a848301111⟩,
      ⟨extendPacket3 0x4000500230057, extendPacket3 0x9000700150011, extendPacket3 0x1818090900330330⟩,
      ⟨extendPacket3 0x660001001b001d, extendPacket3 0x11000d000d0003, extendPacket3 0x330111100000000⟩,
      ⟨extendPacket3 0x150057001b001d, extendPacket3 0x30013000d0003, extendPacket3 0x33000000000⟩], [
      ⟨0, 1, extendPacket3 0x52a182968100527⟩,
      ⟨0, 2, extendPacket3 0x1801034a281c0011⟩,
      ⟨0, 3, extendPacket3 0x181d0087292b0513⟩,
      ⟨0, 4, extendPacket3 0x7300648289b0034⟩,
      ⟨1, 2, extendPacket3 0xb360011143⟩,
      ⟨1, 3, extendPacket3 0x101060011204⟩,
      ⟨1, 4, extendPacket3 0x3460350645⟩,
      ⟨2, 3, extendPacket3 0x1030000⟩,
      ⟨2, 4, extendPacket3 0x648000000b30000⟩,
      ⟨3, 4, extendPacket3 0x58500000780⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993


namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 993 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 993 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993


namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 993 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993


namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993
