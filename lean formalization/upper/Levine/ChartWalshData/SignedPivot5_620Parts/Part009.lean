import Levine.ChartWalshData.SignedPivot5_620Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot5_620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 620 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x1a2, 0x169], 7, ![
    ⟨extendPacket0 0x16c, extendPacket0 0xca8⟩,
    ⟨extendPacket0 0x171, extendPacket0 0x5e01⟩,
    ⟨extendPacket0 0x10, extendPacket0 0x4⟩,
    ⟨extendPacket0 0x92, extendPacket0 0x6222⟩,
    ⟨extendPacket0 0x48, extendPacket0 0x7ec0⟩,
    ⟨extendPacket0 0x120, extendPacket0 0xa10⟩,
    ⟨extendPacket0 0x1c0, extendPacket0 0xf00⟩], [
    ⟨16, [
      ⟨extendPacket0 0xd, extendPacket0 0x7, extendPacket0 0x4209⟩,
      ⟨extendPacket0 0x92, extendPacket0 0x8, extendPacket0 0x2222⟩,
      ⟨extendPacket0 0x45, extendPacket0 0x17, extendPacket0 0x2828⟩,
      ⟨extendPacket0 0xc7, extendPacket0 0x1b, extendPacket0 0x4803⟩], [
      ⟨0, 1, extendPacket0 0xe2⟩,
      ⟨0, 2, extendPacket0 0xc10⟩,
      ⟨0, 3, extendPacket0 0x2fe3⟩,
      ⟨0, 4, extendPacket0 0x2a⟩,
      ⟨1, 2, extendPacket0 0x4659⟩,
      ⟨1, 3, extendPacket0 0x661b⟩,
      ⟨1, 4, extendPacket0 0x408b⟩,
      ⟨2, 3, extendPacket0 0x2068⟩,
      ⟨3, 4, extendPacket0 0x208a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1d, extendPacket0 0x3, extendPacket0 0x5280⟩,
      ⟨extendPacket0 0x48, extendPacket0 0x10, extendPacket0 0x5280⟩], [
      ⟨0, 1, extendPacket0 0x56d0⟩,
      ⟨0, 4, extendPacket0 0x581⟩,
      ⟨1, 4, extendPacket0 0x5618⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_620

namespace Levine.ChartWalshPrice.SignedPivot5_620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 620 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 620 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_620

namespace Levine.ChartWalshPrice.SignedPivot5_620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 620 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_620
