import Levine.ChartWalshData.SignedPivot5_3297Batched.Batch004

namespace Levine.ChartWalshPrice.SignedPivot5_3297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 5 3297 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3297 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3297

namespace Levine.ChartWalshPrice.SignedPivot5_3297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 5 3297 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3297

namespace Levine.ChartWalshPrice.SignedPivot5_3297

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

end Levine.ChartWalshPrice.SignedPivot5_3297

namespace Levine.ChartWalshPrice.SignedPivot5_3297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 9 2 0

def packet4 : Section.Packet :=
  ⟨2, masks 9 2 [0x59005901d30193], 3, ![
    ⟨extendPacket4 0x2000200030003, extendPacket4 0x6666666633333333⟩,
    ⟨extendPacket4 0x9c009c009c0106, extendPacket4 0x13e813e813e85a3e⟩,
    ⟨extendPacket4 0x1f001f001f000fb, extendPacket4 0x51545154515459c7⟩], [
    ⟨16, [
      ⟨extendPacket4 0x2000200030003, extendPacket4 0x1000100010001, extendPacket4 0x6006600612120330⟩,
      ⟨extendPacket4 0x1f001f001f001fd, extendPacket4 0x4000400040006, extendPacket4 0x4114411450500330⟩,
      ⟨extendPacket4 0x1f201f201f30003, extendPacket4 0x5000500050001, extendPacket4 0x2112211242420000⟩], [
      ⟨0, 1, extendPacket4 0x1854185418544fb3⟩,
      ⟨0, 2, extendPacket4 0x7176717646ba4b2a⟩,
      ⟨1, 2, extendPacket4 0x464046418312413⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x9e009e016c0106, extendPacket4 0x3000300060002, extendPacket4 0x60066006408c1818⟩,
      ⟨extendPacket4 0x16c016c016f00fb, extendPacket4 0x6000600070004, extendPacket4 0x408c408c408c10c2⟩,
      ⟨extendPacket4 0x16e016e016c00f8, extendPacket4 0x7000700060005, extendPacket4 0x208a208a00002850⟩,
      ⟨extendPacket4 0x9e009e016c01fe, extendPacket4 0x3000300060007, extendPacket4 0x208a⟩], [
      ⟨0, 1, extendPacket4 0x10dc10dc10dc38de⟩,
      ⟨0, 2, extendPacket4 0x706f706f54e410dc⟩,
      ⟨1, 2, extendPacket4 0x464046418310888⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3297

namespace Levine.ChartWalshPrice.SignedPivot5_3297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 5 3297 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3297 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3297

namespace Levine.ChartWalshPrice.SignedPivot5_3297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 5 3297 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3297
