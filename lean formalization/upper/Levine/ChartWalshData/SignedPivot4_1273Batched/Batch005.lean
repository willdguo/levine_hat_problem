import Levine.ChartWalshData.SignedPivot4_1273Batched.Batch004

namespace Levine.ChartWalshPrice.SignedPivot4_1273

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 1273 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1273 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1273

namespace Levine.ChartWalshPrice.SignedPivot4_1273

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 1273 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1273

namespace Levine.ChartWalshPrice.SignedPivot4_1273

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

end Levine.ChartWalshPrice.SignedPivot4_1273

namespace Levine.ChartWalshPrice.SignedPivot4_1273

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0x8d], 7, ![
    ⟨extendPacket4 0x52, extendPacket4 0x6042⟩,
    ⟨extendPacket4 0xb1, extendPacket4 0x7c01⟩,
    ⟨extendPacket4 0xe4, extendPacket4 0x5708⟩,
    ⟨extendPacket4 0x10, extendPacket4 0x4⟩,
    ⟨extendPacket4 0x20, extendPacket4 0x50⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x620⟩,
    ⟨extendPacket4 0x88, extendPacket4 0x5680⟩], [
    ⟨16, [
      ⟨extendPacket4 0x17, extendPacket4 0xf, extendPacket4 0x348⟩,
      ⟨extendPacket4 0x15, extendPacket4 0x26, extendPacket4 0x528⟩,
      ⟨extendPacket4 0x2, extendPacket4 0x29, extendPacket4 0x660⟩], [
      ⟨0, 1, extendPacket4 0x4470⟩,
      ⟨0, 2, extendPacket4 0x4379⟩,
      ⟨0, 5, extendPacket4 0x22f9⟩,
      ⟨1, 2, extendPacket4 0x4422⟩,
      ⟨1, 5, extendPacket4 0x3222⟩,
      ⟨2, 3, extendPacket4 0x709⟩,
      ⟨2, 5, extendPacket4 0x1329⟩,
      ⟨3, 5, extendPacket4 0x2a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x7, extendPacket4 0x7, extendPacket4 0x4242⟩,
      ⟨extendPacket4 0x12, extendPacket4 0x21, extendPacket4 0x4242⟩], [
      ⟨0, 1, extendPacket4 0x52⟩,
      ⟨0, 2, extendPacket4 0x52⟩,
      ⟨0, 5, extendPacket4 0x60da⟩,
      ⟨1, 2, extendPacket4 0x4422⟩,
      ⟨1, 5, extendPacket4 0x2602⟩,
      ⟨2, 5, extendPacket4 0x601⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1273

namespace Levine.ChartWalshPrice.SignedPivot4_1273

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 1273 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1273 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1273

namespace Levine.ChartWalshPrice.SignedPivot4_1273

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 1273 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1273
