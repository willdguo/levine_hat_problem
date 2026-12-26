import Levine.ChartWalshData.SignedPivot5_3291Batched.Batch004

namespace Levine.ChartWalshPrice.SignedPivot5_3291

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 5 3291 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3291 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3291

namespace Levine.ChartWalshPrice.SignedPivot5_3291

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 5 3291 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3291

namespace Levine.ChartWalshPrice.SignedPivot5_3291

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

end Levine.ChartWalshPrice.SignedPivot5_3291

namespace Levine.ChartWalshPrice.SignedPivot5_3291

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 9 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 9 0 [], 9, ![
    ⟨extendPacket4 0x1d1, extendPacket4 0x2041⟩,
    ⟨extendPacket4 0x1a2, extendPacket4 0x1202⟩,
    ⟨extendPacket4 0x134, extendPacket4 0x1808⟩,
    ⟨extendPacket4 0x1c8, extendPacket4 0xa80⟩,
    ⟨extendPacket4 0x20, extendPacket4 0x44⟩,
    ⟨extendPacket4 0x30, extendPacket4 0x50⟩,
    ⟨extendPacket4 0x100, extendPacket4 0x6020⟩,
    ⟨extendPacket4 0x80, extendPacket4 0x1400⟩,
    ⟨extendPacket4 0x140, extendPacket4 0x6100⟩], [
    ⟨16, [
      ⟨extendPacket4 0x96, extendPacket4 0x6, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0x8f, extendPacket4 0xf, extendPacket4 0x4b⟩,
      ⟨extendPacket4 0x1f8, extendPacket4 0x28, extendPacket4 0x2d0⟩,
      ⟨extendPacket4 0x29, extendPacket4 0x29, extendPacket4 0x891⟩], [
      ⟨0, 1, extendPacket4 0x2d7⟩,
      ⟨0, 2, extendPacket4 0x8dd⟩,
      ⟨0, 3, extendPacket4 0x282⟩,
      ⟨0, 5, extendPacket4 0x55⟩,
      ⟨1, 3, extendPacket4 0xa0a⟩,
      ⟨1, 5, extendPacket4 0x1688⟩,
      ⟨2, 3, extendPacket4 0xa0a⟩,
      ⟨2, 5, extendPacket4 0x1c82⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x19, extendPacket4 0x9, extendPacket4 0xa41⟩,
      ⟨extendPacket4 0x1e8, extendPacket4 0x18, extendPacket4 0x8c4⟩,
      ⟨extendPacket4 0x39, extendPacket4 0x19, extendPacket4 0x285⟩], [
      ⟨0, 1, extendPacket4 0x1688⟩,
      ⟨0, 2, extendPacket4 0x1c82⟩,
      ⟨0, 3, extendPacket4 0x282⟩,
      ⟨0, 4, extendPacket4 0x55⟩,
      ⟨1, 4, extendPacket4 0x1688⟩,
      ⟨2, 4, extendPacket4 0x1c82⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3291

namespace Levine.ChartWalshPrice.SignedPivot5_3291

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 5 3291 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3291 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3291

namespace Levine.ChartWalshPrice.SignedPivot5_3291

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 5 3291 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3291
