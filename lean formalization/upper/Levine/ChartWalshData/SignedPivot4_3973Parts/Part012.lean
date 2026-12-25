import Levine.ChartWalshData.SignedPivot4_3973Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 4 3973 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3973 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973


namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 4 3973 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973


namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid6 : Section.Scores.paid block6 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973


namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 8 0 0

def packet7 : Section.Packet :=
  ⟨0, masks 8 0 [0x97], 7, ![
    ⟨extendPacket7 0x51, extendPacket7 0x5241⟩,
    ⟨extendPacket7 0xc2, extendPacket7 0x2062⟩,
    ⟨extendPacket7 0x48, extendPacket7 0x7880⟩,
    ⟨extendPacket7 0x20, extendPacket7 0x64⟩,
    ⟨extendPacket7 0x34, extendPacket7 0x7808⟩,
    ⟨extendPacket7 0x40, extendPacket7 0x700⟩,
    ⟨extendPacket7 0xd0, extendPacket7 0x4610⟩], [
    ⟨16, [
      ⟨extendPacket7 0x71, extendPacket7 0x9, extendPacket7 0x5005⟩,
      ⟨extendPacket7 0x11, extendPacket7 0x21, extendPacket7 0x5500⟩,
      ⟨extendPacket7 0x8, extendPacket7 0x24, extendPacket7 0x780⟩,
      ⟨extendPacket7 0x5, extendPacket7 0x39, extendPacket7 0x2d⟩,
      ⟨extendPacket7 0x1c, extendPacket7 0x3c, extendPacket7 0x2a8⟩], [
      ⟨0, 1, extendPacket7 0x20ac⟩,
      ⟨0, 2, extendPacket7 0x3044⟩,
      ⟨0, 3, extendPacket7 0x4388⟩,
      ⟨0, 4, extendPacket7 0x13df⟩,
      ⟨0, 5, extendPacket7 0x5547⟩,
      ⟨1, 2, extendPacket7 0x61⟩,
      ⟨1, 4, extendPacket7 0x61⟩,
      ⟨1, 5, extendPacket7 0x61⟩,
      ⟨2, 3, extendPacket7 0x1089⟩,
      ⟨2, 4, extendPacket7 0x1089⟩,
      ⟨2, 5, extendPacket7 0x510⟩,
      ⟨3, 4, extendPacket7 0x26⟩,
      ⟨3, 5, extendPacket7 0x26⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x81, extendPacket7 0x41, extendPacket7 0x1441⟩,
      ⟨extendPacket7 0x77, extendPacket7 0x53, extendPacket7 0xc12⟩,
      ⟨extendPacket7 0x1a, extendPacket7 0x66, extendPacket7 0x1980⟩,
      ⟨extendPacket7 0xec, extendPacket7 0x74, extendPacket7 0x198⟩,
      ⟨extendPacket7 0x17, extendPacket7 0x7b, extendPacket7 0x4b⟩], [
      ⟨0, 1, extendPacket7 0x13f9⟩,
      ⟨0, 2, extendPacket7 0x5010⟩,
      ⟨0, 3, extendPacket7 0x61⟩,
      ⟨0, 4, extendPacket7 0x8cf⟩,
      ⟨0, 5, extendPacket7 0x4099⟩,
      ⟨0, 6, extendPacket7 0x5010⟩,
      ⟨1, 2, extendPacket7 0x888⟩,
      ⟨1, 3, extendPacket7 0x208a⟩,
      ⟨1, 4, extendPacket7 0x888⟩,
      ⟨1, 5, extendPacket7 0x557⟩,
      ⟨1, 6, extendPacket7 0x311⟩,
      ⟨2, 3, extendPacket7 0x2802⟩,
      ⟨2, 4, extendPacket7 0x888⟩,
      ⟨2, 5, extendPacket7 0x1801⟩,
      ⟨2, 6, extendPacket7 0x5010⟩,
      ⟨3, 4, extendPacket7 0x888⟩,
      ⟨4, 5, extendPacket7 0x510⟩,
      ⟨5, 6, extendPacket7 0x4099⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x9e, extendPacket7 0x1e, extendPacket7 0x208a⟩,
      ⟨extendPacket7 0x74, extendPacket7 0x30, extendPacket7 0x6600⟩,
      ⟨extendPacket7 0xb, extendPacket7 0x47, extendPacket7 0x4092⟩,
      ⟨extendPacket7 0x6, extendPacket7 0x5a, extendPacket7 0x618⟩], [
      ⟨0, 1, extendPacket7 0x709a⟩,
      ⟨0, 2, extendPacket7 0x73cc⟩,
      ⟨0, 3, extendPacket7 0x1398⟩,
      ⟨0, 4, extendPacket7 0x5346⟩,
      ⟨0, 5, extendPacket7 0x40de⟩,
      ⟨0, 6, extendPacket7 0x40de⟩,
      ⟨1, 2, extendPacket7 0x3044⟩,
      ⟨1, 3, extendPacket7 0x208a⟩,
      ⟨1, 4, extendPacket7 0x47⟩,
      ⟨1, 5, extendPacket7 0x26cc⟩,
      ⟨1, 6, extendPacket7 0x47⟩,
      ⟨2, 3, extendPacket7 0x1089⟩,
      ⟨2, 4, extendPacket7 0x1089⟩,
      ⟨2, 6, extendPacket7 0xb99⟩,
      ⟨3, 5, extendPacket7 0x601⟩,
      ⟨3, 6, extendPacket7 0x311⟩,
      ⟨4, 6, extendPacket7 0xb99⟩,
      ⟨5, 6, extendPacket7 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x19, extendPacket7 0x5, extendPacket7 0x2a80⟩,
      ⟨extendPacket7 0x14, extendPacket7 0x18, extendPacket7 0x2828⟩,
      ⟨extendPacket7 0xd, extendPacket7 0x1d, extendPacket7 0x2a8⟩], [
      ⟨0, 1, extendPacket7 0x20ac⟩,
      ⟨0, 3, extendPacket7 0x1398⟩,
      ⟨0, 4, extendPacket7 0xbde⟩,
      ⟨1, 2, extendPacket7 0x2824⟩,
      ⟨1, 4, extendPacket7 0x2845⟩,
      ⟨2, 3, extendPacket7 0x388b⟩,
      ⟨2, 4, extendPacket7 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x79, extendPacket7 0x2d, extendPacket7 0x2424⟩,
      ⟨extendPacket7 0x12, extendPacket7 0x42, extendPacket7 0x2222⟩,
      ⟨extendPacket7 0x7a, extendPacket7 0x4e, extendPacket7 0x606⟩], [
      ⟨0, 1, extendPacket7 0x1398⟩,
      ⟨0, 2, extendPacket7 0x6054⟩,
      ⟨0, 3, extendPacket7 0x13be⟩,
      ⟨0, 5, extendPacket7 0x646⟩,
      ⟨0, 6, extendPacket7 0x5346⟩,
      ⟨1, 2, extendPacket7 0x3062⟩,
      ⟨1, 3, extendPacket7 0x26⟩,
      ⟨1, 5, extendPacket7 0x26cc⟩,
      ⟨1, 6, extendPacket7 0x20cd⟩,
      ⟨2, 3, extendPacket7 0x3003⟩,
      ⟨2, 6, extendPacket7 0x5301⟩,
      ⟨3, 5, extendPacket7 0x26⟩,
      ⟨3, 6, extendPacket7 0x26⟩,
      ⟨5, 6, extendPacket7 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x3c, extendPacket7 0x34, extendPacket7 0x780⟩,
      ⟨extendPacket7 0x1f, extendPacket7 0x5f, extendPacket7 0x483⟩,
      ⟨extendPacket7 0x3, extendPacket7 0x63, extendPacket7 0x303⟩], [
      ⟨0, 1, extendPacket7 0x1398⟩,
      ⟨0, 2, extendPacket7 0x43cf⟩,
      ⟨0, 3, extendPacket7 0x311⟩,
      ⟨0, 4, extendPacket7 0x47⟩,
      ⟨0, 5, extendPacket7 0x5547⟩,
      ⟨0, 6, extendPacket7 0x4388⟩,
      ⟨1, 2, extendPacket7 0x10ce⟩,
      ⟨1, 3, extendPacket7 0x208a⟩,
      ⟨1, 4, extendPacket7 0x47⟩,
      ⟨1, 5, extendPacket7 0x557⟩,
      ⟨2, 3, extendPacket7 0x208a⟩,
      ⟨2, 5, extendPacket7 0x1398⟩,
      ⟨2, 6, extendPacket7 0x4388⟩,
      ⟨3, 5, extendPacket7 0x601⟩,
      ⟨4, 5, extendPacket7 0x311⟩,
      ⟨5, 6, extendPacket7 0x4589⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x48, extendPacket7 0x4, extendPacket7 0x7800⟩,
      ⟨extendPacket7 0x72, extendPacket7 0x6a, extendPacket7 0x2112⟩,
      ⟨extendPacket7 0x7f, extendPacket7 0x77, extendPacket7 0x330⟩,
      ⟨extendPacket7 0x8a, extendPacket7 0x6, extendPacket7 0x1860⟩,
      ⟨extendPacket7 0xb3, extendPacket7 0xb, extendPacket7 0x4242⟩], [
      ⟨0, 1, extendPacket7 0x709a⟩,
      ⟨0, 2, extendPacket7 0x6302⟩,
      ⟨0, 3, extendPacket7 0x5360⟩,
      ⟨0, 4, extendPacket7 0x356⟩,
      ⟨0, 5, extendPacket7 0x356⟩,
      ⟨0, 6, extendPacket7 0x356⟩,
      ⟨1, 2, extendPacket7 0x2845⟩,
      ⟨1, 4, extendPacket7 0x61⟩,
      ⟨1, 5, extendPacket7 0x20eb⟩,
      ⟨1, 6, extendPacket7 0x20eb⟩,
      ⟨2, 3, extendPacket7 0x3003⟩,
      ⟨2, 5, extendPacket7 0x311⟩,
      ⟨2, 6, extendPacket7 0x311⟩,
      ⟨3, 5, extendPacket7 0x311⟩,
      ⟨3, 6, extendPacket7 0x311⟩,
      ⟨4, 5, extendPacket7 0x311⟩,
      ⟨4, 6, extendPacket7 0x311⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973
