import Levine.ChartWalshData.SignedPivot3_96Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_96

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 96 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_96


namespace Levine.ChartWalshPrice.SignedPivot3_96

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

end Levine.ChartWalshPrice.SignedPivot3_96


namespace Levine.ChartWalshPrice.SignedPivot3_96

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 7 0 [0x42], 6, ![
    ⟨extendPacket2 0x31, extendPacket2 0x5501⟩,
    ⟨extendPacket2 0x24, extendPacket2 0x7828⟩,
    ⟨extendPacket2 0x8, extendPacket2 0x7f80⟩,
    ⟨extendPacket2 0x10, extendPacket2 0x4⟩,
    ⟨extendPacket2 0x20, extendPacket2 0x50⟩,
    ⟨extendPacket2 0x72, extendPacket2 0x7b22⟩], [
    ⟨16, [
      ⟨extendPacket2 0x11, extendPacket2 0x11, extendPacket2 0x1111⟩,
      ⟨extendPacket2 0x4, extendPacket2 0x12, extendPacket2 0x1818⟩,
      ⟨extendPacket2 0x19, extendPacket2 0x15, extendPacket2 0x891⟩,
      ⟨extendPacket2 0xc, extendPacket2 0x16, extendPacket2 0x198⟩], [
      ⟨0, 1, extendPacket2 0x1982⟩,
      ⟨0, 2, extendPacket2 0x183⟩,
      ⟨1, 2, extendPacket2 0x88a⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x15, extendPacket2 0x3, extendPacket2 0x909⟩,
      ⟨extendPacket2 0x8, extendPacket2 0x4, extendPacket2 0x1980⟩,
      ⟨extendPacket2 0x1d, extendPacket2 0x7, extendPacket2 0x1089⟩], [
      ⟨0, 1, extendPacket2 0x1982⟩,
      ⟨0, 2, extendPacket2 0x183⟩,
      ⟨1, 2, extendPacket2 0x88a⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x5, extendPacket2 0xb, extendPacket2 0x909⟩,
      ⟨extendPacket2 0x18, extendPacket2 0xc, extendPacket2 0x1980⟩,
      ⟨extendPacket2 0xd, extendPacket2 0xf, extendPacket2 0x1089⟩], [
      ⟨0, 1, extendPacket2 0x1982⟩,
      ⟨0, 2, extendPacket2 0x183⟩,
      ⟨1, 2, extendPacket2 0x88a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_96


namespace Levine.ChartWalshPrice.SignedPivot3_96

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 96 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 96 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_96
