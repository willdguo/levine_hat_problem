import Levine.ChartWalshData.SignedPivot5_2241Batched.Batch004

namespace Levine.ChartWalshPrice.SignedPivot5_2241

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 5 2241 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2241 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2241

namespace Levine.ChartWalshPrice.SignedPivot5_2241

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 5 2241 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2241

namespace Levine.ChartWalshPrice.SignedPivot5_2241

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

end Levine.ChartWalshPrice.SignedPivot5_2241

namespace Levine.ChartWalshPrice.SignedPivot5_2241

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
    ⟨extendPacket4 0x1f1, extendPacket4 0x2801⟩,
    ⟨extendPacket4 0x132, extendPacket4 0x3802⟩,
    ⟨extendPacket4 0x1a4, extendPacket4 0x408⟩,
    ⟨extendPacket4 0x1c8, extendPacket4 0x280⟩,
    ⟨extendPacket4 0x10, extendPacket4 0x4⟩,
    ⟨extendPacket4 0x80, extendPacket4 0x2210⟩,
    ⟨extendPacket4 0x180, extendPacket4 0x7c20⟩,
    ⟨extendPacket4 0xa0, extendPacket4 0x2240⟩,
    ⟨extendPacket4 0x1c0, extendPacket4 0x7d00⟩], [
    ⟨16, [
      ⟨extendPacket4 0x55, extendPacket4 0x5, extendPacket4 0x2409⟩,
      ⟨extendPacket4 0x167, extendPacket4 0x7, extendPacket4 0x140a⟩,
      ⟨extendPacket4 0x39, extendPacket4 0x9, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0x1b2, extendPacket4 0x22, extendPacket4 0x1212⟩,
      ⟨extendPacket4 0xb9, extendPacket4 0x29, extendPacket4 0x891⟩], [
      ⟨0, 1, extendPacket4 0x1122⟩,
      ⟨0, 2, extendPacket4 0x2173⟩,
      ⟨0, 3, extendPacket4 0x2173⟩,
      ⟨0, 5, extendPacket4 0xbf3⟩,
      ⟨1, 2, extendPacket4 0x140a⟩,
      ⟨1, 5, extendPacket4 0x13f2⟩,
      ⟨3, 5, extendPacket4 0x2d0⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x45, extendPacket4 0x15, extendPacket4 0x2409⟩,
      ⟨extendPacket4 0x29, extendPacket4 0x19, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0x43, extendPacket4 0x23, extendPacket4 0x1212⟩,
      ⟨extendPacket4 0x16, extendPacket4 0x26, extendPacket4 0x140a⟩,
      ⟨extendPacket4 0xa9, extendPacket4 0x39, extendPacket4 0x891⟩], [
      ⟨0, 1, extendPacket4 0x1122⟩,
      ⟨0, 2, extendPacket4 0x245b⟩,
      ⟨0, 3, extendPacket4 0x2173⟩,
      ⟨0, 5, extendPacket4 0x923⟩,
      ⟨1, 2, extendPacket4 0x140a⟩,
      ⟨1, 5, extendPacket4 0x2d0⟩,
      ⟨2, 4, extendPacket4 0x528⟩,
      ⟨2, 5, extendPacket4 0x528⟩,
      ⟨3, 5, extendPacket4 0x2d0⟩,
      ⟨4, 5, extendPacket4 0x2d0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2241

namespace Levine.ChartWalshPrice.SignedPivot5_2241

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 5 2241 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2241 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2241

namespace Levine.ChartWalshPrice.SignedPivot5_2241

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 5 2241 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2241
