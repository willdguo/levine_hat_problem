import Levine.ChartWalshData.SignedPivot4_2664Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_2664

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 2664 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2664


namespace Levine.ChartWalshPrice.SignedPivot4_2664

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2664


namespace Levine.ChartWalshPrice.SignedPivot4_2664

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0x42], 7, ![
    ⟨extendPacket4 0xb1, extendPacket4 0x7c01⟩,
    ⟨extendPacket4 0x34, extendPacket4 0x7828⟩,
    ⟨extendPacket4 0x8, extendPacket4 0x7f80⟩,
    ⟨extendPacket4 0x80, extendPacket4 0x2904⟩,
    ⟨extendPacket4 0x90, extendPacket4 0x2910⟩,
    ⟨extendPacket4 0x62, extendPacket4 0x6022⟩,
    ⟨extendPacket4 0xa0, extendPacket4 0x2940⟩], [
    ⟨16, [
      ⟨extendPacket4 0x34, extendPacket4 0x2, extendPacket4 0x7800⟩,
      ⟨extendPacket4 0x8, extendPacket4 0x4, extendPacket4 0x2d00⟩,
      ⟨extendPacket4 0x31, extendPacket4 0x9, extendPacket4 0x5500⟩], [
      ⟨0, 1, extendPacket4 0x7800⟩,
      ⟨0, 2, extendPacket4 0x245e⟩,
      ⟨0, 3, extendPacket4 0x5d8a⟩,
      ⟨2, 3, extendPacket4 0x909⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x3c, extendPacket4 0x6, extendPacket4 0x528⟩,
      ⟨extendPacket4 0x5, extendPacket4 0xb, extendPacket4 0x528⟩], [
      ⟨0, 1, extendPacket4 0x2a⟩,
      ⟨0, 2, extendPacket4 0xc5c⟩,
      ⟨0, 3, extendPacket4 0xd88⟩,
      ⟨1, 2, extendPacket4 0x2a⟩,
      ⟨1, 3, extendPacket4 0x2a⟩,
      ⟨2, 3, extendPacket4 0x909⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2664


namespace Levine.ChartWalshPrice.SignedPivot4_2664

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 2664 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2664 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2664
