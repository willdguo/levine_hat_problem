import Levine.ChartWalshData.SignedPivot4_5642Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_5642

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 5642 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5642


namespace Levine.ChartWalshPrice.SignedPivot4_5642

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

end Levine.ChartWalshPrice.SignedPivot4_5642


namespace Levine.ChartWalshPrice.SignedPivot4_5642

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0xb6, 0x19], 6, ![
    ⟨extendPacket1 0x22, extendPacket1 0x6562⟩,
    ⟨extendPacket1 0x91, extendPacket1 0x4141⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x904⟩,
    ⟨extendPacket1 0x38, extendPacket1 0x7c90⟩,
    ⟨extendPacket1 0xbc, extendPacket1 0x10e8⟩,
    ⟨extendPacket1 0xe0, extendPacket1 0x1e00⟩], [
    ⟨16, [
      ⟨extendPacket1 0x22, extendPacket1 0x1, extendPacket1 0x6060⟩,
      ⟨extendPacket1 0x91, extendPacket1 0x2, extendPacket1 0x4141⟩,
      ⟨extendPacket1 0xf3, extendPacket1 0x7, extendPacket1 0x2805⟩,
      ⟨extendPacket1 0x1a, extendPacket1 0x9, extendPacket1 0x1980⟩,
      ⟨extendPacket1 0xfc, extendPacket1 0x14, extendPacket1 0x10a4⟩], [
      ⟨0, 1, extendPacket1 0x614d⟩,
      ⟨0, 2, extendPacket1 0x2c75⟩,
      ⟨0, 3, extendPacket1 0x180c⟩,
      ⟨0, 4, extendPacket1 0x1b5⟩,
      ⟨1, 2, extendPacket1 0xa5f⟩,
      ⟨2, 3, extendPacket1 0x1f81⟩,
      ⟨2, 4, extendPacket1 0x107⟩,
      ⟨3, 4, extendPacket1 0x1280⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2d, extendPacket1 0x12, extendPacket1 0x1089⟩,
      ⟨extendPacket1 0xf, extendPacket1 0x13, extendPacket1 0x1089⟩], [
      ⟨0, 1, extendPacket1 0x715⟩,
      ⟨0, 2, extendPacket1 0xb58⟩,
      ⟨0, 3, extendPacket1 0x180c⟩,
      ⟨0, 4, extendPacket1 0x98⟩,
      ⟨1, 2, extendPacket1 0xb58⟩,
      ⟨1, 3, extendPacket1 0xc06⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5642


namespace Levine.ChartWalshPrice.SignedPivot4_5642

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 5642 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5642 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5642
