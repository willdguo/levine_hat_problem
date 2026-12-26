import Levine.ChartWalshData.SignedPivot4_1283Batched.Batch004

namespace Levine.ChartWalshPrice.SignedPivot4_1283

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 1283 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1283 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1283

namespace Levine.ChartWalshPrice.SignedPivot4_1283

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 1283 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1283

namespace Levine.ChartWalshPrice.SignedPivot4_1283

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

end Levine.ChartWalshPrice.SignedPivot4_1283

namespace Levine.ChartWalshPrice.SignedPivot4_1283

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0x61], 3, ![
    ⟨extendPacket4 0x2, extendPacket4 0x6666⟩,
    ⟨extendPacket4 0xea, extendPacket4 0x2596⟩,
    ⟨extendPacket4 0x39, extendPacket4 0x2a81⟩], [
    ⟨16, [
      ⟨extendPacket4 0x2, extendPacket4 0x1, extendPacket4 0x2222⟩,
      ⟨extendPacket4 0xea, extendPacket4 0x2, extendPacket4 0x2112⟩,
      ⟨extendPacket4 0xe8, extendPacket4 0x3, extendPacket4 0x330⟩], [
      ⟨0, 1, extendPacket4 0x1b3⟩,
      ⟨0, 2, extendPacket4 0x3182⟩,
      ⟨1, 2, extendPacket4 0x2222⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x3b, extendPacket4 0x5, extendPacket4 0x4422⟩,
      ⟨extendPacket4 0xd3, extendPacket4 0x6, extendPacket4 0xc12⟩,
      ⟨extendPacket4 0xd1, extendPacket4 0x7, extendPacket4 0x4830⟩], [
      ⟨0, 1, extendPacket4 0x6632⟩,
      ⟨0, 2, extendPacket4 0x2802⟩,
      ⟨1, 2, extendPacket4 0x2222⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1283

namespace Levine.ChartWalshPrice.SignedPivot4_1283

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 1283 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1283 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1283

namespace Levine.ChartWalshPrice.SignedPivot4_1283

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 1283 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1283
