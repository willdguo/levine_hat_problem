import Levine.ChartWalshData.SignedPivot5_2624Batched.Batch004

namespace Levine.ChartWalshPrice.SignedPivot5_2624

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 5 2624 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2624 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2624

namespace Levine.ChartWalshPrice.SignedPivot5_2624

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 5 2624 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2624

namespace Levine.ChartWalshPrice.SignedPivot5_2624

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

end Levine.ChartWalshPrice.SignedPivot5_2624

namespace Levine.ChartWalshPrice.SignedPivot5_2624

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 9 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 9 0 [0x1c], 8, ![
    ⟨extendPacket4 0x39, extendPacket4 0x2a81⟩,
    ⟨extendPacket4 0x9a, extendPacket4 0x8c2⟩,
    ⟨extendPacket4 0x12c, extendPacket4 0x6688⟩,
    ⟨extendPacket4 0x1d8, extendPacket4 0xa84⟩,
    ⟨extendPacket4 0x20, extendPacket4 0x50⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x500⟩,
    ⟨extendPacket4 0x140, extendPacket4 0x6420⟩,
    ⟨extendPacket4 0x180, extendPacket4 0x7000⟩], [
    ⟨16, [
      ⟨extendPacket4 0xcd, extendPacket4 0xd, extendPacket4 0x285⟩,
      ⟨extendPacket4 0x19, extendPacket4 0x11, extendPacket4 0x891⟩,
      ⟨extendPacket4 0x1f8, extendPacket4 0x18, extendPacket4 0xa14⟩], [
      ⟨0, 1, extendPacket4 0x2d0⟩,
      ⟨0, 2, extendPacket4 0xa85⟩,
      ⟨0, 3, extendPacket4 0x807⟩,
      ⟨0, 4, extendPacket4 0x25f⟩,
      ⟨1, 3, extendPacket4 0x2d0⟩,
      ⟨2, 3, extendPacket4 0x807⟩,
      ⟨3, 4, extendPacket4 0xdd⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2624

namespace Levine.ChartWalshPrice.SignedPivot5_2624

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 5 2624 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2624 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2624

namespace Levine.ChartWalshPrice.SignedPivot5_2624

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 5 2624 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2624
