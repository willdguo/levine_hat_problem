import Levine.ChartWalshData.SignedPivot4_5089Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_5089

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 5089 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5089 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5089


namespace Levine.ChartWalshPrice.SignedPivot4_5089

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 5089 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5089


namespace Levine.ChartWalshPrice.SignedPivot4_5089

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

end Levine.ChartWalshPrice.SignedPivot4_5089


namespace Levine.ChartWalshPrice.SignedPivot4_5089

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [0x1f], 7, ![
    ⟨extendPacket4 0xd1, extendPacket4 0x4b01⟩,
    ⟨extendPacket4 0x2a, extendPacket4 0x18a2⟩,
    ⟨extendPacket4 0x34, extendPacket4 0x7928⟩,
    ⟨extendPacket4 0x60, extendPacket4 0xb04⟩,
    ⟨extendPacket4 0xf8, extendPacket4 0x6090⟩,
    ⟨extendPacket4 0x40, extendPacket4 0xa40⟩,
    ⟨extendPacket4 0x80, extendPacket4 0x1400⟩], [
    ⟨16, [
      ⟨extendPacket4 0x49, extendPacket4 0x19, extendPacket4 0x2094⟩,
      ⟨extendPacket4 0x91, extendPacket4 0x21, extendPacket4 0x4141⟩,
      ⟨extendPacket4 0x14, extendPacket4 0x2c, extendPacket4 0x6060⟩,
      ⟨extendPacket4 0x8c, extendPacket4 0x34, extendPacket4 0x1e0⟩,
      ⟨extendPacket4 0x9, extendPacket4 0x39, extendPacket4 0x55⟩], [
      ⟨0, 1, extendPacket4 0xb8⟩,
      ⟨0, 2, extendPacket4 0x6126⟩,
      ⟨0, 3, extendPacket4 0x4019⟩,
      ⟨0, 4, extendPacket4 0x10d⟩,
      ⟨1, 3, extendPacket4 0xb8⟩,
      ⟨2, 4, extendPacket4 0x20a0⟩,
      ⟨2, 5, extendPacket4 0x2115⟩,
      ⟨3, 5, extendPacket4 0x10d⟩,
      ⟨4, 5, extendPacket4 0x92⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x86, extendPacket4 0x1e, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0x17, extendPacket4 0x3f, extendPacket4 0x303⟩,
      ⟨extendPacket4 0xaa, extendPacket4 0x42, extendPacket4 0x8a2⟩,
      ⟨extendPacket4 0x1b, extendPacket4 0x4b, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x5, extendPacket4 0x4d, extendPacket4 0x528⟩], [
      ⟨0, 1, extendPacket4 0x3f0⟩,
      ⟨0, 2, extendPacket4 0x84f⟩,
      ⟨0, 4, extendPacket4 0x10d⟩,
      ⟨0, 5, extendPacket4 0xb07⟩,
      ⟨0, 6, extendPacket4 0x10d⟩,
      ⟨1, 2, extendPacket4 0x152d⟩,
      ⟨1, 3, extendPacket4 0x9fa⟩,
      ⟨1, 4, extendPacket4 0x865⟩,
      ⟨1, 5, extendPacket4 0xa0a⟩,
      ⟨1, 6, extendPacket4 0x1c45⟩,
      ⟨2, 4, extendPacket4 0x2a⟩,
      ⟨2, 6, extendPacket4 0x140a⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x11, extendPacket4 0x61, extendPacket4 0x4141⟩,
      ⟨extendPacket4 0xf, extendPacket4 0x67, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0xa0, extendPacket4 0x68, extendPacket4 0x1144⟩,
      ⟨extendPacket4 0x8a, extendPacket4 0x6a, extendPacket4 0x66⟩,
      ⟨extendPacket4 0x12, extendPacket4 0x72, extendPacket4 0x6060⟩], [
      ⟨0, 1, extendPacket4 0x5e8b⟩,
      ⟨0, 2, extendPacket4 0x2857⟩,
      ⟨0, 3, extendPacket4 0x942⟩,
      ⟨0, 4, extendPacket4 0x42ce⟩,
      ⟨0, 5, extendPacket4 0x942⟩,
      ⟨1, 2, extendPacket4 0x1cd7⟩,
      ⟨1, 3, extendPacket4 0x1c6f⟩,
      ⟨1, 5, extendPacket4 0xa20⟩,
      ⟨2, 4, extendPacket4 0x20a0⟩,
      ⟨2, 5, extendPacket4 0x127⟩,
      ⟨4, 5, extendPacket4 0x245⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xd1, extendPacket4 0x1, extendPacket4 0x4b00⟩,
      ⟨extendPacket4 0x1e, extendPacket4 0x6, extendPacket4 0x410a⟩,
      ⟨extendPacket4 0x85, extendPacket4 0xd, extendPacket4 0x909⟩,
      ⟨extendPacket4 0x3, extendPacket4 0x13, extendPacket4 0x303⟩], [
      ⟨0, 1, extendPacket4 0x4a13⟩,
      ⟨0, 2, extendPacket4 0x4019⟩,
      ⟨0, 3, extendPacket4 0x495b⟩,
      ⟨0, 4, extendPacket4 0xb07⟩,
      ⟨1, 2, extendPacket4 0x84f⟩,
      ⟨1, 4, extendPacket4 0x84f⟩,
      ⟨2, 3, extendPacket4 0x4019⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2a, extendPacket4 0x2, extendPacket4 0x8a2⟩,
      ⟨extendPacket4 0x1d, extendPacket4 0x15, extendPacket4 0x1089⟩,
      ⟨extendPacket4 0x8f, extendPacket4 0x27, extendPacket4 0x4b⟩,
      ⟨extendPacket4 0xa, extendPacket4 0x2a, extendPacket4 0x1860⟩], [
      ⟨0, 1, extendPacket4 0x16f7⟩,
      ⟨0, 2, extendPacket4 0xa20⟩,
      ⟨0, 3, extendPacket4 0xa0a⟩,
      ⟨0, 4, extendPacket4 0x84f⟩,
      ⟨0, 5, extendPacket4 0x245⟩,
      ⟨1, 2, extendPacket4 0x3ccf⟩,
      ⟨1, 3, extendPacket4 0x1420⟩,
      ⟨1, 4, extendPacket4 0x3ce5⟩,
      ⟨1, 5, extendPacket4 0x1e2a⟩,
      ⟨2, 4, extendPacket4 0x2a⟩,
      ⟨2, 5, extendPacket4 0x348⟩,
      ⟨3, 5, extendPacket4 0x348⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x31, extendPacket4 0x49, extendPacket4 0x5005⟩,
      ⟨extendPacket4 0x83, extendPacket4 0x53, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x18, extendPacket4 0x58, extendPacket4 0x5500⟩,
      ⟨extendPacket4 0x6, extendPacket4 0x5e, extendPacket4 0x606⟩], [
      ⟨0, 1, extendPacket4 0x15bf⟩,
      ⟨0, 2, extendPacket4 0x362⟩,
      ⟨0, 3, extendPacket4 0x245⟩,
      ⟨0, 4, extendPacket4 0x49c9⟩,
      ⟨1, 2, extendPacket4 0x1507⟩,
      ⟨1, 3, extendPacket4 0x127⟩,
      ⟨1, 4, extendPacket4 0x1c45⟩,
      ⟨1, 6, extendPacket4 0x1420⟩,
      ⟨2, 3, extendPacket4 0x127⟩,
      ⟨2, 6, extendPacket4 0x1420⟩,
      ⟨3, 4, extendPacket4 0x10d⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0xc, extendPacket4 0x74, extendPacket4 0x348⟩,
      ⟨extendPacket4 0x89, extendPacket4 0x79, extendPacket4 0x20c1⟩,
      ⟨extendPacket4 0xfb, extendPacket4 0x3, extendPacket4 0x1221⟩,
      ⟨extendPacket4 0x34, extendPacket4 0x4, extendPacket4 0x5028⟩,
      ⟨extendPacket4 0x4a, extendPacket4 0xa, extendPacket4 0x186⟩,
      ⟨extendPacket4 0x7e, extendPacket4 0xe, extendPacket4 0x6006⟩], [
      ⟨0, 1, extendPacket4 0x5481⟩,
      ⟨0, 2, extendPacket4 0x2032⟩,
      ⟨0, 3, extendPacket4 0x4a13⟩,
      ⟨0, 4, extendPacket4 0xb07⟩,
      ⟨0, 5, extendPacket4 0x84f⟩,
      ⟨0, 6, extendPacket4 0xb07⟩,
      ⟨1, 2, extendPacket4 0x14b2⟩,
      ⟨1, 3, extendPacket4 0x968⟩,
      ⟨1, 4, extendPacket4 0x28c5⟩,
      ⟨1, 5, extendPacket4 0xa98⟩,
      ⟨1, 6, extendPacket4 0x8dd⟩,
      ⟨2, 3, extendPacket4 0x127⟩,
      ⟨2, 4, extendPacket4 0x208a⟩,
      ⟨2, 5, extendPacket4 0x225d⟩,
      ⟨2, 6, extendPacket4 0x2018⟩,
      ⟨3, 5, extendPacket4 0x348⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0xe5, extendPacket4 0x5, extendPacket4 0x1221⟩,
      ⟨extendPacket4 0x54, extendPacket4 0xc, extendPacket4 0x5028⟩,
      ⟨extendPacket4 0xaf, extendPacket4 0xf, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0x29, extendPacket4 0x11, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0x37, extendPacket4 0x17, extendPacket4 0x4803⟩], [
      ⟨0, 1, extendPacket4 0x5de9⟩,
      ⟨0, 2, extendPacket4 0xa0a⟩,
      ⟨0, 4, extendPacket4 0x4a81⟩,
      ⟨1, 2, extendPacket4 0x10d⟩,
      ⟨1, 3, extendPacket4 0x14b2⟩,
      ⟨1, 4, extendPacket4 0x28ef⟩,
      ⟨2, 3, extendPacket4 0x6001⟩,
      ⟨2, 4, extendPacket4 0x20a0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5089
