import Levine.ChartWalshData.SignedPivot4_287Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_287

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 287 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_287


namespace Levine.ChartWalshPrice.SignedPivot4_287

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

end Levine.ChartWalshPrice.SignedPivot4_287


namespace Levine.ChartWalshPrice.SignedPivot4_287

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x12, 0x9c], 6, ![
    ⟨extendPacket1 0x61, extendPacket1 0x5005⟩,
    ⟨extendPacket1 0xe4, extendPacket1 0x7708⟩,
    ⟨extendPacket1 0xd2, extendPacket1 0x6902⟩,
    ⟨extendPacket1 0x20, extendPacket1 0x10⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x540⟩,
    ⟨extendPacket1 0x88, extendPacket1 0x75a0⟩], [
    ⟨16, [
      ⟨extendPacket1 0x61, extendPacket1 0x1, extendPacket1 0x5005⟩,
      ⟨extendPacket1 0x16, extendPacket1 0xe, extendPacket1 0x140a⟩,
      ⟨extendPacket1 0x60, extendPacket1 0x18, extendPacket1 0x550⟩,
      ⟨extendPacket1 0x1, extendPacket1 0x19, extendPacket1 0x55⟩,
      ⟨extendPacket1 0x84, extendPacket1 0x1a, extendPacket1 0x6018⟩,
      ⟨extendPacket1 0xe5, extendPacket1 0x1b, extendPacket1 0x2211⟩,
      ⟨extendPacket1 0x37, extendPacket1 0x1f, extendPacket1 0x303⟩], [
      ⟨0, 1, extendPacket1 0x7142⟩,
      ⟨0, 2, extendPacket1 0x1143⟩,
      ⟨0, 3, extendPacket1 0x5007⟩,
      ⟨0, 4, extendPacket1 0x516d⟩,
      ⟨1, 2, extendPacket1 0x208⟩,
      ⟨1, 4, extendPacket1 0x152b⟩,
      ⟨2, 4, extendPacket1 0x502⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xe4, extendPacket1 0x2, extendPacket1 0x3300⟩,
      ⟨extendPacket1 0x85, extendPacket1 0x3, extendPacket1 0x2409⟩,
      ⟨extendPacket1 0x36, extendPacket1 0x6, extendPacket1 0x140a⟩,
      ⟨extendPacket1 0x17, extendPacket1 0x17, extendPacket1 0x303⟩], [
      ⟨0, 1, extendPacket1 0x264a⟩,
      ⟨0, 2, extendPacket1 0x1143⟩,
      ⟨0, 4, extendPacket1 0x1029⟩,
      ⟨1, 2, extendPacket1 0x208⟩,
      ⟨1, 4, extendPacket1 0x1221⟩,
      ⟨2, 4, extendPacket1 0x502⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_287


namespace Levine.ChartWalshPrice.SignedPivot4_287

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 287 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 287 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_287
