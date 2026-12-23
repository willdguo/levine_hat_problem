import Levine.ChartWalshData.SignedPivot3_159Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot3_159

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 7 0 [0x36, 0x78], 5, ![
    ⟨extendPacket2 0x31, extendPacket2 0x5401⟩,
    ⟨extendPacket2 0x52, extendPacket2 0x6202⟩,
    ⟨extendPacket2 0x30, extendPacket2 0x154⟩,
    ⟨extendPacket2 0x64, extendPacket2 0x7d48⟩,
    ⟨extendPacket2 0x48, extendPacket2 0x7be0⟩], [
    ⟨16, [
      ⟨extendPacket2 0x1, extendPacket2 0x5, extendPacket2 0x5555⟩,
      ⟨extendPacket2 0x7, extendPacket2 0xb, extendPacket2 0x4848⟩,
      ⟨extendPacket2 0x6, extendPacket2 0xe, extendPacket2 0x1e⟩,
      ⟨extendPacket2 0x1a, extendPacket2 0x12, extendPacket2 0x1980⟩,
      ⟨extendPacket2 0x1b, extendPacket2 0x17, extendPacket2 0x483⟩], [
      ⟨0, 1, extendPacket2 0x540b⟩,
      ⟨0, 2, extendPacket2 0x1574⟩,
      ⟨0, 3, extendPacket2 0x828⟩,
      ⟨0, 4, extendPacket2 0x54c7⟩,
      ⟨1, 2, extendPacket2 0x435d⟩,
      ⟨1, 3, extendPacket2 0x4047⟩,
      ⟨1, 4, extendPacket2 0x4047⟩,
      ⟨2, 3, extendPacket2 0x41d⟩,
      ⟨2, 4, extendPacket2 0x3c2⟩,
      ⟨3, 4, extendPacket2 0x844⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x1c, extendPacket2 0x1c, extendPacket2 0x780⟩,
      ⟨extendPacket2 0x62, extendPacket2 0x6, extendPacket2 0x6006⟩,
      ⟨extendPacket2 0x65, extendPacket2 0xd, extendPacket2 0x2805⟩,
      ⟨extendPacket2 0x48, extendPacket2 0x10, extendPacket2 0x4b00⟩,
      ⟨extendPacket2 0x2b, extendPacket2 0x13, extendPacket2 0x483⟩], [
      ⟨0, 1, extendPacket2 0x2423⟩,
      ⟨0, 2, extendPacket2 0x465⟩,
      ⟨0, 3, extendPacket2 0xc21⟩,
      ⟨0, 4, extendPacket2 0x4c5⟩,
      ⟨1, 2, extendPacket2 0x4047⟩,
      ⟨1, 3, extendPacket2 0x2264⟩,
      ⟨1, 4, extendPacket2 0x408b⟩,
      ⟨2, 3, extendPacket2 0x904⟩,
      ⟨2, 4, extendPacket2 0x282⟩,
      ⟨3, 4, extendPacket2 0xc81⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x1d, extendPacket2 0x19, extendPacket2 0x4209⟩,
      ⟨extendPacket2 0x63, extendPacket2 0x3, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x64, extendPacket2 0x8, extendPacket2 0x7800⟩,
      ⟨extendPacket2 0x36, extendPacket2 0xa, extendPacket2 0xa0a⟩], [
      ⟨0, 1, extendPacket2 0x7603⟩,
      ⟨0, 3, extendPacket2 0x1029⟩,
      ⟨0, 4, extendPacket2 0x409⟩,
      ⟨1, 3, extendPacket2 0x2c0b⟩,
      ⟨1, 4, extendPacket2 0x4209⟩,
      ⟨3, 4, extendPacket2 0x409⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_159


namespace Levine.ChartWalshPrice.SignedPivot3_159

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 159 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 159 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_159


namespace Levine.ChartWalshPrice.SignedPivot3_159

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 159 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_159


namespace Levine.ChartWalshPrice.SignedPivot3_159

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

end Levine.ChartWalshPrice.SignedPivot3_159
