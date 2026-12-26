import Levine.ChartWalshData.SignedPivot5_3032Batched.Batch003

namespace Levine.ChartWalshPrice.SignedPivot5_3032

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 9 0 [], 9, ![
    ⟨extendPacket2 0x1f1, extendPacket2 0x4001⟩,
    ⟨extendPacket2 0xa2, extendPacket2 0x6002⟩,
    ⟨extendPacket2 0x134, extendPacket2 0x6a08⟩,
    ⟨extendPacket2 0x188, extendPacket2 0x6b80⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x104⟩,
    ⟨extendPacket2 0x50, extendPacket2 0x110⟩,
    ⟨extendPacket2 0x60, extendPacket2 0x140⟩,
    ⟨extendPacket2 0x100, extendPacket2 0x1220⟩,
    ⟨extendPacket2 0x180, extendPacket2 0x1400⟩], [
    ⟨16, [
      ⟨extendPacket2 0x196, extendPacket2 0x6, extendPacket2 0xa0a⟩,
      ⟨extendPacket2 0x67, extendPacket2 0x7, extendPacket2 0x4803⟩,
      ⟨extendPacket2 0x188, extendPacket2 0x8, extendPacket2 0x6180⟩,
      ⟨extendPacket2 0xe2, extendPacket2 0x12, extendPacket2 0x6006⟩,
      ⟨extendPacket2 0x27, extendPacket2 0x17, extendPacket2 0x303⟩,
      ⟨extendPacket2 0x10d, extendPacket2 0x1d, extendPacket2 0x408c⟩], [
      ⟨0, 2, extendPacket2 0x888⟩,
      ⟨0, 3, extendPacket2 0x2a8⟩,
      ⟨0, 4, extendPacket2 0x415f⟩,
      ⟨1, 2, extendPacket2 0x208a⟩,
      ⟨1, 4, extendPacket2 0x61d5⟩,
      ⟨2, 3, extendPacket2 0x208a⟩,
      ⟨2, 4, extendPacket2 0x37c⟩,
      ⟨3, 4, extendPacket2 0x1d4⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1e, extendPacket2 0xe, extendPacket2 0x6180⟩,
      ⟨extendPacket2 0xf2, extendPacket2 0x22, extendPacket2 0x2112⟩,
      ⟨extendPacket2 0x37, extendPacket2 0x27, extendPacket2 0x4803⟩,
      ⟨extendPacket2 0x29, extendPacket2 0x29, extendPacket2 0x891⟩], [
      ⟨0, 1, extendPacket2 0x408b⟩,
      ⟨0, 2, extendPacket2 0x4223⟩,
      ⟨0, 3, extendPacket2 0x43f7⟩,
      ⟨0, 5, extendPacket2 0x1d4⟩,
      ⟨1, 2, extendPacket2 0x4803⟩,
      ⟨1, 3, extendPacket2 0x1d4⟩,
      ⟨1, 5, extendPacket2 0x61d5⟩,
      ⟨2, 3, extendPacket2 0x29d6⟩,
      ⟨3, 5, extendPacket2 0x1d4⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3032

namespace Levine.ChartWalshPrice.SignedPivot5_3032

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 5 3032 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3032 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3032

namespace Levine.ChartWalshPrice.SignedPivot5_3032

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 5 3032 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3032

namespace Levine.ChartWalshPrice.SignedPivot5_3032

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3032

namespace Levine.ChartWalshPrice.SignedPivot5_3032

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def packets : List (Section.Scores.Priced 5 3032) := [⟨block0, ⟨paid0⟩⟩, ⟨block1, ⟨paid1⟩⟩, ⟨block2, ⟨paid2⟩⟩]

def signedGate := Section.Scores.guard packets


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3032

namespace Levine.ChartWalshPrice.SignedPivot5_3032

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem signedGate_ok : Pivot.Spaces.Safe 5 3032 signedGate :=
  Section.Scores.safe patterns5 packets


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3032
