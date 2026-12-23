import Levine.ChartWalshData.SignedPivot5_3190Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_3190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 3190 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3190 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3190


namespace Levine.ChartWalshPrice.SignedPivot5_3190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 5 3190 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3190


namespace Levine.ChartWalshPrice.SignedPivot5_3190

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

end Levine.ChartWalshPrice.SignedPivot5_3190


namespace Levine.ChartWalshPrice.SignedPivot5_3190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 9 0 [0x35], 8, ![
    ⟨extendPacket2 0x82, extendPacket2 0x6242⟩,
    ⟨extendPacket2 0x1d1, extendPacket2 0x2041⟩,
    ⟨extendPacket2 0x1c8, extendPacket2 0xa80⟩,
    ⟨extendPacket2 0x100, extendPacket2 0x7004⟩,
    ⟨extendPacket2 0x30, extendPacket2 0x50⟩,
    ⟨extendPacket2 0x180, extendPacket2 0x7420⟩,
    ⟨extendPacket2 0x94, extendPacket2 0x7c48⟩,
    ⟨extendPacket2 0x1c0, extendPacket2 0x7500⟩], [
    ⟨16, [
      ⟨extendPacket2 0x19, extendPacket2 0x6, extendPacket2 0xa41⟩,
      ⟨extendPacket2 0x1f8, extendPacket2 0x14, extendPacket2 0x2d0⟩,
      ⟨extendPacket2 0x29, extendPacket2 0x16, extendPacket2 0x891⟩], [
      ⟨1, 2, extendPacket2 0x282⟩,
      ⟨1, 4, extendPacket2 0x5b⟩,
      ⟨2, 4, extendPacket2 0xa0a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3190
