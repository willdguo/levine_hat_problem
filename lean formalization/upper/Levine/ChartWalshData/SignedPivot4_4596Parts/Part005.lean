import Levine.ChartWalshData.SignedPivot4_4596Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_4596

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x1f], 7, ![
    ⟨extendPacket1 0x31, extendPacket1 0x5401⟩,
    ⟨extendPacket1 0xaa, extendPacket1 0xca2⟩,
    ⟨extendPacket1 0xd4, extendPacket1 0x6628⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x1404⟩,
    ⟨extendPacket1 0x40, extendPacket1 0xa40⟩,
    ⟨extendPacket1 0x60, extendPacket1 0xb00⟩,
    ⟨extendPacket1 0xf8, extendPacket1 0x6090⟩], [
    ⟨16, [
      ⟨extendPacket1 0x86, extendPacket1 0x46, extendPacket1 0xa0a⟩,
      ⟨extendPacket1 0x23, extendPacket1 0x53, extendPacket1 0x2211⟩,
      ⟨extendPacket1 0x9, extendPacket1 0x59, extendPacket1 0x2805⟩,
      ⟨extendPacket1 0xc, extendPacket1 0x74, extendPacket1 0x618⟩,
      ⟨extendPacket1 0x26, extendPacket1 0x7e, extendPacket1 0x606⟩], [
      ⟨0, 1, extendPacket1 0xdf5⟩,
      ⟨0, 2, extendPacket1 0x362⟩,
      ⟨0, 3, extendPacket1 0x40f⟩,
      ⟨0, 6, extendPacket1 0x92⟩,
      ⟨1, 2, extendPacket1 0x49d⟩,
      ⟨1, 3, extendPacket1 0xd67⟩,
      ⟨1, 4, extendPacket1 0xa0a⟩,
      ⟨1, 5, extendPacket1 0x4b7⟩,
      ⟨1, 6, extendPacket1 0x2018⟩,
      ⟨2, 3, extendPacket1 0x2775⟩,
      ⟨2, 4, extendPacket1 0xa0a⟩,
      ⟨2, 5, extendPacket1 0x2a⟩,
      ⟨2, 6, extendPacket1 0x92⟩,
      ⟨3, 5, extendPacket1 0x40f⟩,
      ⟨5, 6, extendPacket1 0x92⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xaa, extendPacket1 0x2, extendPacket1 0x8a2⟩,
      ⟨extendPacket1 0x14, extendPacket1 0x1c, extendPacket1 0x2828⟩,
      ⟨extendPacket1 0x25, extendPacket1 0x1d, extendPacket1 0x2409⟩,
      ⟨extendPacket1 0x2f, extendPacket1 0x27, extendPacket1 0x483⟩], [
      ⟨0, 1, extendPacket1 0x1097⟩,
      ⟨0, 2, extendPacket1 0x2018⟩,
      ⟨0, 3, extendPacket1 0x4019⟩,
      ⟨0, 4, extendPacket1 0x40f⟩,
      ⟨0, 5, extendPacket1 0x40f⟩,
      ⟨1, 2, extendPacket1 0xab2⟩,
      ⟨1, 3, extendPacket1 0x1d48⟩,
      ⟨1, 4, extendPacket1 0xa20⟩,
      ⟨1, 5, extendPacket1 0x92⟩,
      ⟨2, 3, extendPacket1 0x4033⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2a, extendPacket1 0xa, extendPacket1 0x1806⟩,
      ⟨extendPacket1 0x5, extendPacket1 0x2d, extendPacket1 0xc21⟩,
      ⟨extendPacket1 0x11, extendPacket1 0x31, extendPacket1 0x1441⟩,
      ⟨extendPacket1 0xa, extendPacket1 0x3a, extendPacket1 0x66⟩], [
      ⟨0, 1, extendPacket1 0x5974⟩,
      ⟨0, 2, extendPacket1 0x747⟩,
      ⟨0, 3, extendPacket1 0x5413⟩,
      ⟨0, 4, extendPacket1 0x134d⟩,
      ⟨0, 5, extendPacket1 0x140a⟩,
      ⟨1, 2, extendPacket1 0x4971⟩,
      ⟨1, 4, extendPacket1 0x362⟩,
      ⟨1, 5, extendPacket1 0xa0a⟩,
      ⟨2, 3, extendPacket1 0x4351⟩,
      ⟨3, 4, extendPacket1 0x747⟩,
      ⟨3, 5, extendPacket1 0x40f⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1e, extendPacket1 0x26, extendPacket1 0x208a⟩,
      ⟨extendPacket1 0x2c, extendPacket1 0x44, extendPacket1 0x618⟩,
      ⟨extendPacket1 0x49, extendPacket1 0x49, extendPacket1 0x2094⟩,
      ⟨extendPacket1 0x6, extendPacket1 0x4e, extendPacket1 0x606⟩], [
      ⟨0, 1, extendPacket1 0x443c⟩,
      ⟨0, 2, extendPacket1 0x2032⟩,
      ⟨0, 3, extendPacket1 0x4416⟩,
      ⟨0, 6, extendPacket1 0x92⟩,
      ⟨1, 2, extendPacket1 0x47cc⟩,
      ⟨1, 3, extendPacket1 0x40f⟩,
      ⟨1, 5, extendPacket1 0x92⟩,
      ⟨1, 6, extendPacket1 0x208a⟩,
      ⟨2, 3, extendPacket1 0x6746⟩,
      ⟨2, 5, extendPacket1 0x2018⟩,
      ⟨2, 6, extendPacket1 0x2018⟩,
      ⟨3, 6, extendPacket1 0x92⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x91, extendPacket1 0x39, extendPacket1 0x4141⟩,
      ⟨extendPacket1 0x1d, extendPacket1 0x45, extendPacket1 0x40a1⟩,
      ⟨extendPacket1 0x12, extendPacket1 0x52, extendPacket1 0x660⟩,
      ⟨extendPacket1 0x18, extendPacket1 0x68, extendPacket1 0x780⟩], [
      ⟨0, 1, extendPacket1 0x501c⟩,
      ⟨0, 2, extendPacket1 0x4033⟩,
      ⟨0, 3, extendPacket1 0x4019⟩,
      ⟨0, 4, extendPacket1 0x4351⟩,
      ⟨0, 5, extendPacket1 0x4351⟩,
      ⟨0, 6, extendPacket1 0x408b⟩,
      ⟨1, 2, extendPacket1 0x40a1⟩,
      ⟨1, 3, extendPacket1 0x1498⟩,
      ⟨1, 4, extendPacket1 0x76d⟩,
      ⟨1, 5, extendPacket1 0x49d⟩,
      ⟨3, 4, extendPacket1 0x348⟩,
      ⟨4, 5, extendPacket1 0x348⟩,
      ⟨4, 6, extendPacket1 0x348⟩,
      ⟨5, 6, extendPacket1 0x348⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1b, extendPacket1 0xb, extendPacket1 0x483⟩,
      ⟨extendPacket1 0xf, extendPacket1 0x17, extendPacket1 0x483⟩], [
      ⟨0, 1, extendPacket1 0x1420⟩,
      ⟨0, 2, extendPacket1 0x425⟩,
      ⟨0, 3, extendPacket1 0x4019⟩,
      ⟨0, 4, extendPacket1 0x40f⟩,
      ⟨1, 2, extendPacket1 0x92⟩,
      ⟨1, 3, extendPacket1 0x14b2⟩,
      ⟨1, 4, extendPacket1 0x92⟩,
      ⟨2, 3, extendPacket1 0x4033⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x3, extendPacket1 0x63, extendPacket1 0x3003⟩,
      ⟨extendPacket1 0x4f, extendPacket1 0x7, extendPacket1 0x3003⟩], [
      ⟨0, 2, extendPacket1 0x1005⟩,
      ⟨0, 5, extendPacket1 0x1005⟩,
      ⟨0, 6, extendPacket1 0x1005⟩,
      ⟨1, 2, extendPacket1 0x92⟩,
      ⟨1, 5, extendPacket1 0x2a⟩,
      ⟨1, 6, extendPacket1 0x2a⟩,
      ⟨2, 5, extendPacket1 0x2032⟩,
      ⟨2, 6, extendPacket1 0x20a0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4596


namespace Levine.ChartWalshPrice.SignedPivot4_4596

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 4596 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4596 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4596


namespace Levine.ChartWalshPrice.SignedPivot4_4596

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 4596 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4596


namespace Levine.ChartWalshPrice.SignedPivot4_4596

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4596
