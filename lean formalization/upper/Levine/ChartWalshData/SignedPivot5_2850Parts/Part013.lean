import Levine.ChartWalshData.SignedPivot5_2850Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot5_2850

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 9 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 9 0 [0x5c], 8, ![
    ⟨extendPacket3 0x51, extendPacket3 0x5401⟩,
    ⟨extendPacket3 0x6a, extendPacket3 0x1882⟩,
    ⟨extendPacket3 0x1fc, extendPacket3 0x88⟩,
    ⟨extendPacket3 0xc8, extendPacket3 0x7c84⟩,
    ⟨extendPacket3 0x150, extendPacket3 0x510⟩,
    ⟨extendPacket3 0x1c8, extendPacket3 0x78c0⟩,
    ⟨extendPacket3 0xe8, extendPacket3 0x7ca0⟩,
    ⟨extendPacket3 0x180, extendPacket3 0x600⟩], [
    ⟨16, [
      ⟨extendPacket3 0x183, extendPacket3 0x53, extendPacket3 0x3030⟩,
      ⟨extendPacket3 0x44, extendPacket3 0x54, extendPacket3 0x3030⟩,
      ⟨extendPacket3 0x15, extendPacket3 0x55, extendPacket3 0x2409⟩,
      ⟨extendPacket3 0x2e, extendPacket3 0x56, extendPacket3 0x208a⟩,
      ⟨extendPacket3 0xdc, extendPacket3 0x64, extendPacket3 0x4c8⟩,
      ⟨extendPacket3 0x182, extendPacket3 0x6a, extendPacket3 0x66⟩,
      ⟨extendPacket3 0x45, extendPacket3 0x6d, extendPacket3 0x2d⟩], [
      ⟨0, 1, extendPacket3 0x16bc⟩,
      ⟨0, 3, extendPacket3 0x1067⟩,
      ⟨0, 4, extendPacket3 0x635⟩,
      ⟨0, 5, extendPacket3 0x1089⟩,
      ⟨1, 2, extendPacket3 0x18ef⟩,
      ⟨1, 3, extendPacket3 0x1067⟩,
      ⟨1, 4, extendPacket3 0x6db⟩,
      ⟨1, 5, extendPacket3 0x1067⟩,
      ⟨2, 3, extendPacket3 0x26bf⟩,
      ⟨2, 4, extendPacket3 0x635⟩,
      ⟨2, 5, extendPacket3 0x866⟩,
      ⟨3, 5, extendPacket3 0x6db⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x99, extendPacket3 0x9, extendPacket3 0x2805⟩,
      ⟨extendPacket3 0xac, extendPacket3 0x14, extendPacket3 0x198⟩,
      ⟨extendPacket3 0xc6, extendPacket3 0x16, extendPacket3 0xc12⟩,
      ⟨extendPacket3 0x35, extendPacket3 0x1d, extendPacket3 0x505⟩,
      ⟨extendPacket3 0xe, extendPacket3 0x1e, extendPacket3 0x208a⟩], [
      ⟨0, 1, extendPacket3 0x888⟩,
      ⟨0, 2, extendPacket3 0x635⟩,
      ⟨0, 3, extendPacket3 0x208a⟩,
      ⟨0, 4, extendPacket3 0x725⟩,
      ⟨1, 2, extendPacket3 0x888⟩,
      ⟨1, 3, extendPacket3 0x2802⟩,
      ⟨1, 4, extendPacket3 0xebd⟩,
      ⟨2, 3, extendPacket3 0x26bf⟩,
      ⟨3, 4, extendPacket3 0x27af⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x151, extendPacket3 0x29, extendPacket3 0x5005⟩,
      ⟨extendPacket3 0x1, extendPacket3 0x39, extendPacket3 0x505⟩,
      ⟨extendPacket3 0x3a, extendPacket3 0x3a, extendPacket3 0x186⟩,
      ⟨extendPacket3 0x82, extendPacket3 0x42, extendPacket3 0x4422⟩,
      ⟨extendPacket3 0x4a, extendPacket3 0x4a, extendPacket3 0x10a4⟩], [
      ⟨0, 1, extendPacket3 0x4650⟩,
      ⟨0, 3, extendPacket3 0x4650⟩,
      ⟨0, 4, extendPacket3 0x725⟩,
      ⟨0, 5, extendPacket3 0x5002⟩,
      ⟨0, 6, extendPacket3 0x4650⟩,
      ⟨1, 3, extendPacket3 0x208a⟩,
      ⟨1, 4, extendPacket3 0x7cb⟩,
      ⟨1, 5, extendPacket3 0x208a⟩,
      ⟨1, 6, extendPacket3 0x1652⟩,
      ⟨3, 5, extendPacket3 0x635⟩,
      ⟨3, 6, extendPacket3 0xee⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1fd, extendPacket3 0x3d, extendPacket3 0x5005⟩,
      ⟨extendPacket3 0xd3, extendPacket3 0x43, extendPacket3 0x3003⟩,
      ⟨extendPacket3 0x145, extendPacket3 0x45, extendPacket3 0x2828⟩,
      ⟨extendPacket3 0x1b, extendPacket3 0x4b, extendPacket3 0x8a2⟩,
      ⟨extendPacket3 0x18d, extendPacket3 0x4d, extendPacket3 0x408c⟩], [
      ⟨0, 1, extendPacket3 0x635⟩,
      ⟨0, 2, extendPacket3 0x635⟩,
      ⟨0, 3, extendPacket3 0x1089⟩,
      ⟨0, 4, extendPacket3 0x4065⟩,
      ⟨0, 5, extendPacket3 0x5637⟩,
      ⟨0, 6, extendPacket3 0x408b⟩,
      ⟨1, 2, extendPacket3 0x1801⟩,
      ⟨1, 3, extendPacket3 0x2802⟩,
      ⟨1, 4, extendPacket3 0x1089⟩,
      ⟨1, 6, extendPacket3 0x16bc⟩,
      ⟨2, 3, extendPacket3 0x208a⟩,
      ⟨2, 6, extendPacket3 0x635⟩,
      ⟨3, 4, extendPacket3 0xee⟩,
      ⟨3, 5, extendPacket3 0x635⟩,
      ⟨3, 6, extendPacket3 0xee⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x3b, extendPacket3 0x3, extendPacket3 0x483⟩,
      ⟨extendPacket3 0xc8, extendPacket3 0x8, extendPacket3 0x3480⟩,
      ⟨extendPacket3 0x101, extendPacket3 0x11, extendPacket3 0x1111⟩,
      ⟨extendPacket3 0x1f2, extendPacket3 0x1a, extendPacket3 0x2112⟩], [
      ⟨0, 1, extendPacket3 0x6db⟩,
      ⟨0, 3, extendPacket3 0x1652⟩,
      ⟨0, 4, extendPacket3 0x1177⟩,
      ⟨1, 3, extendPacket3 0x208a⟩,
      ⟨1, 4, extendPacket3 0x1fe⟩,
      ⟨3, 4, extendPacket3 0x219a⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xa2, extendPacket3 0xa, extendPacket3 0x6006⟩,
      ⟨extendPacket3 0x165, extendPacket3 0xd, extendPacket3 0x2805⟩,
      ⟨extendPacket3 0x1f3, extendPacket3 0x23, extendPacket3 0x3003⟩,
      ⟨extendPacket3 0x34, extendPacket3 0x24, extendPacket3 0x7800⟩], [
      ⟨0, 1, extendPacket3 0x5ebf⟩,
      ⟨0, 2, extendPacket3 0x5637⟩,
      ⟨0, 3, extendPacket3 0x4065⟩,
      ⟨0, 5, extendPacket3 0x408b⟩,
      ⟨1, 3, extendPacket3 0x2e37⟩,
      ⟨1, 5, extendPacket3 0x2802⟩,
      ⟨2, 3, extendPacket3 0x635⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x14, extendPacket3 0x6c, extendPacket3 0x4848⟩,
      ⟨extendPacket3 0x2f, extendPacket3 0x6f, extendPacket3 0x4c8⟩,
      ⟨extendPacket3 0x21, extendPacket3 0x71, extendPacket3 0x5500⟩,
      ⟨extendPacket3 0x1a, extendPacket3 0x72, extendPacket3 0x1980⟩], [
      ⟨0, 1, extendPacket3 0x16bc⟩,
      ⟨0, 2, extendPacket3 0x46be⟩,
      ⟨0, 3, extendPacket3 0x4650⟩,
      ⟨0, 4, extendPacket3 0x4740⟩,
      ⟨0, 5, extendPacket3 0xee⟩,
      ⟨1, 2, extendPacket3 0x888⟩,
      ⟨1, 3, extendPacket3 0x2ed9⟩,
      ⟨1, 4, extendPacket3 0xfad⟩,
      ⟨1, 5, extendPacket3 0x2064⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xf, extendPacket3 0x27, extendPacket3 0x208a⟩,
      ⟨extendPacket3 0xc7, extendPacket3 0x2f, extendPacket3 0x4b⟩,
      ⟨extendPacket3 0xc9, extendPacket3 0x31, extendPacket3 0x20c1⟩], [
      ⟨0, 1, extendPacket3 0x635⟩,
      ⟨0, 2, extendPacket3 0x1067⟩,
      ⟨0, 3, extendPacket3 0x1089⟩,
      ⟨0, 4, extendPacket3 0x1067⟩,
      ⟨0, 5, extendPacket3 0x16bc⟩,
      ⟨1, 2, extendPacket3 0x1801⟩,
      ⟨1, 3, extendPacket3 0x1652⟩,
      ⟨1, 4, extendPacket3 0x1089⟩,
      ⟨1, 5, extendPacket3 0x30ed⟩,
      ⟨2, 3, extendPacket3 0x208a⟩,
      ⟨2, 5, extendPacket3 0x866⟩,
      ⟨3, 4, extendPacket3 0x208a⟩,
      ⟨3, 5, extendPacket3 0x6db⟩,
      ⟨4, 5, extendPacket3 0xee⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2850

namespace Levine.ChartWalshPrice.SignedPivot5_2850

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 5 2850 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2850 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2850

namespace Levine.ChartWalshPrice.SignedPivot5_2850

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 5 2850 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2850
