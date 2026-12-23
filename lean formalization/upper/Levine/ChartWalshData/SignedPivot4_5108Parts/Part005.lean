import Levine.ChartWalshData.SignedPivot4_5108Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_5108

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 5108 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5108


namespace Levine.ChartWalshPrice.SignedPivot4_5108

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

end Levine.ChartWalshPrice.SignedPivot4_5108


namespace Levine.ChartWalshPrice.SignedPivot4_5108

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x86], 7, ![
    ⟨extendPacket2 0x51, extendPacket2 0x5f01⟩,
    ⟨extendPacket2 0xc2, extendPacket2 0xc22⟩,
    ⟨extendPacket2 0x8, extendPacket2 0x7f80⟩,
    ⟨extendPacket2 0x60, extendPacket2 0xb04⟩,
    ⟨extendPacket2 0x70, extendPacket2 0xb10⟩,
    ⟨extendPacket2 0x40, extendPacket2 0xa40⟩,
    ⟨extendPacket2 0xd4, extendPacket2 0x1228⟩], [
    ⟨16, [
      ⟨extendPacket2 0x8, extendPacket2 0x4, extendPacket2 0x3480⟩,
      ⟨extendPacket2 0x31, extendPacket2 0x9, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0x21, extendPacket2 0x11, extendPacket2 0x4411⟩,
      ⟨extendPacket2 0x49, extendPacket2 0x1d, extendPacket2 0x2094⟩], [
      ⟨0, 2, extendPacket2 0x348a⟩,
      ⟨0, 3, extendPacket2 0x548b⟩,
      ⟨0, 4, extendPacket2 0x4081⟩,
      ⟨2, 3, extendPacket2 0x2596⟩,
      ⟨2, 4, extendPacket2 0x2596⟩,
      ⟨3, 4, extendPacket2 0x195⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x18, extendPacket2 0x1c, extendPacket2 0x780⟩,
      ⟨extendPacket2 0x6, extendPacket2 0x5a, extendPacket2 0x606⟩,
      ⟨extendPacket2 0xe, extendPacket2 0x5e, extendPacket2 0x186⟩], [
      ⟨0, 1, extendPacket2 0xa20⟩,
      ⟨0, 2, extendPacket2 0x348⟩,
      ⟨0, 3, extendPacket2 0x942⟩,
      ⟨0, 6, extendPacket2 0x674⟩,
      ⟨1, 2, extendPacket2 0x483⟩,
      ⟨1, 3, extendPacket2 0xdc1⟩,
      ⟨2, 3, extendPacket2 0x516⟩,
      ⟨2, 6, extendPacket2 0x195⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5108


namespace Levine.ChartWalshPrice.SignedPivot4_5108

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 5108 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5108 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5108
