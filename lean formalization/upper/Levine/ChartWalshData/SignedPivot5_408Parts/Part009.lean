import Levine.ChartWalshData.SignedPivot5_408Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot5_408

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 408 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x102, 0xa5, 0xf9], 6, ![
    ⟨extendPacket0 0x39, extendPacket0 0x2ac1⟩,
    ⟨extendPacket0 0x18, extendPacket0 0x7f84⟩,
    ⟨extendPacket0 0x64, extendPacket0 0x7808⟩,
    ⟨extendPacket0 0x48, extendPacket0 0x7fe0⟩,
    ⟨extendPacket0 0xe8, extendPacket0 0x7ad0⟩,
    ⟨extendPacket0 0x11a, extendPacket0 0x8c2⟩], [
    ⟨16, [
      ⟨extendPacket0 0x39, extendPacket0 0x1, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x2c, extendPacket0 0xc, extendPacket0 0x2a8⟩,
      ⟨extendPacket0 0x34, extendPacket0 0xe, extendPacket0 0x2828⟩], [
      ⟨0, 1, extendPacket0 0x3072⟩,
      ⟨0, 2, extendPacket0 0x3234⟩,
      ⟨0, 3, extendPacket0 0x2a80⟩,
      ⟨1, 2, extendPacket0 0x888⟩,
      ⟨1, 3, extendPacket0 0x73⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_408

namespace Levine.ChartWalshPrice.SignedPivot5_408

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 408 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 408 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_408

namespace Levine.ChartWalshPrice.SignedPivot5_408

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 408 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_408
