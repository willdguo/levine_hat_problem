import Levine.ChartWalshData.SignedPivot5_3224Batched.Batch005

namespace Levine.ChartWalshPrice.SignedPivot5_3224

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

end Levine.ChartWalshPrice.SignedPivot5_3224

namespace Levine.ChartWalshPrice.SignedPivot5_3224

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
    ⟨extendPacket5 0x1f1, extendPacket5 0x201⟩,
    ⟨extendPacket5 0x122, extendPacket5 0x3602⟩,
    ⟨extendPacket5 0x134, extendPacket5 0x2808⟩,
    ⟨extendPacket5 0x148, extendPacket5 0x2e80⟩,
    ⟨extendPacket5 0x80, extendPacket5 0x604⟩,
    ⟨extendPacket5 0x90, extendPacket5 0x610⟩,
    ⟨extendPacket5 0x100, extendPacket5 0x5020⟩,
    ⟨extendPacket5 0xa0, extendPacket5 0x640⟩,
    ⟨extendPacket5 0x140, extendPacket5 0x5100⟩], [
    ⟨16, [
      ⟨extendPacket5 0xd3, extendPacket5 0x3, extendPacket5 0x3003⟩,
      ⟨extendPacket5 0x45, extendPacket5 0x15, extendPacket5 0x2805⟩,
      ⟨extendPacket5 0x39, extendPacket5 0x19, extendPacket5 0x285⟩,
      ⟨extendPacket5 0x43, extendPacket5 0x23, extendPacket5 0x1212⟩,
      ⟨extendPacket5 0x29, extendPacket5 0x29, extendPacket5 0x891⟩], [
      ⟨0, 1, extendPacket5 0x601⟩,
      ⟨0, 2, extendPacket5 0x2d7⟩,
      ⟨0, 5, extendPacket5 0x601⟩,
      ⟨1, 3, extendPacket5 0x225d⟩,
      ⟨1, 5, extendPacket5 0x337f⟩,
      ⟨2, 3, extendPacket5 0x2802⟩,
      ⟨2, 4, extendPacket5 0x2ad5⟩,
      ⟨2, 5, extendPacket5 0x2802⟩,
      ⟨3, 4, extendPacket5 0x2d7⟩,
      ⟨3, 5, extendPacket5 0x2d7⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x16, extendPacket5 0x6, extendPacket5 0xa0a⟩,
      ⟨extendPacket5 0x148, extendPacket5 0x8, extendPacket5 0x2a80⟩,
      ⟨extendPacket5 0x15e, extendPacket5 0xe, extendPacket5 0x208a⟩], [
      ⟨1, 2, extendPacket5 0x2ad5⟩,
      ⟨1, 3, extendPacket5 0x2d7⟩,
      ⟨2, 3, extendPacket5 0x888⟩]⟩]⟩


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
theorem packet5_ok : packet5.valid 5 3224 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3224 ledger0.rates packet5 = true)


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
def block5 : Section.Block 5 3224 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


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
theorem paid5 : Section.Scores.paid block5 = true :=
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
def packets : List (Section.Scores.Priced 5 3224) := [⟨block0, ⟨paid0⟩⟩, ⟨block1, ⟨paid1⟩⟩, ⟨block2, ⟨paid2⟩⟩, ⟨block3, ⟨paid3⟩⟩, ⟨block4, ⟨paid4⟩⟩, ⟨block5, ⟨paid5⟩⟩]

def signedGate := Section.Scores.guard packets


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3224
