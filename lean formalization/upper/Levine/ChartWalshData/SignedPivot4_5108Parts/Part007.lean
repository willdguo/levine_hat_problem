import Levine.ChartWalshData.SignedPivot4_5108Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_5108

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 5108 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5108


namespace Levine.ChartWalshPrice.SignedPivot4_5108

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5108


namespace Levine.ChartWalshPrice.SignedPivot4_5108

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket4 0xb1, extendPacket4 0x3401⟩,
    ⟨extendPacket4 0xc2, extendPacket4 0xc22⟩,
    ⟨extendPacket4 0xd4, extendPacket4 0x1228⟩,
    ⟨extendPacket4 0xe8, extendPacket4 0x1480⟩,
    ⟨extendPacket4 0x80, extendPacket4 0x6004⟩,
    ⟨extendPacket4 0x90, extendPacket4 0x6010⟩,
    ⟨extendPacket4 0x40, extendPacket4 0xa40⟩,
    ⟨extendPacket4 0xe0, extendPacket4 0x6b00⟩], [
    ⟨16, [
      ⟨extendPacket4 0x49, extendPacket4 0x39, extendPacket4 0x2094⟩,
      ⟨extendPacket4 0x56, extendPacket4 0x46, extendPacket4 0x140a⟩,
      ⟨extendPacket4 0x9, extendPacket4 0x79, extendPacket4 0x55⟩,
      ⟨extendPacket4 0x1f, extendPacket4 0x7f, extendPacket4 0x4c8⟩,
      ⟨extendPacket4 0x13, extendPacket4 0x93, extendPacket4 0x3003⟩], [
      ⟨0, 1, extendPacket4 0x351f⟩,
      ⟨0, 2, extendPacket4 0x140a⟩,
      ⟨0, 3, extendPacket4 0x2115⟩,
      ⟨0, 4, extendPacket4 0x140a⟩,
      ⟨0, 5, extendPacket4 0x6001⟩,
      ⟨0, 6, extendPacket4 0x1089⟩,
      ⟨0, 7, extendPacket4 0x740b⟩,
      ⟨1, 2, extendPacket4 0x1a83⟩,
      ⟨1, 3, extendPacket4 0x4a9⟩,
      ⟨1, 4, extendPacket4 0x2a⟩,
      ⟨1, 5, extendPacket4 0x4a9⟩,
      ⟨1, 6, extendPacket4 0x7cb⟩,
      ⟨1, 7, extendPacket4 0x483⟩,
      ⟨2, 3, extendPacket4 0x4a9⟩,
      ⟨2, 4, extendPacket4 0x2a⟩,
      ⟨2, 5, extendPacket4 0x2a⟩,
      ⟨2, 6, extendPacket4 0x942⟩,
      ⟨3, 6, extendPacket4 0x483⟩,
      ⟨4, 6, extendPacket4 0x2115⟩,
      ⟨5, 6, extendPacket4 0x2115⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1d, extendPacket4 0x2d, extendPacket4 0x2a8⟩,
      ⟨extendPacket4 0xe7, extendPacket4 0x47, extendPacket4 0x4b⟩,
      ⟨extendPacket4 0x19, extendPacket4 0x49, extendPacket4 0x20c1⟩,
      ⟨extendPacket4 0x2, extendPacket4 0x52, extendPacket4 0x2222⟩], [
      ⟨0, 1, extendPacket4 0x213f⟩,
      ⟨0, 2, extendPacket4 0x483⟩,
      ⟨0, 3, extendPacket4 0x2115⟩,
      ⟨0, 4, extendPacket4 0x6482⟩,
      ⟨0, 7, extendPacket4 0x425c⟩,
      ⟨1, 2, extendPacket4 0x2a⟩,
      ⟨1, 4, extendPacket4 0x483⟩,
      ⟨1, 5, extendPacket4 0x4a9⟩,
      ⟨1, 6, extendPacket4 0x7e1⟩,
      ⟨2, 3, extendPacket4 0x4a9⟩,
      ⟨2, 4, extendPacket4 0x362⟩,
      ⟨2, 5, extendPacket4 0x348⟩,
      ⟨2, 6, extendPacket4 0x348⟩,
      ⟨3, 5, extendPacket4 0x483⟩,
      ⟨3, 6, extendPacket4 0x7cb⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x16, extendPacket4 0x6, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0x2a, extendPacket4 0xa, extendPacket4 0x8a2⟩,
      ⟨extendPacket4 0x3c, extendPacket4 0xc, extendPacket4 0x2a8⟩], [
      ⟨1, 2, extendPacket4 0x1e2a⟩,
      ⟨1, 3, extendPacket4 0x19cb⟩,
      ⟨2, 3, extendPacket4 0x7cb⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1b, extendPacket4 0x1b, extendPacket4 0x4422⟩,
      ⟨extendPacket4 0x21, extendPacket4 0x21, extendPacket4 0x4411⟩,
      ⟨extendPacket4 0xb, extendPacket4 0x2b, extendPacket4 0x33⟩], [
      ⟨0, 1, extendPacket4 0x1089⟩,
      ⟨0, 3, extendPacket4 0x2115⟩,
      ⟨0, 4, extendPacket4 0x6482⟩,
      ⟨0, 5, extendPacket4 0x6482⟩,
      ⟨1, 3, extendPacket4 0x1420⟩,
      ⟨1, 4, extendPacket4 0x602b⟩,
      ⟨1, 5, extendPacket4 0x213f⟩,
      ⟨2, 3, extendPacket4 0x362⟩,
      ⟨3, 4, extendPacket4 0x6001⟩,
      ⟨3, 5, extendPacket4 0x2115⟩,
      ⟨3, 7, extendPacket4 0x225d⟩,
      ⟨4, 5, extendPacket4 0x6001⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x6, extendPacket4 0x36, extendPacket4 0x1e00⟩,
      ⟨extendPacket4 0x82, extendPacket4 0x42, extendPacket4 0x660⟩,
      ⟨extendPacket4 0x94, extendPacket4 0x44, extendPacket4 0x1860⟩], [
      ⟨0, 4, extendPacket4 0x140a⟩,
      ⟨0, 5, extendPacket4 0x140a⟩,
      ⟨0, 6, extendPacket4 0x140a⟩,
      ⟨1, 2, extendPacket4 0x1420⟩,
      ⟨1, 4, extendPacket4 0x968⟩,
      ⟨1, 5, extendPacket4 0x968⟩,
      ⟨1, 6, extendPacket4 0x968⟩,
      ⟨2, 4, extendPacket4 0x362⟩,
      ⟨2, 5, extendPacket4 0x362⟩,
      ⟨2, 6, extendPacket4 0x362⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x31, extendPacket4 0x11, extendPacket4 0x5005⟩,
      ⟨extendPacket4 0xd, extendPacket4 0x1d, extendPacket4 0x5005⟩], [
      ⟨0, 1, extendPacket4 0x1420⟩,
      ⟨0, 2, extendPacket4 0x10a3⟩,
      ⟨0, 3, extendPacket4 0x351f⟩,
      ⟨1, 3, extendPacket4 0x1420⟩,
      ⟨2, 3, extendPacket4 0x362⟩,
      ⟨2, 4, extendPacket4 0x4114⟩,
      ⟨3, 4, extendPacket4 0x4114⟩,
      ⟨3, 7, extendPacket4 0x225d⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xf, extendPacket4 0x4f, extendPacket4 0x3048⟩,
      ⟨extendPacket4 0x14, extendPacket4 0x54, extendPacket4 0x3048⟩], [
      ⟨0, 1, extendPacket4 0x25bc⟩,
      ⟨0, 2, extendPacket4 0x2a⟩,
      ⟨0, 3, extendPacket4 0x140a⟩,
      ⟨0, 4, extendPacket4 0x7088⟩,
      ⟨0, 6, extendPacket4 0x348⟩,
      ⟨0, 7, extendPacket4 0x425c⟩,
      ⟨1, 2, extendPacket4 0x348⟩,
      ⟨1, 3, extendPacket4 0x1420⟩,
      ⟨1, 6, extendPacket4 0x348⟩,
      ⟨2, 3, extendPacket4 0x2a⟩,
      ⟨2, 4, extendPacket4 0x348⟩,
      ⟨3, 6, extendPacket4 0x348⟩,
      ⟨3, 7, extendPacket4 0x225d⟩,
      ⟨4, 6, extendPacket4 0x348⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x12, extendPacket4 0x62, extendPacket4 0x6060⟩,
      ⟨extendPacket4 0x4, extendPacket4 0x64, extendPacket4 0x6060⟩], [
      ⟨1, 2, extendPacket4 0xa20⟩,
      ⟨1, 4, extendPacket4 0x6001⟩,
      ⟨1, 6, extendPacket4 0x348⟩,
      ⟨2, 4, extendPacket4 0x6001⟩,
      ⟨2, 6, extendPacket4 0x942⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5108


namespace Levine.ChartWalshPrice.SignedPivot4_5108

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 5108 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5108 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5108
