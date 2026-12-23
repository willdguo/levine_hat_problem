import Levine.ChartWalshData.SignedPivot4_3587Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_3587

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 3587 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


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
theorem paid3 : Section.Scores.paid block3 = true :=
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
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0xe], 7, ![
    ⟨extendPacket4 0x71, extendPacket4 0x5401⟩,
    ⟨extendPacket4 0x2a, extendPacket4 0x1982⟩,
    ⟨extendPacket4 0xbc, extendPacket4 0x6d88⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x124⟩,
    ⟨extendPacket4 0x50, extendPacket4 0x130⟩,
    ⟨extendPacket4 0x60, extendPacket4 0x140⟩,
    ⟨extendPacket4 0x80, extendPacket4 0x6a00⟩], [
    ⟨16, [
      ⟨extendPacket4 0x2a, extendPacket4 0x2, extendPacket4 0x1980⟩,
      ⟨extendPacket4 0x1b, extendPacket4 0xb, extendPacket4 0x4803⟩,
      ⟨extendPacket4 0x11, extendPacket4 0x21, extendPacket4 0x4141⟩,
      ⟨extendPacket4 0x4a, extendPacket4 0x22, extendPacket4 0x10c2⟩], [
      ⟨0, 1, extendPacket4 0x4803⟩,
      ⟨0, 3, extendPacket4 0x4209⟩,
      ⟨0, 5, extendPacket4 0x4357⟩,
      ⟨1, 3, extendPacket4 0xa0a⟩,
      ⟨1, 5, extendPacket4 0x11d7⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x6a, extendPacket4 0xa, extendPacket4 0x10a4⟩,
      ⟨extendPacket4 0xb, extendPacket4 0x13, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x16, extendPacket4 0x46, extendPacket4 0x140a⟩,
      ⟨extendPacket4 0xd, extendPacket4 0x4d, extendPacket4 0x2d⟩], [
      ⟨0, 1, extendPacket4 0x483⟩,
      ⟨0, 2, extendPacket4 0x409⟩,
      ⟨0, 3, extendPacket4 0x1037⟩,
      ⟨0, 4, extendPacket4 0x409⟩,
      ⟨0, 6, extendPacket4 0x409⟩,
      ⟨1, 2, extendPacket4 0x140a⟩,
      ⟨1, 3, extendPacket4 0x34⟩,
      ⟨1, 4, extendPacket4 0x8a⟩,
      ⟨1, 6, extendPacket4 0x1003⟩,
      ⟨2, 3, extendPacket4 0xbe⟩,
      ⟨3, 6, extendPacket4 0x34⟩]⟩]⟩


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
theorem packet4_ok : packet4.valid 4 3587 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3587 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3587
