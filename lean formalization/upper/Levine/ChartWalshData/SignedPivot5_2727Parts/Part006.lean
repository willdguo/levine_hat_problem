import Levine.ChartWalshData.SignedPivot5_2727Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot5_2727

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2727


namespace Levine.ChartWalshPrice.SignedPivot5_2727

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 9 0 [0x66, 0x48], 7, ![
    ⟨extendPacket1 0x191, extendPacket1 0x4241⟩,
    ⟨extendPacket1 0x22, extendPacket1 0x6642⟩,
    ⟨extendPacket1 0x100, extendPacket1 0x1604⟩,
    ⟨extendPacket1 0x34, extendPacket1 0x7848⟩,
    ⟨extendPacket1 0x1e8, extendPacket1 0x68e0⟩,
    ⟨extendPacket1 0x110, extendPacket1 0x1610⟩,
    ⟨extendPacket1 0x180, extendPacket1 0x1700⟩], [
    ⟨16, [
      ⟨extendPacket1 0x22, extendPacket1 0x2, extendPacket1 0x6600⟩,
      ⟨extendPacket1 0x91, extendPacket1 0x5, extendPacket1 0x1441⟩,
      ⟨extendPacket1 0x34, extendPacket1 0x8, extendPacket1 0x3048⟩,
      ⟨extendPacket1 0x87, extendPacket1 0xf, extendPacket1 0x4209⟩], [
      ⟨0, 1, extendPacket1 0x601⟩,
      ⟨0, 2, extendPacket1 0x4040⟩,
      ⟨0, 3, extendPacket1 0x524b⟩,
      ⟨1, 2, extendPacket1 0x601⟩,
      ⟨1, 3, extendPacket1 0x233d⟩,
      ⟨2, 3, extendPacket1 0x120b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2727


namespace Levine.ChartWalshPrice.SignedPivot5_2727

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 2727 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2727 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2727


namespace Levine.ChartWalshPrice.SignedPivot5_2727

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 5 2727 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2727
