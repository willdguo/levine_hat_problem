import Levine.ChartWalshData.SignedPivot3_440Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot3_440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 440 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 440 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_440


namespace Levine.ChartWalshPrice.SignedPivot3_440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 440 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_440


namespace Levine.ChartWalshPrice.SignedPivot3_440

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

end Levine.ChartWalshPrice.SignedPivot3_440


namespace Levine.ChartWalshPrice.SignedPivot3_440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 7 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 7 0 [0x42], 6, ![
    ⟨extendPacket5 0x31, extendPacket5 0x5401⟩,
    ⟨extendPacket5 0x24, extendPacket5 0x7938⟩,
    ⟨extendPacket5 0x8, extendPacket5 0x7f80⟩,
    ⟨extendPacket5 0x10, extendPacket5 0x14⟩,
    ⟨extendPacket5 0x20, extendPacket5 0x140⟩,
    ⟨extendPacket5 0x52, extendPacket5 0x6012⟩], [
    ⟨16, [
      ⟨extendPacket5 0x24, extendPacket5 0x2, extendPacket5 0x7800⟩,
      ⟨extendPacket5 0x4, extendPacket5 0x12, extendPacket5 0x78⟩,
      ⟨extendPacket5 0x28, extendPacket5 0x14, extendPacket5 0x4c80⟩,
      ⟨extendPacket5 0x19, extendPacket5 0x15, extendPacket5 0x20c1⟩,
      ⟨extendPacket5 0x1, extendPacket5 0x19, extendPacket5 0x1414⟩,
      ⟨extendPacket5 0x25, extendPacket5 0x1b, extendPacket5 0x2d⟩], [
      ⟨0, 1, extendPacket5 0x61ff⟩,
      ⟨0, 2, extendPacket5 0x5483⟩,
      ⟨0, 3, extendPacket5 0x481⟩,
      ⟨0, 4, extendPacket5 0x45c2⟩,
      ⟨1, 2, extendPacket5 0x3943⟩,
      ⟨1, 3, extendPacket5 0x10bf⟩,
      ⟨1, 4, extendPacket5 0x3943⟩,
      ⟨2, 4, extendPacket5 0x549⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x18, extendPacket5 0xc, extendPacket5 0x1e00⟩,
      ⟨extendPacket5 0x29, extendPacket5 0xd, extendPacket5 0xa14⟩,
      ⟨extendPacket5 0xd, extendPacket5 0xf, extendPacket5 0x2d⟩,
      ⟨extendPacket5 0x11, extendPacket5 0x11, extendPacket5 0x1441⟩,
      ⟨extendPacket5 0xc, extendPacket5 0x16, extendPacket5 0x78⟩], [
      ⟨0, 1, extendPacket5 0x19ff⟩,
      ⟨0, 2, extendPacket5 0x601⟩,
      ⟨0, 3, extendPacket5 0x481⟩,
      ⟨0, 4, extendPacket5 0x1141⟩,
      ⟨1, 2, extendPacket5 0x1141⟩,
      ⟨1, 3, extendPacket5 0x10bf⟩,
      ⟨1, 4, extendPacket5 0x1fe⟩,
      ⟨2, 4, extendPacket5 0x549⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x2c, extendPacket5 0x6, extendPacket5 0x4b0⟩,
      ⟨extendPacket5 0x1d, extendPacket5 0x7, extendPacket5 0x1089⟩,
      ⟨extendPacket5 0x21, extendPacket5 0x9, extendPacket5 0x1414⟩,
      ⟨extendPacket5 0x5, extendPacket5 0xb, extendPacket5 0x2d⟩], [
      ⟨0, 1, extendPacket5 0x36⟩,
      ⟨0, 2, extendPacket5 0x481⟩,
      ⟨0, 3, extendPacket5 0x481⟩,
      ⟨1, 2, extendPacket5 0x143e⟩,
      ⟨1, 3, extendPacket5 0x10bf⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x15, extendPacket5 0x3, extendPacket5 0x2d00⟩,
      ⟨extendPacket5 0x8, extendPacket5 0x4, extendPacket5 0x2d00⟩], [
      ⟨0, 1, extendPacket5 0x3dc2⟩,
      ⟨0, 2, extendPacket5 0x1408⟩,
      ⟨1, 2, extendPacket5 0x3943⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_440
