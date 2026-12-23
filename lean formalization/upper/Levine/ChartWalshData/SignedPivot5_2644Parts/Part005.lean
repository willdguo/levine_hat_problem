import Levine.ChartWalshData.SignedPivot5_2644Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_2644

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2644 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2644 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2644


namespace Levine.ChartWalshPrice.SignedPivot5_2644

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 2644 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2644


namespace Levine.ChartWalshPrice.SignedPivot5_2644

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

end Levine.ChartWalshPrice.SignedPivot5_2644


namespace Levine.ChartWalshPrice.SignedPivot5_2644

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 9 0 [0x35], 8, ![
    ⟨extendPacket1 0xb2, extendPacket1 0x4412⟩,
    ⟨extendPacket1 0x1d1, extendPacket1 0x2051⟩,
    ⟨extendPacket1 0x1c8, extendPacket1 0xa80⟩,
    ⟨extendPacket1 0x30, extendPacket1 0x54⟩,
    ⟨extendPacket1 0x124, extendPacket1 0x2a08⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x500⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x2220⟩,
    ⟨extendPacket1 0x180, extendPacket1 0x7000⟩], [
    ⟨16, [
      ⟨extendPacket1 0x19, extendPacket1 0x6, extendPacket1 0x891⟩,
      ⟨extendPacket1 0x1f8, extendPacket1 0xc, extendPacket1 0xa14⟩,
      ⟨extendPacket1 0x29, extendPacket1 0xe, extendPacket1 0x285⟩], [
      ⟨1, 2, extendPacket1 0xa20⟩,
      ⟨1, 3, extendPacket1 0x17⟩,
      ⟨2, 3, extendPacket1 0x888⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2644
