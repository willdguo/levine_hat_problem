import Levine.ChartWalshData.SignedPivot3_370Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 7 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 7 0 [0x62], 6, ![
    ⟨extendPacket5 0x11, extendPacket5 0x5541⟩,
    ⟨extendPacket5 0x74, extendPacket5 0x7d28⟩,
    ⟨extendPacket5 0x8, extendPacket5 0x7f80⟩,
    ⟨extendPacket5 0x60, extendPacket5 0x544⟩,
    ⟨extendPacket5 0x22, extendPacket5 0x6602⟩,
    ⟨extendPacket5 0x70, extendPacket5 0x550⟩], [
    ⟨8, [
      ⟨extendPacket5 0x5, extendPacket5 0xb, extendPacket5 0x2805⟩,
      ⟨extendPacket5 0x42, extendPacket5 0x18, extendPacket5 0x2244⟩,
      ⟨extendPacket5 0x19, extendPacket5 0x5, extendPacket5 0xa41⟩], [
      ⟨0, 1, extendPacket5 0x2415⟩,
      ⟨0, 2, extendPacket5 0x61d⟩,
      ⟨0, 3, extendPacket5 0x55⟩,
      ⟨1, 2, extendPacket5 0x915⟩,
      ⟨1, 3, extendPacket5 0x915⟩,
      ⟨1, 4, extendPacket5 0x2415⟩,
      ⟨2, 3, extendPacket5 0x34a⟩,
      ⟨2, 4, extendPacket5 0x61d⟩,
      ⟨3, 4, extendPacket5 0x55⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x36, extendPacket5 0x1a, extendPacket5 0xc0c⟩,
      ⟨extendPacket5 0x4a, extendPacket5 0x1c, extendPacket5 0x8c4⟩,
      ⟨extendPacket5 0x1c, extendPacket5 0xe, extendPacket5 0x4c8⟩], [
      ⟨0, 2, extendPacket5 0x648⟩,
      ⟨0, 4, extendPacket5 0x648⟩,
      ⟨1, 2, extendPacket5 0x888⟩,
      ⟨1, 3, extendPacket5 0x55⟩,
      ⟨1, 4, extendPacket5 0x19d⟩,
      ⟨2, 3, extendPacket5 0x55⟩,
      ⟨2, 4, extendPacket5 0x19d⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x43, extendPacket5 0x31, extendPacket5 0x3003⟩,
      ⟨extendPacket5 0x4b, extendPacket5 0x35, extendPacket5 0x4803⟩,
      ⟨extendPacket5 0x18, extendPacket5 0x2c, extendPacket5 0x7800⟩], [
      ⟨0, 1, extendPacket5 0x2d00⟩,
      ⟨0, 2, extendPacket5 0x1709⟩,
      ⟨0, 3, extendPacket5 0x5002⟩,
      ⟨0, 4, extendPacket5 0x5280⟩,
      ⟨1, 2, extendPacket5 0x2117⟩,
      ⟨1, 3, extendPacket5 0x2802⟩,
      ⟨1, 4, extendPacket5 0x2d00⟩,
      ⟨2, 4, extendPacket5 0x502⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x14, extendPacket5 0xa, extendPacket5 0x4848⟩,
      ⟨extendPacket5 0x47, extendPacket5 0x13, extendPacket5 0x4848⟩], [
      ⟨0, 1, extendPacket5 0x1c8⟩,
      ⟨0, 2, extendPacket5 0xa0a⟩,
      ⟨0, 3, extendPacket5 0x51ca⟩,
      ⟨0, 4, extendPacket5 0x425c⟩,
      ⟨1, 3, extendPacket5 0x19c9⟩,
      ⟨1, 4, extendPacket5 0x888⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x4, extendPacket5 0x22, extendPacket5 0x3048⟩,
      ⟨extendPacket5 0x4f, extendPacket5 0x17, extendPacket5 0x3048⟩], [
      ⟨0, 1, extendPacket5 0x29ca⟩,
      ⟨0, 2, extendPacket5 0x1854⟩,
      ⟨0, 4, extendPacket5 0x10dc⟩,
      ⟨0, 5, extendPacket5 0x1c8⟩,
      ⟨1, 2, extendPacket5 0x2208⟩,
      ⟨1, 4, extendPacket5 0x2208⟩,
      ⟨1, 5, extendPacket5 0x31cb⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x3b, extendPacket5 0x15, extendPacket5 0x483⟩,
      ⟨extendPacket5 0x2f, extendPacket5 0x1f, extendPacket5 0x483⟩], [
      ⟨0, 1, extendPacket5 0x557⟩,
      ⟨0, 3, extendPacket5 0x158b⟩,
      ⟨1, 2, extendPacket5 0x282⟩,
      ⟨1, 3, extendPacket5 0x1141⟩,
      ⟨1, 4, extendPacket5 0x282⟩,
      ⟨2, 3, extendPacket5 0x282⟩,
      ⟨3, 4, extendPacket5 0x282⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x2b, extendPacket5 0x3d, extendPacket5 0x483⟩,
      ⟨extendPacket5 0x3f, extendPacket5 0x37, extendPacket5 0x483⟩], [
      ⟨0, 1, extendPacket5 0x557⟩,
      ⟨0, 3, extendPacket5 0x158b⟩,
      ⟨1, 2, extendPacket5 0x282⟩,
      ⟨1, 3, extendPacket5 0x1141⟩,
      ⟨1, 4, extendPacket5 0x282⟩,
      ⟨2, 3, extendPacket5 0x282⟩,
      ⟨3, 4, extendPacket5 0x282⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x27, extendPacket5 0x1b, extendPacket5 0x303⟩,
      ⟨extendPacket5 0x33, extendPacket5 0x11, extendPacket5 0x303⟩], [
      ⟨0, 1, extendPacket5 0x55⟩,
      ⟨0, 3, extendPacket5 0x1089⟩,
      ⟨1, 3, extendPacket5 0x1141⟩,
      ⟨1, 4, extendPacket5 0x282⟩,
      ⟨3, 4, extendPacket5 0x282⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x37, extendPacket5 0x33, extendPacket5 0x303⟩,
      ⟨extendPacket5 0x23, extendPacket5 0x39, extendPacket5 0x303⟩], [
      ⟨0, 1, extendPacket5 0x55⟩,
      ⟨0, 3, extendPacket5 0x1089⟩,
      ⟨1, 3, extendPacket5 0x1141⟩,
      ⟨1, 4, extendPacket5 0x282⟩,
      ⟨3, 4, extendPacket5 0x282⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x9, extendPacket5 0x2d, extendPacket5 0x2094⟩,
      ⟨extendPacket5 0x4e, extendPacket5 0x3e, extendPacket5 0x2094⟩], [
      ⟨0, 1, extendPacket5 0x2802⟩,
      ⟨0, 2, extendPacket5 0x888⟩,
      ⟨0, 3, extendPacket5 0x1114⟩,
      ⟨0, 5, extendPacket5 0x1114⟩,
      ⟨1, 2, extendPacket5 0x282⟩,
      ⟨1, 3, extendPacket5 0x1114⟩,
      ⟨1, 4, extendPacket5 0x2395⟩,
      ⟨1, 5, extendPacket5 0x1114⟩,
      ⟨2, 4, extendPacket5 0x19d⟩,
      ⟨3, 4, extendPacket5 0x55⟩,
      ⟨4, 5, extendPacket5 0x55⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_370


namespace Levine.ChartWalshPrice.SignedPivot3_370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 3 370 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 370 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_370


namespace Levine.ChartWalshPrice.SignedPivot3_370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 3 370 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_370


namespace Levine.ChartWalshPrice.SignedPivot3_370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid5 : Section.Scores.paid block5 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_370
