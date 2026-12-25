import Levine.ChartWalshData.SignedPivot4_3198Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_3198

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

end Levine.ChartWalshPrice.SignedPivot4_3198


namespace Levine.ChartWalshPrice.SignedPivot4_3198

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 8 1 [0x9004f], 7, ![
    ⟨extendPacket3 0xa20071, extendPacket3 0x7e025001⟩,
    ⟨extendPacket3 0xb400aa, extendPacket3 0x60080182⟩,
    ⟨extendPacket3 0x7900bc, extendPacket3 0x2f811f88⟩,
    ⟨extendPacket3 0x800080, extendPacket3 0x18041804⟩,
    ⟨extendPacket3 0x400048, extendPacket3 0x5207aa0⟩,
    ⟨extendPacket3 0x600068, extendPacket3 0x5407ac0⟩,
    ⟨extendPacket3 0x900090, extendPacket3 0x18101810⟩], [
    ⟨16, [
      ⟨extendPacket3 0x160016, extendPacket3 0x30006, extendPacket3 0x140a1e00⟩,
      ⟨extendPacket3 0x22002a, extendPacket3 0x9000a, extendPacket3 0x60061980⟩,
      ⟨extendPacket3 0x2f002f, extendPacket3 0x170017, extendPacket3 0x34800483⟩,
      ⟨extendPacket3 0x1b0013, extendPacket3 0x1d001b, extendPacket3 0x40a10303⟩,
      ⟨extendPacket3 0xd0016, extendPacket3 0x1e0006, extendPacket3 0x2d0000⟩], [
      ⟨0, 1, extendPacket3 0x2a1f01e0⟩,
      ⟨0, 2, extendPacket3 0x3c694601⟩,
      ⟨0, 3, extendPacket3 0x8174061⟩,
      ⟨0, 4, extendPacket3 0x5c680000⟩,
      ⟨1, 2, extendPacket3 0x43e90282⟩,
      ⟨1, 3, extendPacket3 0x281c00ea⟩,
      ⟨1, 4, extendPacket3 0x216a0388⟩,
      ⟨2, 3, extendPacket3 0x8961a83⟩,
      ⟨2, 4, extendPacket3 0x4601⟩,
      ⟨3, 4, extendPacket3 0x817408b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3198


namespace Levine.ChartWalshPrice.SignedPivot4_3198

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 3198 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3198 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3198


namespace Levine.ChartWalshPrice.SignedPivot4_3198

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 3198 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3198
