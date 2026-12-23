import Levine.ChartWalshData.SignedPivot3_79Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot3_79

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 3 79 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_79


namespace Levine.ChartWalshPrice.SignedPivot3_79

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

end Levine.ChartWalshPrice.SignedPivot3_79


namespace Levine.ChartWalshPrice.SignedPivot3_79

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 7 2 [0x42004200320042, 0x39003800440034], 5, ![
    ⟨extendPacket1 0x2c003100310031, extendPacket1 0x7a8550155015501⟩,
    ⟨extendPacket1 0x39002c00080008, extendPacket1 0x2a8107a87f807f80⟩,
    ⟨extendPacket1 0x18001800120030, extendPacket1 0x7f847f8466620054⟩,
    ⟨extendPacket1 0x28002800300024, extendPacket1 0x7fd07fd000547828⟩,
    ⟨extendPacket1 0x5a005a00440072, extendPacket1 0x17c217c276586812⟩], [
    ⟨16, [
      ⟨extendPacket1 0x15001d00080008, extendPacket1 0x3000300020002, extendPacket1 0x909108907801980⟩,
      ⟨extendPacket1 0x18001800230015, extendPacket1 0x4000400050009, extendPacket1 0x1980198003030909⟩,
      ⟨extendPacket1 0xd0005002b001d, extendPacket1 0x700070007000b, extendPacket1 0x1089090904831089⟩], [
      ⟨0, 1, extendPacket1 0x994119601810181⟩,
      ⟨0, 2, extendPacket1 0x1108180307800000⟩,
      ⟨0, 3, extendPacket1 0x1982⟩,
      ⟨1, 2, extendPacket1 0x1803088a028a0000⟩,
      ⟨1, 3, extendPacket1 0x88a⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x28002800010001, extendPacket1 0x8000800090005, extendPacket1 0x1980198000550055⟩,
      ⟨extendPacket1 0x11001900090009, extendPacket1 0xa0009000b0007, extendPacket1 0x1111089100550055⟩,
      ⟨extendPacket1 0x9000100010001, extendPacket1 0xe000d00090005, extendPacket1 0x891111100000000⟩], [
      ⟨0, 1, extendPacket1 0x6014801⟩,
      ⟨0, 2, extendPacket1 0x180307800000⟩,
      ⟨0, 3, extendPacket1 0xcc00000000⟩,
      ⟨0, 4, extendPacket1 0x415800004980⟩,
      ⟨1, 2, extendPacket1 0x1803018105440044⟩,
      ⟨1, 3, extendPacket1 0x14c0000001c0000⟩,
      ⟨1, 4, extendPacket1 0x8d801810000411c⟩,
      ⟨2, 3, extendPacket1 0x52005200000000⟩,
      ⟨2, 4, extendPacket1 0x8d840d900000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_79


namespace Levine.ChartWalshPrice.SignedPivot3_79

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 79 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 79 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_79
