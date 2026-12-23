import Levine.ChartWalshData.SignedPivot3_892Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_892

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 7 0 [0x11, 0x5e], 5, ![
    ⟨extendPacket2 0x62, extendPacket2 0x7026⟩,
    ⟨extendPacket2 0x64, extendPacket2 0x6e38⟩,
    ⟨extendPacket2 0x71, extendPacket2 0x4301⟩,
    ⟨extendPacket2 0x20, extendPacket2 0x340⟩,
    ⟨extendPacket2 0x48, extendPacket2 0x6a80⟩], [
    ⟨16, [
      ⟨extendPacket2 0x6, extendPacket2 0x3, extendPacket2 0xc12⟩,
      ⟨extendPacket2 0x13, extendPacket2 0x5, extendPacket2 0x2222⟩,
      ⟨extendPacket2 0x48, extendPacket2 0x10, extendPacket2 0x2a80⟩,
      ⟨extendPacket2 0x2c, extendPacket2 0x12, extendPacket2 0x4b0⟩], [
      ⟨0, 1, extendPacket2 0x6cb3⟩,
      ⟨0, 2, extendPacket2 0x62e2⟩,
      ⟨1, 2, extendPacket2 0x4242⟩,
      ⟨1, 4, extendPacket2 0x2ef1⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_892


namespace Levine.ChartWalshPrice.SignedPivot3_892

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 892 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 892 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_892


namespace Levine.ChartWalshPrice.SignedPivot3_892

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 892 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_892


namespace Levine.ChartWalshPrice.SignedPivot3_892

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_892
