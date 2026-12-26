import Levine.ChartWalshData.SignedPivot5_2897Batched.Batch004

namespace Levine.ChartWalshPrice.SignedPivot5_2897

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 5 2897 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2897 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2897

namespace Levine.ChartWalshPrice.SignedPivot5_2897

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 5 2897 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2897

namespace Levine.ChartWalshPrice.SignedPivot5_2897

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

end Levine.ChartWalshPrice.SignedPivot5_2897

namespace Levine.ChartWalshPrice.SignedPivot5_2897

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 9 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 9 0 [0x12e], 8, ![
    ⟨extendPacket4 0xd1, extendPacket4 0x4001⟩,
    ⟨extendPacket4 0xe2, extendPacket4 0x7302⟩,
    ⟨extendPacket4 0x74, extendPacket4 0x7908⟩,
    ⟨extendPacket4 0x160, extendPacket4 0x6124⟩,
    ⟨extendPacket4 0x170, extendPacket4 0x6130⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x140⟩,
    ⟨extendPacket4 0x80, extendPacket4 0x1400⟩,
    ⟨extendPacket4 0x1c8, extendPacket4 0xa80⟩], [
    ⟨16, [
      ⟨extendPacket4 0x33, extendPacket4 0x3, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0x23, extendPacket4 0x1b, extendPacket4 0x1111⟩,
      ⟨extendPacket4 0x86, extendPacket4 0x1e, extendPacket4 0x1e⟩,
      ⟨extendPacket4 0x25, extendPacket4 0x45, extendPacket4 0x2409⟩,
      ⟨extendPacket4 0x35, extendPacket4 0x5d, extendPacket4 0x505⟩], [
      ⟨0, 1, extendPacket4 0x15e⟩,
      ⟨0, 2, extendPacket4 0x15e⟩,
      ⟨0, 3, extendPacket4 0x34⟩,
      ⟨0, 4, extendPacket4 0x34⟩,
      ⟨1, 2, extendPacket4 0x201e⟩,
      ⟨1, 3, extendPacket4 0x143e⟩,
      ⟨1, 4, extendPacket4 0x16a⟩,
      ⟨1, 6, extendPacket4 0x2140⟩,
      ⟨2, 3, extendPacket4 0x140a⟩,
      ⟨2, 4, extendPacket4 0x15e⟩,
      ⟨2, 6, extendPacket4 0x15e⟩,
      ⟨3, 6, extendPacket4 0x1554⟩,
      ⟨4, 6, extendPacket4 0x140a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2897

namespace Levine.ChartWalshPrice.SignedPivot5_2897

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 5 2897 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2897 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2897

namespace Levine.ChartWalshPrice.SignedPivot5_2897

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 5 2897 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2897
