import Levine.ChartWalshData.SignedPivot4_3226Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_3226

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

end Levine.ChartWalshPrice.SignedPivot4_3226


namespace Levine.ChartWalshPrice.SignedPivot4_3226

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x9f], 7, ![
    ⟨extendPacket2 0x71, extendPacket2 0x5001⟩,
    ⟨extendPacket2 0xa2, extendPacket2 0x402⟩,
    ⟨extendPacket2 0xbc, extendPacket2 0x6588⟩,
    ⟨extendPacket2 0x88, extendPacket2 0x1d84⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x520⟩,
    ⟨extendPacket2 0x60, extendPacket2 0x540⟩,
    ⟨extendPacket2 0x90, extendPacket2 0x6210⟩], [
    ⟨16, [
      ⟨extendPacket2 0x2f, extendPacket2 0x17, extendPacket2 0x483⟩,
      ⟨extendPacket2 0x1b, extendPacket2 0x1b, extendPacket2 0x483⟩], [
      ⟨0, 2, extendPacket2 0x1005⟩,
      ⟨0, 3, extendPacket2 0x4019⟩,
      ⟨1, 2, extendPacket2 0x4e2⟩,
      ⟨1, 3, extendPacket2 0x4e2⟩,
      ⟨2, 3, extendPacket2 0x5090⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3226


namespace Levine.ChartWalshPrice.SignedPivot4_3226

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 3226 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3226 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3226


namespace Levine.ChartWalshPrice.SignedPivot4_3226

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 3226 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3226
