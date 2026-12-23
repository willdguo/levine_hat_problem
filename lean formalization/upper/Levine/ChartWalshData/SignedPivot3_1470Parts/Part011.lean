import Levine.ChartWalshData.SignedPivot3_1470Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot3_1470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 7 0 0

def packet7 : Section.Packet :=
  ⟨0, masks 7 0 [0x1d], 6, ![
    ⟨extendPacket7 0x42, extendPacket7 0x7e62⟩,
    ⟨extendPacket7 0x71, extendPacket7 0x4801⟩,
    ⟨extendPacket7 0x54, extendPacket7 0x6028⟩,
    ⟨extendPacket7 0x40, extendPacket7 0x1804⟩,
    ⟨extendPacket7 0x38, extendPacket7 0x7ad0⟩,
    ⟨extendPacket7 0x60, extendPacket7 0x1d00⟩], [
    ⟨16, [
      ⟨extendPacket7 0x25, extendPacket7 0x6, extendPacket7 0x2828⟩,
      ⟨extendPacket7 0x2, extendPacket7 0x9, extendPacket7 0x6666⟩,
      ⟨extendPacket7 0x31, extendPacket7 0xa, extendPacket7 0x5005⟩,
      ⟨extendPacket7 0xb, extendPacket7 0x13, extendPacket7 0x4803⟩,
      ⟨extendPacket7 0x11, extendPacket7 0x22, extendPacket7 0x5500⟩,
      ⟨extendPacket7 0x76, extendPacket7 0x25, extendPacket7 0x348⟩], [
      ⟨0, 1, extendPacket7 0x7447⟩,
      ⟨0, 2, extendPacket7 0xe2d⟩,
      ⟨0, 3, extendPacket7 0x767f⟩,
      ⟨0, 4, extendPacket7 0x602b⟩,
      ⟨0, 5, extendPacket7 0x1f69⟩,
      ⟨1, 2, extendPacket7 0x2a⟩,
      ⟨1, 3, extendPacket7 0x510d⟩,
      ⟨1, 4, extendPacket7 0x945⟩,
      ⟨1, 5, extendPacket7 0x490c⟩,
      ⟨2, 4, extendPacket7 0x2062⟩,
      ⟨2, 5, extendPacket7 0x528⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x16, extendPacket7 0x5, extendPacket7 0x1e00⟩,
      ⟨extendPacket7 0x14, extendPacket7 0xc, extendPacket7 0x5028⟩,
      ⟨extendPacket7 0x56, extendPacket7 0xd, extendPacket7 0x606⟩,
      ⟨extendPacket7 0x65, extendPacket7 0xe, extendPacket7 0x2d⟩,
      ⟨extendPacket7 0x27, extendPacket7 0xf, extendPacket7 0x4803⟩], [
      ⟨0, 1, extendPacket7 0x401b⟩,
      ⟨0, 3, extendPacket7 0x561d⟩,
      ⟨1, 2, extendPacket7 0x2a⟩,
      ⟨1, 3, extendPacket7 0x490c⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x9, extendPacket7 0x1a, extendPacket7 0x2244⟩,
      ⟨extendPacket7 0x7, extendPacket7 0x27, extendPacket7 0x4b⟩,
      ⟨extendPacket7 0x5, extendPacket7 0x2e, extendPacket7 0x2d⟩,
      ⟨extendPacket7 0x42, extendPacket7 0x1, extendPacket7 0x2222⟩], [
      ⟨0, 1, extendPacket7 0x2e37⟩,
      ⟨0, 2, extendPacket7 0x96f⟩,
      ⟨0, 3, extendPacket7 0x6711⟩,
      ⟨0, 4, extendPacket7 0x2b4d⟩,
      ⟨0, 5, extendPacket7 0x4063⟩,
      ⟨1, 3, extendPacket7 0x401b⟩,
      ⟨1, 5, extendPacket7 0x4c0e⟩,
      ⟨2, 3, extendPacket7 0x93d⟩,
      ⟨3, 4, extendPacket7 0x945⟩,
      ⟨3, 5, extendPacket7 0xc15⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x7a, extendPacket7 0x11, extendPacket7 0x4b0⟩,
      ⟨extendPacket7 0x67, extendPacket7 0x7, extendPacket7 0x4b⟩,
      ⟨extendPacket7 0x6c, extendPacket7 0x14, extendPacket7 0x78⟩,
      ⟨extendPacket7 0x5f, extendPacket7 0x17, extendPacket7 0x483⟩], [
      ⟨0, 1, extendPacket7 0x4c5c⟩,
      ⟨0, 2, extendPacket7 0x6c6c⟩,
      ⟨0, 4, extendPacket7 0x295f⟩,
      ⟨1, 2, extendPacket7 0x490c⟩,
      ⟨1, 4, extendPacket7 0x987⟩,
      ⟨2, 4, extendPacket7 0x20d8⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0xc, extendPacket7 0x34, extendPacket7 0x78⟩,
      ⟨extendPacket7 0xe, extendPacket7 0x3d, extendPacket7 0x1e⟩,
      ⟨extendPacket7 0x73, extendPacket7 0xb, extendPacket7 0x66⟩], [
      ⟨0, 1, extendPacket7 0x5d4a⟩,
      ⟨0, 2, extendPacket7 0x602b⟩,
      ⟨0, 3, extendPacket7 0x550⟩,
      ⟨0, 4, extendPacket7 0x295f⟩,
      ⟨0, 5, extendPacket7 0x4063⟩,
      ⟨1, 2, extendPacket7 0x4926⟩,
      ⟨1, 3, extendPacket7 0x1116⟩,
      ⟨1, 5, extendPacket7 0x4c0e⟩,
      ⟨2, 3, extendPacket7 0x93d⟩,
      ⟨2, 4, extendPacket7 0x2062⟩,
      ⟨3, 4, extendPacket7 0x917⟩,
      ⟨3, 5, extendPacket7 0xc15⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x2e, extendPacket7 0x15, extendPacket7 0x4092⟩,
      ⟨extendPacket7 0x1d, extendPacket7 0x16, extendPacket7 0x40a1⟩,
      ⟨extendPacket7 0x4b, extendPacket7 0x1b, extendPacket7 0x33⟩], [
      ⟨0, 1, extendPacket7 0x401b⟩,
      ⟨0, 2, extendPacket7 0x2927⟩,
      ⟨0, 3, extendPacket7 0x4063⟩,
      ⟨0, 4, extendPacket7 0x20a0⟩,
      ⟨1, 2, extendPacket7 0x917⟩,
      ⟨1, 3, extendPacket7 0x401b⟩,
      ⟨1, 4, extendPacket7 0x90⟩,
      ⟨2, 4, extendPacket7 0x2030⟩,
      ⟨3, 4, extendPacket7 0x52⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x78, extendPacket7 0x18, extendPacket7 0x2094⟩,
      ⟨extendPacket7 0x6e, extendPacket7 0x1d, extendPacket7 0x1e⟩,
      ⟨extendPacket7 0x1f, extendPacket7 0x1f, extendPacket7 0x208a⟩], [
      ⟨0, 1, extendPacket7 0x7852⟩,
      ⟨0, 2, extendPacket7 0x6001⟩,
      ⟨0, 3, extendPacket7 0x490c⟩,
      ⟨0, 4, extendPacket7 0x90⟩,
      ⟨1, 2, extendPacket7 0x490c⟩,
      ⟨1, 3, extendPacket7 0x581a⟩,
      ⟨1, 4, extendPacket7 0xc2⟩,
      ⟨2, 3, extendPacket7 0x917⟩,
      ⟨2, 4, extendPacket7 0x90⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x22, extendPacket7 0x21, extendPacket7 0x2222⟩,
      ⟨extendPacket7 0x53, extendPacket7 0x23, extendPacket7 0x303⟩,
      ⟨extendPacket7 0x45, extendPacket7 0x26, extendPacket7 0x2121⟩], [
      ⟨0, 1, extendPacket7 0x2e37⟩,
      ⟨0, 2, extendPacket7 0x2c25⟩,
      ⟨0, 5, extendPacket7 0x490c⟩,
      ⟨1, 2, extendPacket7 0x917⟩,
      ⟨1, 5, extendPacket7 0x4c0e⟩,
      ⟨2, 5, extendPacket7 0x502⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1470


namespace Levine.ChartWalshPrice.SignedPivot3_1470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet7_ok : packet7.valid 3 1470 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1470 ledger0.rates packet7 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1470


namespace Levine.ChartWalshPrice.SignedPivot3_1470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block7 : Section.Block 3 1470 := ⟨ledger0, packet7, ⟨packet7_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1470


namespace Levine.ChartWalshPrice.SignedPivot3_1470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid7 : Section.Scores.paid block7 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1470
