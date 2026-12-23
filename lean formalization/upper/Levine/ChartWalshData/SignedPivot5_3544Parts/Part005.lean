import Levine.ChartWalshData.SignedPivot5_3544Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_3544

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 3544 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3544 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3544


namespace Levine.ChartWalshPrice.SignedPivot5_3544

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 5 3544 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3544


namespace Levine.ChartWalshPrice.SignedPivot5_3544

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

end Levine.ChartWalshPrice.SignedPivot5_3544


namespace Levine.ChartWalshPrice.SignedPivot5_3544

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 9 0 [0xdb], 8, ![
    ⟨extendPacket2 0x1f1, extendPacket2 0x2601⟩,
    ⟨extendPacket2 0x1b4, extendPacket2 0xa08⟩,
    ⟨extendPacket2 0x1a2, extendPacket2 0x1402⟩,
    ⟨extendPacket2 0x1c0, extendPacket2 0x7304⟩,
    ⟨extendPacket2 0x90, extendPacket2 0x2210⟩,
    ⟨extendPacket2 0xc0, extendPacket2 0x2320⟩,
    ⟨extendPacket2 0x1e0, extendPacket2 0x7340⟩,
    ⟨extendPacket2 0x148, extendPacket2 0x2e80⟩], [
    ⟨16, [
      ⟨extendPacket2 0x31, extendPacket2 0x9, extendPacket2 0x5500⟩,
      ⟨extendPacket2 0x93, extendPacket2 0x25, extendPacket2 0x1122⟩,
      ⟨extendPacket2 0xa2, extendPacket2 0x2c, extendPacket2 0x4422⟩], [
      ⟨0, 2, extendPacket2 0x67e⟩,
      ⟨0, 3, extendPacket2 0x4120⟩,
      ⟨0, 5, extendPacket2 0x164⟩,
      ⟨2, 3, extendPacket2 0x539b⟩,
      ⟨2, 5, extendPacket2 0x14c5⟩,
      ⟨3, 5, extendPacket2 0x4120⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x16, extendPacket2 0x6, extendPacket2 0xa0a⟩,
      ⟨extendPacket2 0x27, extendPacket2 0xf, extendPacket2 0xa0a⟩], [
      ⟨0, 1, extendPacket2 0x888⟩,
      ⟨0, 2, extendPacket2 0x1046⟩,
      ⟨0, 3, extendPacket2 0x1638⟩,
      ⟨1, 3, extendPacket2 0x888⟩,
      ⟨2, 3, extendPacket2 0x483⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3544
