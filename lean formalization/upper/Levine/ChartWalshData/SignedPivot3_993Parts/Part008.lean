import Levine.ChartWalshData.SignedPivot3_993Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 1 0

def packet4 : Section.Packet :=
  ⟨1, masks 7 1 [0x110034, 0x2a0038], 5, ![
    ⟨extendPacket4 0x2c0031, extendPacket4 0x2b85001⟩,
    ⟨extendPacket4 0x4a0042, extendPacket4 0x1827e02⟩,
    ⟨extendPacket4 0x390040, extendPacket4 0x2f811864⟩,
    ⟨extendPacket4 0x28005c, extendPacket4 0x7ac01f88⟩,
    ⟨extendPacket4 0x680070, extendPacket4 0x62a41d30⟩], [
    ⟨16, [
      ⟨extendPacket4 0x40002, extendPacket4 0x90006, extendPacket4 0x780066⟩,
      ⟨extendPacket4 0xe0003, extendPacket4 0x130013, extendPacket4 0x1e0033⟩,
      ⟨extendPacket4 0xa0001, extendPacket4 0x1a0015, extendPacket4 0x660055⟩], [
      ⟨0, 1, extendPacket4 0xfb101f⟩,
      ⟨0, 2, extendPacket4 0x2804106f⟩,
      ⟨0, 3, extendPacket4 0x8590000⟩,
      ⟨0, 4, extendPacket4 0x20be0000⟩,
      ⟨1, 2, extendPacket4 0x1a4f⟩,
      ⟨1, 3, extendPacket4 0xcf0000⟩,
      ⟨1, 4, extendPacket4 0x81e⟩,
      ⟨2, 3, extendPacket4 0x312⟩,
      ⟨2, 4, extendPacket4 0x976⟩,
      ⟨3, 4, extendPacket4 0xcf0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x2c0040, extendPacket4 0x10004, extendPacket4 0x2a81860⟩,
      ⟨extendPacket4 0x15001c, extendPacket4 0x5000c, extendPacket4 0x2d0001e0⟩,
      ⟨extendPacket4 0x44001d, extendPacket4 0x110019, extendPacket4 0x60185280⟩,
      ⟨extendPacket4 0x1b006d, extendPacket4 0x160009, extendPacket4 0x4c804b00⟩,
      ⟨extendPacket4 0x660040, extendPacket4 0x30004, extendPacket4 0x3300000⟩], [
      ⟨0, 1, extendPacket4 0x3b50000⟩,
      ⟨0, 2, extendPacket4 0x502082a⟩,
      ⟨0, 3, extendPacket4 0x48050190⟩,
      ⟨0, 4, extendPacket4 0x185028⟩,
      ⟨1, 2, extendPacket4 0xd8c1801⟩,
      ⟨1, 3, extendPacket4 0x41881801⟩,
      ⟨2, 3, extendPacket4 0x418801e0⟩,
      ⟨2, 4, extendPacket4 0x2cca0000⟩,
      ⟨3, 4, extendPacket4 0x282⟩]⟩]⟩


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
theorem packet4_ok : packet4.valid 3 993 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 993 ledger0.rates packet4 = true)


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
def block4 : Section.Block 3 993 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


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
theorem paid4 : Section.Scores.paid block4 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993
