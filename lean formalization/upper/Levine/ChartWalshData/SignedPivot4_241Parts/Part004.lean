import Levine.ChartWalshData.SignedPivot4_241Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_241

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 241 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_241


namespace Levine.ChartWalshPrice.SignedPivot4_241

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

end Levine.ChartWalshPrice.SignedPivot4_241


namespace Levine.ChartWalshPrice.SignedPivot4_241

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0xb1], 7, ![
    ⟨extendPacket1 0x92, extendPacket1 0x7702⟩,
    ⟨extendPacket1 0xa4, extendPacket1 0x6908⟩,
    ⟨extendPacket1 0x8, extendPacket1 0x7f80⟩,
    ⟨extendPacket1 0xf1, extendPacket1 0x4701⟩,
    ⟨extendPacket1 0xd0, extendPacket1 0x1244⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x320⟩,
    ⟨extendPacket1 0xe0, extendPacket1 0x1250⟩], [
    ⟨16, [
      ⟨extendPacket1 0x63, extendPacket1 0x9, extendPacket1 0x3003⟩,
      ⟨extendPacket1 0xcf, extendPacket1 0xf, extendPacket1 0x2409⟩,
      ⟨extendPacket1 0x21, extendPacket1 0x18, extendPacket1 0x5500⟩,
      ⟨extendPacket1 0x17, extendPacket1 0x1b, extendPacket1 0x410a⟩], [
      ⟨0, 1, extendPacket1 0x6482⟩,
      ⟨0, 2, extendPacket1 0x2409⟩,
      ⟨0, 3, extendPacket1 0x3300⟩,
      ⟨0, 4, extendPacket1 0x16a2⟩,
      ⟨1, 2, extendPacket1 0x31c⟩,
      ⟨1, 3, extendPacket1 0x2ab5⟩,
      ⟨1, 4, extendPacket1 0x1ab⟩,
      ⟨2, 3, extendPacket1 0x923⟩,
      ⟨3, 4, extendPacket1 0x138a⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x36, extendPacket1 0x3, extendPacket1 0x1e00⟩,
      ⟨extendPacket1 0x8, extendPacket1 0x4, extendPacket1 0x1e00⟩], [
      ⟨0, 1, extendPacket1 0x1f81⟩,
      ⟨0, 2, extendPacket1 0x1709⟩,
      ⟨1, 2, extendPacket1 0x923⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x3e, extendPacket1 0x7, extendPacket1 0x410a⟩,
      ⟨extendPacket1 0xc7, extendPacket1 0xb, extendPacket1 0x410a⟩], [
      ⟨0, 1, extendPacket1 0xb94⟩,
      ⟨0, 2, extendPacket1 0x4803⟩,
      ⟨0, 3, extendPacket1 0x61aa⟩,
      ⟨1, 2, extendPacket1 0x31c⟩,
      ⟨1, 3, extendPacket1 0x208a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_241


namespace Levine.ChartWalshPrice.SignedPivot4_241

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 241 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 241 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_241
