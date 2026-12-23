import Levine.ChartWalshData.SignedPivot3_89Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot3_89

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 3 89 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_89


namespace Levine.ChartWalshPrice.SignedPivot3_89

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

end Levine.ChartWalshPrice.SignedPivot3_89


namespace Levine.ChartWalshPrice.SignedPivot3_89

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 7 3 [0x440044004400440053001200610011, 0x1a001a001a00580044004400440044], 5, ![
    ⟨extendPacket1 0x390039003900390031002100120002, extendPacket1 0x2a812a812a812a815501550566626666⟩,
    ⟨extendPacket1 0x1200120012001a0008000800080008, extendPacket1 0x66626662666219e27f807f807f807f80⟩,
    ⟨extendPacket1 0x180018001800180012001200100031, extendPacket1 0x7f847f847f847f846662666200045501⟩,
    ⟨extendPacket1 0x200020002000200020002000310020, extendPacket1 0x500050005000500050005055010050⟩,
    ⟨extendPacket1 0x4400440044004c0054004400640044, extendPacket1 0x6f686f686f6810e86f6c6f686f386f68⟩], [
    ⟨16, [
      ⟨extendPacket1 0x1800180018001a0008000800080008, extendPacket1 0x40004000400020002000200020002, extendPacket1 0x19801980198019800780198007801980⟩,
      ⟨extendPacket1 0x190019001900190023000100230011, extendPacket1 0x9000900090009000500090009000c, extendPacket1 0x8910891089108910303111103031111⟩,
      ⟨extendPacket1 0x1000100010001002b0009002b0019, extendPacket1 0xd000d000d000d0007000b000b000e, extendPacket1 0x11111111111111110483089104830891⟩], [
      ⟨0, 1, extendPacket1 0x684068406841a0c01851f81028a0558⟩,
      ⟨0, 2, extendPacket1 0x1f811f811f8101890784078800000788⟩,
      ⟨0, 3, extendPacket1 0x8880888088808880000110807880000⟩,
      ⟨1, 2, extendPacket1 0x2d002d002d013d80286055800001f81⟩,
      ⟨1, 3, extendPacket1 0x1108000008d2018919da⟩,
      ⟨2, 3, extendPacket1 0x115211521152005a0000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_89


namespace Levine.ChartWalshPrice.SignedPivot3_89

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 89 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 89 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_89
