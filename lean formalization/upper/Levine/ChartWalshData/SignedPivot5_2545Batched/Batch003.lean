import Levine.ChartWalshData.SignedPivot5_2545Batched.Batch002

namespace Levine.ChartWalshPrice.SignedPivot5_2545

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2545 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2545 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2545

namespace Levine.ChartWalshPrice.SignedPivot5_2545

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 2545 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2545

namespace Levine.ChartWalshPrice.SignedPivot5_2545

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

end Levine.ChartWalshPrice.SignedPivot5_2545

namespace Levine.ChartWalshPrice.SignedPivot5_2545

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 9 2 [0xfc00fc01130132], 3, ![
    ⟨extendPacket1 0x1000100030001, extendPacket1 0x5555555533335555⟩,
    ⟨extendPacket1 0x440044009d0040, extendPacket1 0x7b687b6847a90310⟩,
    ⟨extendPacket1 0x84008401f00080, extendPacket1 0x6d786d7876441500⟩], [
    ⟨8, [
      ⟨extendPacket1 0x1000100030001, extendPacket1 0x1000100010001, extendPacket1 0x4444444422221144⟩,
      ⟨extendPacket1 0x450045009d0041, extendPacket1 0x3000300020003, extendPacket1 0x2424242402a85005⟩,
      ⟨extendPacket1 0x840084009e00c1, extendPacket1 0x4000400030007, extendPacket1 0x60606060208a4141⟩], [
      ⟨0, 1, extendPacket1 0x616e616e34ae34ce⟩,
      ⟨0, 2, extendPacket1 0x138a138a078062d1⟩,
      ⟨1, 2, extendPacket1 0x756475641b020550⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2545

namespace Levine.ChartWalshPrice.SignedPivot5_2545

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 2545 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2545 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2545

namespace Levine.ChartWalshPrice.SignedPivot5_2545

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 5 2545 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2545
