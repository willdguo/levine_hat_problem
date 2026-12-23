import Levine.ChartWalshData.SignedPivot4_1298Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_1298

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x11, 0x7c], 6, ![
    ⟨extendPacket1 0x62, extendPacket1 0x6006⟩,
    ⟨extendPacket1 0xa4, extendPacket1 0x6108⟩,
    ⟨extendPacket1 0x31, extendPacket1 0x5501⟩,
    ⟨extendPacket1 0xc8, extendPacket1 0x6090⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x1920⟩,
    ⟨extendPacket1 0xe0, extendPacket1 0x1f40⟩], [
    ⟨16, [
      ⟨extendPacket1 0x31, extendPacket1 0x4, extendPacket1 0x5500⟩,
      ⟨extendPacket1 0x95, extendPacket1 0x6, extendPacket1 0x2409⟩,
      ⟨extendPacket1 0x24, extendPacket1 0x12, extendPacket1 0x7800⟩,
      ⟨extendPacket1 0x15, extendPacket1 0x16, extendPacket1 0x909⟩], [
      ⟨0, 4, extendPacket1 0x6001⟩,
      ⟨1, 2, extendPacket1 0x6440⟩,
      ⟨1, 4, extendPacket1 0x1108⟩,
      ⟨2, 4, extendPacket1 0x1801⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x62, extendPacket1 0x1, extendPacket1 0x6006⟩,
      ⟨extendPacket1 0xe, extendPacket1 0xb, extendPacket1 0x2094⟩,
      ⟨extendPacket1 0x2a, extendPacket1 0x19, extendPacket1 0x10a4⟩,
      ⟨extendPacket1 0x1b, extendPacket1 0x1d, extendPacket1 0x33⟩,
      ⟨extendPacket1 0x9b, extendPacket1 0xd, extendPacket1 0x5005⟩], [
      ⟨0, 1, extendPacket1 0x2175⟩,
      ⟨0, 2, extendPacket1 0x616e⟩,
      ⟨0, 3, extendPacket1 0x6007⟩,
      ⟨0, 4, extendPacket1 0x6⟩,
      ⟨1, 3, extendPacket1 0x90⟩,
      ⟨2, 3, extendPacket1 0x201a⟩,
      ⟨2, 4, extendPacket1 0x1061⟩,
      ⟨3, 4, extendPacket1 0x90⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0xb1, extendPacket1 0x14, extendPacket1 0xc21⟩,
      ⟨extendPacket1 0x26, extendPacket1 0x23, extendPacket1 0x1e00⟩,
      ⟨extendPacket1 0x17, extendPacket1 0x27, extendPacket1 0x303⟩,
      ⟨extendPacket1 0xe2, extendPacket1 0x11, extendPacket1 0x1122⟩], [
      ⟨0, 1, extendPacket1 0x4172⟩,
      ⟨0, 2, extendPacket1 0x4533⟩,
      ⟨0, 4, extendPacket1 0x287a⟩,
      ⟨0, 5, extendPacket1 0x201a⟩,
      ⟨1, 2, extendPacket1 0x5113⟩,
      ⟨1, 4, extendPacket1 0x2913⟩,
      ⟨1, 5, extendPacket1 0x2532⟩,
      ⟨2, 4, extendPacket1 0x1d29⟩,
      ⟨2, 5, extendPacket1 0x1709⟩,
      ⟨4, 5, extendPacket1 0x909⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1298


namespace Levine.ChartWalshPrice.SignedPivot4_1298

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 1298 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1298 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1298


namespace Levine.ChartWalshPrice.SignedPivot4_1298

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 1298 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1298


namespace Levine.ChartWalshPrice.SignedPivot4_1298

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

end Levine.ChartWalshPrice.SignedPivot4_1298
