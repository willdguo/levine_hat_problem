import Levine.ChartWalshData.SignedPivot5_2897Batched.Batch005

namespace Levine.ChartWalshPrice.SignedPivot5_2897

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid4 : Section.Scores.paid block4 = true :=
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
def extendPacket5 := widen 9 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 9 0 [], 9, ![
    ⟨extendPacket5 0xd1, extendPacket5 0x4001⟩,
    ⟨extendPacket5 0x1a2, extendPacket5 0x1202⟩,
    ⟨extendPacket5 0x134, extendPacket5 0x1808⟩,
    ⟨extendPacket5 0x1c8, extendPacket5 0xa80⟩,
    ⟨extendPacket5 0x20, extendPacket5 0x24⟩,
    ⟨extendPacket5 0x30, extendPacket5 0x30⟩,
    ⟨extendPacket5 0x100, extendPacket5 0x6040⟩,
    ⟨extendPacket5 0x80, extendPacket5 0x1400⟩,
    ⟨extendPacket5 0x140, extendPacket5 0x6100⟩], [
    ⟨16, [
      ⟨extendPacket5 0x96, extendPacket5 0x6, extendPacket5 0xa0a⟩,
      ⟨extendPacket5 0x47, extendPacket5 0x7, extendPacket5 0x4803⟩,
      ⟨extendPacket5 0x2d, extendPacket5 0xd, extendPacket5 0x4209⟩], [
      ⟨0, 1, extendPacket5 0x43c3⟩,
      ⟨0, 2, extendPacket5 0x888⟩,
      ⟨0, 3, extendPacket5 0x4141⟩,
      ⟨1, 2, extendPacket5 0x888⟩,
      ⟨1, 3, extendPacket5 0x1e00⟩,
      ⟨2, 3, extendPacket5 0x140a⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x4a, extendPacket5 0x1a, extendPacket5 0x10a4⟩,
      ⟨extendPacket5 0xdc, extendPacket5 0x1c, extendPacket5 0x10a4⟩], [
      ⟨1, 2, extendPacket5 0x1e00⟩,
      ⟨1, 3, extendPacket5 0x888⟩,
      ⟨1, 4, extendPacket5 0x34⟩,
      ⟨2, 3, extendPacket5 0x282⟩,
      ⟨2, 4, extendPacket5 0x34⟩]⟩]⟩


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
theorem packet5_ok : packet5.valid 5 2897 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2897 ledger0.rates packet5 = true)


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
def block5 : Section.Block 5 2897 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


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
theorem paid5 : Section.Scores.paid block5 = true :=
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
def packets : List (Section.Scores.Priced 5 2897) := [⟨block0, ⟨paid0⟩⟩, ⟨block1, ⟨paid1⟩⟩, ⟨block2, ⟨paid2⟩⟩, ⟨block3, ⟨paid3⟩⟩, ⟨block4, ⟨paid4⟩⟩, ⟨block5, ⟨paid5⟩⟩]

def signedGate := Section.Scores.guard packets


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2897
