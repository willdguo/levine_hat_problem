import Levine.ChartWalshData.SignedPivot5_2976Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot5_2976

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 5 2976 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2976 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2976


namespace Levine.ChartWalshPrice.SignedPivot5_2976

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 5 2976 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2976


namespace Levine.ChartWalshPrice.SignedPivot5_2976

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

end Levine.ChartWalshPrice.SignedPivot5_2976


namespace Levine.ChartWalshPrice.SignedPivot5_2976

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 9 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 9 0 [], 9, ![
    ⟨extendPacket3 0x71, extendPacket3 0x5401⟩,
    ⟨extendPacket3 0xe2, extendPacket3 0x6502⟩,
    ⟨extendPacket3 0x174, extendPacket3 0x4108⟩,
    ⟨extendPacket3 0x188, extendPacket3 0x4580⟩,
    ⟨extendPacket3 0x40, extendPacket3 0x104⟩,
    ⟨extendPacket3 0x50, extendPacket3 0x110⟩,
    ⟨extendPacket3 0x60, extendPacket3 0x140⟩,
    ⟨extendPacket3 0x140, extendPacket3 0x3920⟩,
    ⟨extendPacket3 0x180, extendPacket3 0x3a00⟩], [
    ⟨16, [
      ⟨extendPacket3 0x93, extendPacket3 0x3, extendPacket3 0x3003⟩,
      ⟨extendPacket3 0x8d, extendPacket3 0xd, extendPacket3 0x1089⟩,
      ⟨extendPacket3 0x1e, extendPacket3 0xe, extendPacket3 0x410a⟩,
      ⟨extendPacket3 0x6f, extendPacket3 0xf, extendPacket3 0x483⟩,
      ⟨extendPacket3 0x31, extendPacket3 0x11, extendPacket3 0x505⟩,
      ⟨extendPacket3 0xa2, extendPacket3 0x12, extendPacket3 0x6006⟩], [
      ⟨0, 1, extendPacket3 0x23dc⟩,
      ⟨0, 2, extendPacket3 0x52aa⟩,
      ⟨0, 3, extendPacket3 0x5354⟩,
      ⟨0, 4, extendPacket3 0x4175⟩,
      ⟨1, 2, extendPacket3 0x57d⟩,
      ⟨1, 3, extendPacket3 0x26a1⟩,
      ⟨1, 4, extendPacket3 0x275f⟩,
      ⟨1, 7, extendPacket3 0x175c⟩,
      ⟨3, 7, extendPacket3 0x275f⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2976
