import Levine.ChartWalshData.SignedPivot6_205Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot6_205

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 6 205 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 10 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 10 1 [0x3a401c3, 0x3190135], 8, ![
    ⟨extendPacket0 0x1d201f1, extendPacket0 0x60225301⟩,
    ⟨extendPacket0 0xf10208, extendPacket0 0x56012780⟩,
    ⟨extendPacket0 0x1900190, extendPacket0 0x6040604⟩,
    ⟨extendPacket0 0x6402e4, extendPacket0 0x78282328⟩,
    ⟨extendPacket0 0x4001d2, extendPacket0 0x406022⟩,
    ⟨extendPacket0 0x3a000c0, extendPacket0 0x5e100340⟩,
    ⟨extendPacket0 0x28801a0, extendPacket0 0x24800610⟩,
    ⟨extendPacket0 0x3000200, extendPacket0 0x5d005800⟩], [
    ⟨16, [
      ⟨extendPacket0 0x420061, extendPacket0 0x50005, extendPacket0 0x24240505⟩,
      ⟨extendPacket0 0x1610023, extendPacket0 0x60011, extendPacket0 0x50050303⟩,
      ⟨extendPacket0 0x640042, extendPacket0 0x80014, extendPacket0 0x50280606⟩,
      ⟨extendPacket0 0x950061, extendPacket0 0xa0005, extendPacket0 0x24090000⟩], [
      ⟨0, 1, extendPacket0 0x2720241e⟩,
      ⟨0, 2, extendPacket0 0x22b502dd⟩,
      ⟨0, 3, extendPacket0 0x20a020a0⟩,
      ⟨0, 4, extendPacket0 0x2f7⟩,
      ⟨1, 2, extendPacket0 0x55970000⟩,
      ⟨1, 3, extendPacket0 0x55bd0000⟩,
      ⟨1, 4, extendPacket0 0x55d⟩,
      ⟨2, 3, extendPacket0 0x1e3⟩,
      ⟨2, 4, extendPacket0 0x2f7⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_205
