import Levine.ChartWalshData.SignedPivot3_522Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_522

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 7 0 [0x46, 0x3a], 5, ![
    ⟨extendPacket1 0x19, extendPacket1 0x2ac1⟩,
    ⟨extendPacket1 0x4a, extendPacket1 0x1fa2⟩,
    ⟨extendPacket1 0x28, extendPacket1 0x7ec4⟩,
    ⟨extendPacket1 0x30, extendPacket1 0x150⟩,
    ⟨extendPacket1 0x5c, extendPacket1 0x1a8⟩], [
    ⟨16, [
      ⟨extendPacket1 0x18, extendPacket1 0xc, extendPacket1 0x780⟩,
      ⟨extendPacket1 0xf, extendPacket1 0x13, extendPacket1 0x483⟩,
      ⟨extendPacket1 0x17, extendPacket1 0x1f, extendPacket1 0x303⟩], [
      ⟨0, 1, extendPacket1 0x348⟩,
      ⟨0, 2, extendPacket1 0x489⟩,
      ⟨0, 3, extendPacket1 0x8f⟩,
      ⟨1, 2, extendPacket1 0x453⟩,
      ⟨1, 3, extendPacket1 0x406⟩,
      ⟨1, 4, extendPacket1 0x794⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x1, extendPacket1 0xd, extendPacket1 0x1111⟩,
      ⟨extendPacket1 0x4a, extendPacket1 0x2, extendPacket1 0x1980⟩,
      ⟨extendPacket1 0x29, extendPacket1 0x9, extendPacket1 0x891⟩], [
      ⟨0, 1, extendPacket1 0x1c88⟩,
      ⟨0, 2, extendPacket1 0x453⟩,
      ⟨0, 3, extendPacket1 0x948⟩,
      ⟨1, 2, extendPacket1 0x1149⟩,
      ⟨1, 3, extendPacket1 0x1149⟩,
      ⟨2, 3, extendPacket1 0xda⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_522


namespace Levine.ChartWalshPrice.SignedPivot3_522

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 522 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 522 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_522


namespace Levine.ChartWalshPrice.SignedPivot3_522

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 522 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_522


namespace Levine.ChartWalshPrice.SignedPivot3_522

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

end Levine.ChartWalshPrice.SignedPivot3_522
