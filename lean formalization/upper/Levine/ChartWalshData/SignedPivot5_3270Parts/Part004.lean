import Levine.ChartWalshData.SignedPivot5_3270Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_3270

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 3270 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3270


namespace Levine.ChartWalshPrice.SignedPivot5_3270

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

end Levine.ChartWalshPrice.SignedPivot5_3270


namespace Levine.ChartWalshPrice.SignedPivot5_3270

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 9 0 [0x19b], 8, ![
    ⟨extendPacket1 0x11, extendPacket1 0x5541⟩,
    ⟨extendPacket1 0xf4, extendPacket1 0x7508⟩,
    ⟨extendPacket1 0x162, extendPacket1 0x3302⟩,
    ⟨extendPacket1 0x20, extendPacket1 0x44⟩,
    ⟨extendPacket1 0x130, extendPacket1 0x5450⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x120⟩,
    ⟨extendPacket1 0x88, extendPacket1 0x7380⟩,
    ⟨extendPacket1 0x180, extendPacket1 0x5800⟩], [
    ⟨16, [
      ⟨extendPacket1 0x11, extendPacket1 0x1, extendPacket1 0x5500⟩,
      ⟨extendPacket1 0x130, extendPacket1 0x10, extendPacket1 0x5050⟩,
      ⟨extendPacket1 0x110, extendPacket1 0x18, extendPacket1 0x1414⟩,
      ⟨extendPacket1 0x1e4, extendPacket1 0x1a, extendPacket1 0x210c⟩,
      ⟨extendPacket1 0x86, extendPacket1 0x1e, extendPacket1 0x1212⟩,
      ⟨extendPacket1 0x122, extendPacket1 0x24, extendPacket1 0x2222⟩,
      ⟨extendPacket1 0x184, extendPacket1 0x32, extendPacket1 0x78⟩], [
      ⟨0, 1, extendPacket1 0x3df6⟩,
      ⟨0, 2, extendPacket1 0x3844⟩,
      ⟨0, 3, extendPacket1 0x5b2⟩,
      ⟨0, 4, extendPacket1 0x5002⟩,
      ⟨0, 5, extendPacket1 0x1c82⟩,
      ⟨1, 2, extendPacket1 0x23a3⟩,
      ⟨1, 3, extendPacket1 0x20df⟩,
      ⟨1, 4, extendPacket1 0x24c6⟩,
      ⟨1, 5, extendPacket1 0x2538⟩,
      ⟨2, 3, extendPacket1 0x282⟩,
      ⟨2, 4, extendPacket1 0x2d7⟩,
      ⟨2, 5, extendPacket1 0x1bb2⟩,
      ⟨4, 5, extendPacket1 0x1fe⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x162, extendPacket1 0x4, extendPacket1 0x3300⟩,
      ⟨extendPacket1 0x31, extendPacket1 0x9, extendPacket1 0x505⟩,
      ⟨extendPacket1 0x153, extendPacket1 0xd, extendPacket1 0x606⟩,
      ⟨extendPacket1 0x43, extendPacket1 0x15, extendPacket1 0x3003⟩], [
      ⟨0, 1, extendPacket1 0x24c6⟩,
      ⟨0, 2, extendPacket1 0x765⟩,
      ⟨0, 3, extendPacket1 0x1ab⟩,
      ⟨0, 4, extendPacket1 0x1d29⟩,
      ⟨1, 4, extendPacket1 0x24c6⟩,
      ⟨2, 3, extendPacket1 0x2d7⟩,
      ⟨2, 4, extendPacket1 0x1ab⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3270


namespace Levine.ChartWalshPrice.SignedPivot5_3270

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 3270 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3270 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3270
