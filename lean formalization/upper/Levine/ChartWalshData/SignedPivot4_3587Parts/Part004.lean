import Levine.ChartWalshData.SignedPivot4_3587Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_3587

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 3587 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3587


namespace Levine.ChartWalshPrice.SignedPivot4_3587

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

end Levine.ChartWalshPrice.SignedPivot4_3587


namespace Levine.ChartWalshPrice.SignedPivot4_3587

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0x310057, 0x6e0039], 6, ![
    ⟨extendPacket1 0xc200c2, extendPacket1 0xd420d42⟩,
    ⟨extendPacket1 0x340011, extendPacket1 0x78085541⟩,
    ⟨extendPacket1 0x1100a8, extendPacket1 0x554115e4⟩,
    ⟨extendPacket1 0xb80034, extendPacket1 0x15f07808⟩,
    ⟨extendPacket1 0xc800d8, extendPacket1 0x14a414b0⟩,
    ⟨extendPacket1 0x800080, extendPacket1 0x6a006a00⟩], [
    ⟨16, [
      ⟨extendPacket1 0x110011, extendPacket1 0x40002, extendPacket1 0x14415500⟩,
      ⟨extendPacket1 0xa900b9, extendPacket1 0xc0006, extendPacket1 0x40a140a1⟩,
      ⟨extendPacket1 0x6b001a, extendPacket1 0xd0011, extendPacket1 0x4c801122⟩,
      ⟨extendPacket1 0xa000b, extendPacket1 0x110013, extendPacket1 0x18600483⟩], [
      ⟨0, 1, extendPacket1 0x52140107⟩,
      ⟨0, 2, extendPacket1 0x1089⟩,
      ⟨0, 3, extendPacket1 0xacd0000⟩,
      ⟨0, 4, extendPacket1 0x4700524⟩,
      ⟨1, 2, extendPacket1 0x1a444209⟩,
      ⟨1, 3, extendPacket1 0x670000⟩,
      ⟨1, 4, extendPacket1 0x1a231029⟩,
      ⟨2, 3, extendPacket1 0x670000⟩,
      ⟨2, 4, extendPacket1 0xa0⟩,
      ⟨3, 4, extendPacket1 0x4230000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x34006a, extendPacket1 0x20005, extendPacket1 0x78001806⟩,
      ⟨extendPacket1 0x1b00b2, extendPacket1 0x150015, extendPacket1 0x48030c12⟩,
      ⟨extendPacket1 0x530061, extendPacket1 0x250016, extendPacket1 0x30031414⟩], [
      ⟨0, 1, extendPacket1 0x52140000⟩,
      ⟨0, 2, extendPacket1 0x101d⟩,
      ⟨0, 4, extendPacket1 0x530e5a⟩,
      ⟨0, 5, extendPacket1 0x28020000⟩,
      ⟨1, 2, extendPacket1 0x7a160034⟩,
      ⟨1, 4, extendPacket1 0x4803143e⟩,
      ⟨1, 5, extendPacket1 0x28020000⟩,
      ⟨2, 4, extendPacket1 0x530047⟩,
      ⟨2, 5, extendPacket1 0x101d0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3587


namespace Levine.ChartWalshPrice.SignedPivot4_3587

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 3587 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3587 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3587
