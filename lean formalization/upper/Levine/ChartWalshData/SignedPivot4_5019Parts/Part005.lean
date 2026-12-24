import Levine.ChartWalshData.SignedPivot4_5019Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_5019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 5019 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5019 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5019


namespace Levine.ChartWalshPrice.SignedPivot4_5019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 5019 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5019


namespace Levine.ChartWalshPrice.SignedPivot4_5019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5019


namespace Levine.ChartWalshPrice.SignedPivot4_5019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0xb1], 7, ![
    ⟨extendPacket1 0x42, extendPacket1 0x6002⟩,
    ⟨extendPacket1 0x34, extendPacket1 0x7928⟩,
    ⟨extendPacket1 0x8, extendPacket1 0x7f80⟩,
    ⟨extendPacket1 0xf1, extendPacket1 0x2801⟩,
    ⟨extendPacket1 0xd0, extendPacket1 0x7c10⟩,
    ⟨extendPacket1 0xa0, extendPacket1 0x7b24⟩,
    ⟨extendPacket1 0xe0, extendPacket1 0x7d40⟩], [
    ⟨16, [
      ⟨extendPacket1 0xb3, extendPacket1 0x9, extendPacket1 0x4803⟩,
      ⟨extendPacket1 0x15, extendPacket1 0x1a, extendPacket1 0x2828⟩,
      ⟨extendPacket1 0x1d, extendPacket1 0x1e, extendPacket1 0x5028⟩,
      ⟨extendPacket1 0x13, extendPacket1 0x29, extendPacket1 0x3003⟩], [
      ⟨0, 1, extendPacket1 0x70f1⟩,
      ⟨0, 2, extendPacket1 0x6001⟩,
      ⟨0, 3, extendPacket1 0x68dc⟩,
      ⟨0, 4, extendPacket1 0x6001⟩,
      ⟨0, 5, extendPacket1 0x20f3⟩,
      ⟨1, 2, extendPacket1 0x302f⟩,
      ⟨1, 3, extendPacket1 0x68f0⟩,
      ⟨1, 4, extendPacket1 0x1801⟩,
      ⟨1, 5, extendPacket1 0x1801⟩,
      ⟨3, 5, extendPacket1 0x8f1⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x40, extendPacket1 0x60, extendPacket1 0x660⟩,
      ⟨extendPacket1 0x2, extendPacket1 0x61, extendPacket1 0x2222⟩,
      ⟨extendPacket1 0x17, extendPacket1 0x7b, extendPacket1 0x4b⟩,
      ⟨extendPacket1 0x1f, extendPacket1 0x7f, extendPacket1 0x2409⟩], [
      ⟨0, 1, extendPacket1 0x20f3⟩,
      ⟨0, 2, extendPacket1 0x348⟩,
      ⟨0, 3, extendPacket1 0x40de⟩,
      ⟨0, 4, extendPacket1 0x240f⟩,
      ⟨0, 6, extendPacket1 0x1cc⟩,
      ⟨1, 2, extendPacket1 0x240f⟩,
      ⟨1, 3, extendPacket1 0x6910⟩,
      ⟨1, 4, extendPacket1 0xdc1⟩,
      ⟨1, 6, extendPacket1 0x4d0⟩,
      ⟨2, 3, extendPacket1 0xc0d⟩,
      ⟨2, 4, extendPacket1 0xc0d⟩,
      ⟨3, 6, extendPacket1 0x1cc⟩,
      ⟨4, 6, extendPacket1 0x1cc⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x8, extendPacket1 0x4, extendPacket1 0x780⟩,
      ⟨extendPacket1 0x3c, extendPacket1 0x6, extendPacket1 0x2a8⟩,
      ⟨extendPacket1 0xe4, extendPacket1 0x12, extendPacket1 0x528⟩], [
      ⟨1, 2, extendPacket1 0xbb9⟩,
      ⟨1, 4, extendPacket1 0xded⟩,
      ⟨2, 4, extendPacket1 0xc0d⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x21, extendPacket1 0x18, extendPacket1 0x4411⟩,
      ⟨extendPacket1 0x1b, extendPacket1 0x2d, extendPacket1 0x483⟩,
      ⟨extendPacket1 0xe, extendPacket1 0x37, extendPacket1 0x4092⟩], [
      ⟨0, 1, extendPacket1 0x4112⟩,
      ⟨0, 2, extendPacket1 0x651d⟩,
      ⟨0, 3, extendPacket1 0x20df⟩,
      ⟨0, 4, extendPacket1 0x20df⟩,
      ⟨0, 5, extendPacket1 0x6001⟩,
      ⟨1, 2, extendPacket1 0x2cd2⟩,
      ⟨1, 3, extendPacket1 0x68f0⟩,
      ⟨1, 4, extendPacket1 0x2cd2⟩,
      ⟨1, 5, extendPacket1 0x2802⟩,
      ⟨2, 3, extendPacket1 0x8dd⟩,
      ⟨2, 4, extendPacket1 0x4d0⟩,
      ⟨3, 4, extendPacket1 0x8dd⟩,
      ⟨3, 5, extendPacket1 0x8f1⟩,
      ⟨4, 5, extendPacket1 0x4d0⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x6, extendPacket1 0x33, extendPacket1 0x1e00⟩,
      ⟨extendPacket1 0x11, extendPacket1 0x48, extendPacket1 0x1441⟩,
      ⟨extendPacket1 0x19, extendPacket1 0x4c, extendPacket1 0xa41⟩], [
      ⟨0, 1, extendPacket1 0x1801⟩,
      ⟨0, 2, extendPacket1 0x654⟩,
      ⟨1, 2, extendPacket1 0xa75⟩,
      ⟨1, 3, extendPacket1 0x1110⟩,
      ⟨1, 4, extendPacket1 0x15c0⟩,
      ⟨1, 5, extendPacket1 0x1801⟩,
      ⟨1, 6, extendPacket1 0x1801⟩,
      ⟨2, 3, extendPacket1 0xf45⟩,
      ⟨2, 4, extendPacket1 0xf45⟩,
      ⟨2, 5, extendPacket1 0x678⟩,
      ⟨2, 6, extendPacket1 0x654⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x4c, extendPacket1 0x36, extendPacket1 0x198⟩,
      ⟨extendPacket1 0xc, extendPacket1 0x56, extendPacket1 0x198⟩], [
      ⟨1, 2, extendPacket1 0xf45⟩,
      ⟨1, 4, extendPacket1 0xdc1⟩,
      ⟨1, 5, extendPacket1 0x348⟩,
      ⟨1, 6, extendPacket1 0x2c⟩,
      ⟨2, 4, extendPacket1 0xc0d⟩,
      ⟨2, 5, extendPacket1 0x4d0⟩,
      ⟨2, 6, extendPacket1 0x798⟩,
      ⟨4, 5, extendPacket1 0x4d0⟩,
      ⟨4, 6, extendPacket1 0x51c⟩,
      ⟨5, 6, extendPacket1 0x2a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x4, extendPacket1 0x52, extendPacket1 0x1860⟩,
      ⟨extendPacket1 0xa, extendPacket1 0x65, extendPacket1 0x1860⟩], [
      ⟨0, 1, extendPacket1 0x19e1⟩,
      ⟨0, 6, extendPacket1 0x1cc⟩,
      ⟨1, 2, extendPacket1 0x1d31⟩,
      ⟨1, 4, extendPacket1 0x19e1⟩,
      ⟨1, 5, extendPacket1 0x19e1⟩,
      ⟨1, 6, extendPacket1 0x4d0⟩,
      ⟨2, 6, extendPacket1 0x348⟩,
      ⟨4, 6, extendPacket1 0x1cc⟩,
      ⟨5, 6, extendPacket1 0x348⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5019
