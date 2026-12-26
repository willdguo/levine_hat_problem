import Levine.ChartWalshData.SignedPivot5_3224Batched.Batch004

namespace Levine.ChartWalshPrice.SignedPivot5_3224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 5 3224 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3224 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3224

namespace Levine.ChartWalshPrice.SignedPivot5_3224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 5 3224 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3224

namespace Levine.ChartWalshPrice.SignedPivot5_3224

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

end Levine.ChartWalshPrice.SignedPivot5_3224

namespace Levine.ChartWalshPrice.SignedPivot5_3224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 9 1 0

def packet4 : Section.Packet :=
  ⟨1, masks 9 1 [0x1e90162], 3, ![
    ⟨extendPacket4 0x20001, extendPacket4 0x66665555⟩,
    ⟨extendPacket4 0x870085, extendPacket4 0x4d4f2b29⟩,
    ⟨extendPacket4 0x1f001f2, extendPacket4 0x57543132⟩], [
    ⟨16, [
      ⟨extendPacket4 0x20001, extendPacket4 0x10001, extendPacket4 0x24245500⟩,
      ⟨extendPacket4 0x1f001f2, extendPacket4 0x40004, extendPacket4 0x14141122⟩,
      ⟨extendPacket4 0x1f201f3, extendPacket4 0x50005, extendPacket4 0x30304422⟩], [
      ⟨0, 1, extendPacket4 0x13401122⟩,
      ⟨0, 2, extendPacket4 0x357e5603⟩,
      ⟨1, 2, extendPacket4 0x2621141⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x870085, extendPacket4 0x20002, extendPacket4 0x48482828⟩,
      ⟨extendPacket4 0x850084, extendPacket4 0x30003, extendPacket4 0x28286060⟩,
      ⟨extendPacket4 0x1750176, extendPacket4 0x70007, extendPacket4 0x60604848⟩], [
      ⟨0, 1, extendPacket4 0x1bc819aa⟩,
      ⟨0, 2, extendPacket4 0x61aa61c9⟩,
      ⟨1, 2, extendPacket4 0x26219c9⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3224

namespace Levine.ChartWalshPrice.SignedPivot5_3224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 5 3224 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3224 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3224

namespace Levine.ChartWalshPrice.SignedPivot5_3224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 5 3224 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3224
