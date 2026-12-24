import Levine.ChartWalshData.SignedPivot4_4695Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_4695

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 4695 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4695


namespace Levine.ChartWalshPrice.SignedPivot4_4695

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

end Levine.ChartWalshPrice.SignedPivot4_4695


namespace Levine.ChartWalshPrice.SignedPivot4_4695

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x84], 7, ![
    ⟨extendPacket2 0x31, extendPacket2 0x5401⟩,
    ⟨extendPacket2 0x62, extendPacket2 0x7322⟩,
    ⟨extendPacket2 0x8, extendPacket2 0x7f80⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x1404⟩,
    ⟨extendPacket2 0x20, extendPacket2 0x140⟩,
    ⟨extendPacket2 0x50, extendPacket2 0x1410⟩,
    ⟨extendPacket2 0xd4, extendPacket2 0x808⟩], [
    ⟨16, [
      ⟨extendPacket2 0x8, extendPacket2 0x4, extendPacket2 0x6600⟩,
      ⟨extendPacket2 0x22, extendPacket2 0xa, extendPacket2 0x6600⟩], [
      ⟨0, 1, extendPacket2 0x5014⟩,
      ⟨0, 2, extendPacket2 0x4416⟩,
      ⟨0, 3, extendPacket2 0x1402⟩,
      ⟨1, 2, extendPacket2 0x2200⟩,
      ⟨1, 3, extendPacket2 0x7681⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4695


namespace Levine.ChartWalshPrice.SignedPivot4_4695

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 4695 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4695 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4695
