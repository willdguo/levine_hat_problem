import Levine.ChartWalshData.SignedPivot3_915Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_915

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 7 0 [0x5], 6, ![
    ⟨extendPacket4 0x52, extendPacket4 0x2232⟩,
    ⟨extendPacket4 0x75, extendPacket4 0x6a39⟩,
    ⟨extendPacket4 0x68, extendPacket4 0x3880⟩,
    ⟨extendPacket4 0x10, extendPacket4 0x14⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x4440⟩,
    ⟨extendPacket4 0x60, extendPacket4 0x4700⟩], [
    ⟨16, [
      ⟨extendPacket4 0x1d, extendPacket4 0x6, extendPacket4 0x4209⟩,
      ⟨extendPacket4 0xd, extendPacket4 0xe, extendPacket4 0x2d⟩,
      ⟨extendPacket4 0x12, extendPacket4 0x11, extendPacket4 0x4242⟩,
      ⟨extendPacket4 0x2, extendPacket4 0x19, extendPacket4 0x66⟩], [
      ⟨0, 1, extendPacket4 0x34⟩,
      ⟨0, 2, extendPacket4 0x320⟩,
      ⟨0, 3, extendPacket4 0x17⟩,
      ⟨0, 4, extendPacket4 0x4721⟩,
      ⟨0, 5, extendPacket4 0x654⟩,
      ⟨1, 2, extendPacket4 0x4156⟩,
      ⟨1, 3, extendPacket4 0x415f⟩,
      ⟨1, 4, extendPacket4 0x4416⟩,
      ⟨1, 5, extendPacket4 0x654⟩,
      ⟨2, 3, extendPacket4 0x17⟩,
      ⟨3, 4, extendPacket4 0x4156⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x52, extendPacket4 0x1, extendPacket4 0x2222⟩,
      ⟨extendPacket4 0x1f, extendPacket4 0x1f, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0x8, extendPacket4 0x24, extendPacket4 0x780⟩,
      ⟨extendPacket4 0x5, extendPacket4 0x2a, extendPacket4 0x528⟩], [
      ⟨0, 1, extendPacket4 0x49ea⟩,
      ⟨0, 2, extendPacket4 0x896⟩,
      ⟨0, 3, extendPacket4 0x23a3⟩,
      ⟨0, 4, extendPacket4 0x6482⟩,
      ⟨0, 5, extendPacket4 0x660⟩,
      ⟨1, 2, extendPacket4 0x61dc⟩,
      ⟨1, 3, extendPacket4 0x49c0⟩,
      ⟨1, 4, extendPacket4 0x888⟩,
      ⟨1, 5, extendPacket4 0xdc8⟩,
      ⟨2, 3, extendPacket4 0x881⟩,
      ⟨2, 4, extendPacket4 0x4c80⟩,
      ⟨2, 5, extendPacket4 0xb82⟩,
      ⟨3, 4, extendPacket4 0x4401⟩,
      ⟨3, 5, extendPacket4 0x303⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xf, extendPacket4 0x17, extendPacket4 0x2409⟩,
      ⟨extendPacket4 0x15, extendPacket4 0x22, extendPacket4 0x2409⟩], [
      ⟨0, 1, extendPacket4 0x49c9⟩,
      ⟨0, 2, extendPacket4 0x2815⟩,
      ⟨0, 4, extendPacket4 0x6495⟩,
      ⟨0, 5, extendPacket4 0x2094⟩,
      ⟨1, 2, extendPacket4 0x415f⟩,
      ⟨1, 4, extendPacket4 0x441f⟩,
      ⟨1, 5, extendPacket4 0x441f⟩,
      ⟨2, 4, extendPacket4 0x4401⟩,
      ⟨4, 5, extendPacket4 0x4401⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x18, extendPacket4 0x2c, extendPacket4 0x1980⟩,
      ⟨extendPacket4 0x7, extendPacket4 0x33, extendPacket4 0x909⟩,
      ⟨extendPacket4 0x4f, extendPacket4 0x7, extendPacket4 0x1089⟩], [
      ⟨0, 1, extendPacket4 0x2380⟩,
      ⟨0, 2, extendPacket4 0x3b81⟩,
      ⟨0, 3, extendPacket4 0x320⟩,
      ⟨0, 4, extendPacket4 0x314⟩,
      ⟨0, 5, extendPacket4 0x314⟩,
      ⟨1, 2, extendPacket4 0x388b⟩,
      ⟨1, 3, extendPacket4 0x8a2⟩,
      ⟨1, 4, extendPacket4 0x89f⟩,
      ⟨1, 5, extendPacket4 0x31d⟩,
      ⟨2, 3, extendPacket4 0x1080⟩,
      ⟨2, 5, extendPacket4 0x1383⟩,
      ⟨3, 5, extendPacket4 0x303⟩,
      ⟨4, 5, extendPacket4 0x303⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x17, extendPacket4 0x3b, extendPacket4 0x4b⟩,
      ⟨extendPacket4 0xa, extendPacket4 0x3d, extendPacket4 0x66⟩,
      ⟨extendPacket4 0x65, extendPacket4 0xa, extendPacket4 0x2d⟩], [
      ⟨0, 1, extendPacket4 0x427f⟩,
      ⟨0, 2, extendPacket4 0x23⟩,
      ⟨0, 3, extendPacket4 0x34⟩,
      ⟨0, 4, extendPacket4 0x4435⟩,
      ⟨0, 5, extendPacket4 0x660⟩,
      ⟨1, 2, extendPacket4 0x4156⟩,
      ⟨1, 3, extendPacket4 0x34⟩,
      ⟨1, 4, extendPacket4 0x549⟩,
      ⟨1, 5, extendPacket4 0x65d⟩,
      ⟨2, 3, extendPacket4 0x17⟩,
      ⟨2, 4, extendPacket4 0x4141⟩,
      ⟨3, 4, extendPacket4 0x17⟩,
      ⟨3, 5, extendPacket4 0x17⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_915


namespace Levine.ChartWalshPrice.SignedPivot3_915

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 915 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 915 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_915


namespace Levine.ChartWalshPrice.SignedPivot3_915

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 915 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_915


namespace Levine.ChartWalshPrice.SignedPivot3_915

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid4 : Section.Scores.paid block4 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_915
