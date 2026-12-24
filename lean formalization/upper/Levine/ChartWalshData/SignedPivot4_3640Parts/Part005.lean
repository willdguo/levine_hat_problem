import Levine.ChartWalshData.SignedPivot4_3640Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_3640

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 3640 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3640 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3640


namespace Levine.ChartWalshPrice.SignedPivot4_3640

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 3640 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3640


namespace Levine.ChartWalshPrice.SignedPivot4_3640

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

end Levine.ChartWalshPrice.SignedPivot4_3640


namespace Levine.ChartWalshPrice.SignedPivot4_3640

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x4c], 7, ![
    ⟨extendPacket2 0x91, extendPacket2 0x141⟩,
    ⟨extendPacket2 0xa2, extendPacket2 0x3202⟩,
    ⟨extendPacket2 0xbc, extendPacket2 0x5388⟩,
    ⟨extendPacket2 0xc8, extendPacket2 0x2884⟩,
    ⟨extendPacket2 0xd8, extendPacket2 0x2890⟩,
    ⟨extendPacket2 0xe8, extendPacket2 0x28e0⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x5400⟩], [
    ⟨16, [
      ⟨extendPacket2 0x1e, extendPacket2 0x6, extendPacket2 0x410a⟩,
      ⟨extendPacket2 0x47, extendPacket2 0xf, extendPacket2 0x4848⟩,
      ⟨extendPacket2 0x49, extendPacket2 0x11, extendPacket2 0x891⟩,
      ⟨extendPacket2 0x81, extendPacket2 0x19, extendPacket2 0x55⟩,
      ⟨extendPacket2 0x13, extendPacket2 0x2b, extendPacket2 0x303⟩,
      ⟨extendPacket2 0xd, extendPacket2 0x2d, extendPacket2 0x285⟩], [
      ⟨0, 1, extendPacket2 0x26b⟩,
      ⟨0, 2, extendPacket2 0x470b⟩,
      ⟨0, 3, extendPacket2 0x61⟩,
      ⟨0, 4, extendPacket2 0x168⟩,
      ⟨1, 2, extendPacket2 0x2b6⟩,
      ⟨1, 3, extendPacket2 0xa82⟩,
      ⟨1, 5, extendPacket2 0x20a⟩,
      ⟨2, 3, extendPacket2 0x4f3f⟩,
      ⟨2, 4, extendPacket2 0x981⟩,
      ⟨2, 5, extendPacket2 0xb56⟩,
      ⟨3, 4, extendPacket2 0x834⟩,
      ⟨3, 5, extendPacket2 0xdd⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xe, extendPacket2 0x1e, extendPacket2 0x208a⟩,
      ⟨extendPacket2 0x3, extendPacket2 0x33, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x1d, extendPacket2 0x35, extendPacket2 0x1089⟩], [
      ⟨0, 1, extendPacket2 0x2057⟩,
      ⟨0, 2, extendPacket2 0xdd⟩,
      ⟨1, 2, extendPacket2 0x140a⟩,
      ⟨1, 3, extendPacket2 0x208a⟩,
      ⟨1, 5, extendPacket2 0x2057⟩,
      ⟨2, 3, extendPacket2 0x208a⟩,
      ⟨2, 5, extendPacket2 0xdd⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x4a, extendPacket2 0x22, extendPacket2 0x1860⟩,
      ⟨extendPacket2 0x44, extendPacket2 0x3c, extendPacket2 0x1860⟩], [
      ⟨1, 2, extendPacket2 0x3480⟩,
      ⟨1, 3, extendPacket2 0x1e88⟩,
      ⟨1, 4, extendPacket2 0x1600⟩,
      ⟨1, 5, extendPacket2 0x61⟩,
      ⟨2, 3, extendPacket2 0x2280⟩,
      ⟨2, 4, extendPacket2 0xa82⟩,
      ⟨2, 5, extendPacket2 0x61⟩,
      ⟨3, 4, extendPacket2 0x888⟩,
      ⟨3, 5, extendPacket2 0x61⟩,
      ⟨4, 5, extendPacket2 0x61⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3640
