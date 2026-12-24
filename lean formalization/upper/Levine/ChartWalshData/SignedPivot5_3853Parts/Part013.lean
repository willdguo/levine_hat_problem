import Levine.ChartWalshData.SignedPivot5_3853Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot5_3853

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 9 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 9 0 [0x153, 0x74], 7, ![
    ⟨extendPacket3 0xb1, extendPacket3 0x4d01⟩,
    ⟨extendPacket3 0x8, extendPacket3 0x7f80⟩,
    ⟨extendPacket3 0x62, extendPacket3 0x6022⟩,
    ⟨extendPacket3 0x80, extendPacket3 0x1804⟩,
    ⟨extendPacket3 0x74, extendPacket3 0x7e28⟩,
    ⟨extendPacket3 0xd0, extendPacket3 0x1e10⟩,
    ⟨extendPacket3 0x160, extendPacket3 0x4f40⟩], [
    ⟨16, [
      ⟨extendPacket3 0x39, extendPacket3 0xb, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0x16, extendPacket3 0x14, extendPacket3 0xa0a⟩,
      ⟨extendPacket3 0x1e, extendPacket3 0x16, extendPacket3 0x208a⟩], [
      ⟨0, 1, extendPacket3 0x7ad8⟩,
      ⟨0, 2, extendPacket3 0x483c⟩,
      ⟨0, 3, extendPacket3 0x1980⟩,
      ⟨0, 4, extendPacket3 0x936⟩,
      ⟨1, 2, extendPacket3 0x62b3⟩,
      ⟨1, 3, extendPacket3 0x2393⟩,
      ⟨1, 4, extendPacket3 0x23b9⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x8, extendPacket3 0x2, extendPacket3 0x5500⟩,
      ⟨extendPacket3 0x31, extendPacket3 0x9, extendPacket3 0x5500⟩], [
      ⟨0, 1, extendPacket3 0x4d0e⟩,
      ⟨0, 3, extendPacket3 0x5d92⟩,
      ⟨1, 3, extendPacket3 0x1841⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x45, extendPacket3 0x19, extendPacket3 0x2d⟩,
      ⟨extendPacket3 0x4d, extendPacket3 0x1b, extendPacket3 0x2d⟩], [
      ⟨0, 1, extendPacket3 0x1841⟩,
      ⟨0, 3, extendPacket3 0x1980⟩,
      ⟨1, 3, extendPacket3 0x91c⟩,
      ⟨1, 4, extendPacket3 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x27, extendPacket3 0x1d, extendPacket3 0x303⟩,
      ⟨extendPacket3 0x3, extendPacket3 0x25, extendPacket3 0x303⟩], [
      ⟨0, 1, extendPacket3 0x6640⟩,
      ⟨0, 2, extendPacket3 0x6180⟩,
      ⟨0, 3, extendPacket3 0x1c1⟩,
      ⟨0, 4, extendPacket3 0x1c1⟩,
      ⟨0, 5, extendPacket3 0x601⟩,
      ⟨1, 2, extendPacket3 0x6358⟩,
      ⟨1, 3, extendPacket3 0x2252⟩,
      ⟨1, 4, extendPacket3 0x2252⟩,
      ⟨1, 5, extendPacket3 0x274a⟩,
      ⟨2, 3, extendPacket3 0x208a⟩,
      ⟨2, 4, extendPacket3 0x2252⟩,
      ⟨2, 5, extendPacket3 0x208a⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x2f, extendPacket3 0x1f, extendPacket3 0x483⟩,
      ⟨extendPacket3 0xb, extendPacket3 0x27, extendPacket3 0x483⟩], [
      ⟨0, 1, extendPacket3 0x2252⟩,
      ⟨0, 2, extendPacket3 0x20a0⟩,
      ⟨0, 3, extendPacket3 0x4d9⟩,
      ⟨0, 4, extendPacket3 0x4f3⟩,
      ⟨0, 5, extendPacket3 0x601⟩,
      ⟨1, 2, extendPacket3 0x2278⟩,
      ⟨1, 3, extendPacket3 0x208a⟩,
      ⟨1, 4, extendPacket3 0x20a0⟩,
      ⟨1, 5, extendPacket3 0x208a⟩,
      ⟨2, 3, extendPacket3 0x208a⟩,
      ⟨2, 4, extendPacket3 0x2252⟩,
      ⟨2, 5, extendPacket3 0x208a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3853

namespace Levine.ChartWalshPrice.SignedPivot5_3853

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 5 3853 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3853 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3853

namespace Levine.ChartWalshPrice.SignedPivot5_3853

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 5 3853 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3853
