import Levine.ChartWalshData.SignedPivot5_1917Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot5_1917

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1917 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0x1d2], 8, ![
    ⟨extendPacket0 0xb1, extendPacket0 0x4101⟩,
    ⟨extendPacket0 0x1a4, extendPacket0 0x4808⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0x172, extendPacket0 0x4302⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x1510⟩,
    ⟨extendPacket0 0x90, extendPacket0 0x1404⟩,
    ⟨extendPacket0 0xe0, extendPacket0 0x1540⟩,
    ⟨extendPacket0 0x180, extendPacket0 0x3020⟩], [
    ⟨16, [
      ⟨extendPacket0 0x8f, extendPacket0 0x4f, extendPacket0 0x4b⟩,
      ⟨extendPacket0 0x91, extendPacket0 0x51, extendPacket0 0x4141⟩,
      ⟨extendPacket0 0x184, extendPacket0 0x52, extendPacket0 0x4848⟩,
      ⟨extendPacket0 0x28, extendPacket0 0x54, extendPacket0 0x4b00⟩,
      ⟨extendPacket0 0x102, extendPacket0 0x68, extendPacket0 0x4242⟩], [
      ⟨0, 1, extendPacket0 0x408b⟩,
      ⟨0, 2, extendPacket0 0x445f⟩,
      ⟨0, 3, extendPacket0 0x408b⟩,
      ⟨0, 4, extendPacket0 0x408b⟩,
      ⟨0, 5, extendPacket0 0x4158⟩,
      ⟨0, 6, extendPacket0 0x458c⟩,
      ⟨1, 2, extendPacket0 0x95b⟩,
      ⟨1, 3, extendPacket0 0x95b⟩,
      ⟨1, 4, extendPacket0 0x888⟩,
      ⟨1, 6, extendPacket0 0x4803⟩,
      ⟨2, 3, extendPacket0 0xa0a⟩,
      ⟨2, 4, extendPacket0 0xa0a⟩,
      ⟨2, 5, extendPacket0 0x351⟩,
      ⟨2, 6, extendPacket0 0x95b⟩,
      ⟨3, 5, extendPacket0 0x1d3⟩,
      ⟨5, 6, extendPacket0 0x1d3⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x115, extendPacket0 0x3, extendPacket0 0x909⟩,
      ⟨extendPacket0 0x8, extendPacket0 0x4, extendPacket0 0x4b00⟩,
      ⟨extendPacket0 0xd6, extendPacket0 0xa, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x67, extendPacket0 0xb, extendPacket0 0x4803⟩], [
      ⟨0, 1, extendPacket0 0x4158⟩,
      ⟨0, 3, extendPacket0 0x1d3⟩,
      ⟨1, 2, extendPacket0 0x4b52⟩,
      ⟨1, 3, extendPacket0 0x4158⟩,
      ⟨2, 3, extendPacket0 0x351⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x71, extendPacket0 0x11, extendPacket0 0x4411⟩,
      ⟨extendPacket0 0x1e, extendPacket0 0x1e, extendPacket0 0x4092⟩,
      ⟨extendPacket0 0x29, extendPacket0 0x25, extendPacket0 0x285⟩,
      ⟨extendPacket0 0x46, extendPacket0 0x2a, extendPacket0 0x606⟩], [
      ⟨0, 1, extendPacket0 0x49d0⟩,
      ⟨0, 2, extendPacket0 0x4a81⟩,
      ⟨0, 3, extendPacket0 0x4158⟩,
      ⟨0, 4, extendPacket0 0x1d3⟩,
      ⟨0, 5, extendPacket0 0x507⟩,
      ⟨1, 2, extendPacket0 0x282⟩,
      ⟨1, 4, extendPacket0 0x1d3⟩,
      ⟨1, 5, extendPacket0 0x4d4⟩,
      ⟨2, 3, extendPacket0 0x282⟩,
      ⟨2, 4, extendPacket0 0x4d4⟩,
      ⟨2, 5, extendPacket0 0x4d4⟩,
      ⟨3, 4, extendPacket0 0x1d3⟩,
      ⟨3, 5, extendPacket0 0x507⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x21, extendPacket0 0x21, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0x51, extendPacket0 0x41, extendPacket0 0x1441⟩,
      ⟨extendPacket0 0x87, extendPacket0 0x4b, extendPacket0 0x4141⟩], [
      ⟨0, 1, extendPacket0 0x4803⟩,
      ⟨0, 2, extendPacket0 0xa0a⟩,
      ⟨0, 3, extendPacket0 0x4209⟩,
      ⟨0, 5, extendPacket0 0x4158⟩,
      ⟨1, 6, extendPacket0 0x49d0⟩,
      ⟨2, 5, extendPacket0 0x1420⟩,
      ⟨2, 6, extendPacket0 0x1e2a⟩,
      ⟨3, 6, extendPacket0 0x351⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x6f, extendPacket0 0xf, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x16, extendPacket0 0x1a, extendPacket0 0x140a⟩], [
      ⟨0, 1, extendPacket0 0x888⟩,
      ⟨0, 2, extendPacket0 0x5f72⟩,
      ⟨0, 3, extendPacket0 0x43da⟩,
      ⟨1, 2, extendPacket0 0x4158⟩,
      ⟨1, 3, extendPacket0 0x49d0⟩,
      ⟨1, 4, extendPacket0 0x888⟩,
      ⟨2, 3, extendPacket0 0x95b⟩,
      ⟨2, 4, extendPacket0 0x1e2a⟩,
      ⟨3, 4, extendPacket0 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x86, extendPacket0 0x3a, extendPacket0 0x1e⟩,
      ⟨extendPacket0 0x8e, extendPacket0 0x3e, extendPacket0 0x1e⟩], [
      ⟨0, 2, extendPacket0 0x4158⟩,
      ⟨0, 3, extendPacket0 0x4158⟩,
      ⟨1, 2, extendPacket0 0x4158⟩,
      ⟨1, 3, extendPacket0 0x49d0⟩,
      ⟨2, 3, extendPacket0 0x95b⟩,
      ⟨2, 4, extendPacket0 0x3054⟩,
      ⟨2, 5, extendPacket0 0x3054⟩,
      ⟨2, 7, extendPacket0 0x507⟩,
      ⟨4, 7, extendPacket0 0x3187⟩,
      ⟨5, 7, extendPacket0 0x3480⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1917

namespace Levine.ChartWalshPrice.SignedPivot5_1917

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 1917 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 1917 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1917

namespace Levine.ChartWalshPrice.SignedPivot5_1917

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 1917 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1917
