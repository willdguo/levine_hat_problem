import Levine.ChartWalshData.SignedPivot4_3903Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_3903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3903 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3903 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3903


namespace Levine.ChartWalshPrice.SignedPivot4_3903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 3903 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3903


namespace Levine.ChartWalshPrice.SignedPivot4_3903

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

end Levine.ChartWalshPrice.SignedPivot4_3903


namespace Levine.ChartWalshPrice.SignedPivot4_3903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x72, 0x6d], 6, ![
    ⟨extendPacket1 0xd1, extendPacket1 0x4a41⟩,
    ⟨extendPacket1 0x34, extendPacket1 0x7808⟩,
    ⟨extendPacket1 0x2a, extendPacket1 0x1982⟩,
    ⟨extendPacket1 0x58, extendPacket1 0x7990⟩,
    ⟨extendPacket1 0x60, extendPacket1 0x660⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x1904⟩], [
    ⟨16, [
      ⟨extendPacket1 0x1e, extendPacket1 0x6, extendPacket1 0x208a⟩,
      ⟨extendPacket1 0x6c, extendPacket1 0xa, extendPacket1 0x198⟩,
      ⟨extendPacket1 0xb4, extendPacket1 0x22, extendPacket1 0x210c⟩,
      ⟨extendPacket1 0xc6, extendPacket1 0x2e, extendPacket1 0x1e⟩], [
      ⟨1, 2, extendPacket1 0x2911⟩,
      ⟨1, 5, extendPacket1 0x2911⟩,
      ⟨2, 3, extendPacket1 0x92⟩,
      ⟨2, 5, extendPacket1 0x81f⟩,
      ⟨3, 5, extendPacket1 0x116⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x2a, extendPacket1 0x4, extendPacket1 0x1980⟩,
      ⟨extendPacket1 0x46, extendPacket1 0xe, extendPacket1 0x1818⟩,
      ⟨extendPacket1 0xc, extendPacket1 0x1a, extendPacket1 0x78⟩,
      ⟨extendPacket1 0x12, extendPacket1 0x1c, extendPacket1 0x2222⟩,
      ⟨extendPacket1 0xd8, extendPacket1 0x28, extendPacket1 0x2094⟩,
      ⟨extendPacket1 0x9, extendPacket1 0x29, extendPacket1 0x55⟩,
      ⟨extendPacket1 0xfb, extendPacket1 0x5, extendPacket1 0x303⟩], [
      ⟨0, 2, extendPacket1 0xf3⟩,
      ⟨0, 3, extendPacket1 0x2b3⟩,
      ⟨0, 4, extendPacket1 0x240⟩,
      ⟨0, 5, extendPacket1 0x177⟩,
      ⟨1, 2, extendPacket1 0x2018⟩,
      ⟨1, 3, extendPacket1 0x1801⟩,
      ⟨1, 4, extendPacket1 0x2079⟩,
      ⟨2, 3, extendPacket1 0x92⟩,
      ⟨2, 4, extendPacket1 0xf3⟩,
      ⟨3, 4, extendPacket1 0x92⟩,
      ⟨3, 5, extendPacket1 0x208a⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x34, extendPacket1 0x2, extendPacket1 0x7800⟩,
      ⟨extendPacket1 0x60, extendPacket1 0x10, extendPacket1 0x660⟩,
      ⟨extendPacket1 0x1b, extendPacket1 0x35, extendPacket1 0x4c80⟩,
      ⟨extendPacket1 0xe5, extendPacket1 0x3, extendPacket1 0x3048⟩,
      ⟨extendPacket1 0x54, extendPacket1 0x12, extendPacket1 0x2828⟩,
      ⟨extendPacket1 0x38, extendPacket1 0x18, extendPacket1 0x2a80⟩], [
      ⟨0, 1, extendPacket1 0x681e⟩,
      ⟨0, 2, extendPacket1 0x1860⟩,
      ⟨0, 3, extendPacket1 0xaac⟩,
      ⟨0, 4, extendPacket1 0x4458⟩,
      ⟨0, 5, extendPacket1 0x4078⟩,
      ⟨1, 2, extendPacket1 0x4910⟩,
      ⟨1, 3, extendPacket1 0x2807⟩,
      ⟨1, 4, extendPacket1 0x87e⟩,
      ⟨1, 5, extendPacket1 0x2911⟩,
      ⟨2, 3, extendPacket1 0x88d⟩,
      ⟨2, 4, extendPacket1 0x441⟩,
      ⟨3, 5, extendPacket1 0x208a⟩,
      ⟨4, 5, extendPacket1 0x441⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0xb1, extendPacket1 0x11, extendPacket1 0xc21⟩,
      ⟨extendPacket1 0x5, extendPacket1 0x33, extendPacket1 0x528⟩,
      ⟨extendPacket1 0x58, extendPacket1 0x8, extendPacket1 0x7800⟩,
      ⟨extendPacket1 0x89, extendPacket1 0x9, extendPacket1 0x2211⟩,
      ⟨extendPacket1 0xbd, extendPacket1 0xb, extendPacket1 0x4209⟩,
      ⟨extendPacket1 0xe9, extendPacket1 0x19, extendPacket1 0x1111⟩], [
      ⟨0, 1, extendPacket1 0x7a21⟩,
      ⟨0, 2, extendPacket1 0x4894⟩,
      ⟨0, 3, extendPacket1 0x88d⟩,
      ⟨1, 2, extendPacket1 0x4894⟩,
      ⟨1, 3, extendPacket1 0x88d⟩,
      ⟨1, 4, extendPacket1 0x143e⟩,
      ⟨1, 5, extendPacket1 0x909⟩,
      ⟨2, 3, extendPacket1 0x909⟩,
      ⟨2, 4, extendPacket1 0x88d⟩,
      ⟨2, 5, extendPacket1 0x909⟩,
      ⟨3, 4, extendPacket1 0x92⟩,
      ⟨4, 5, extendPacket1 0x420⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0xa3, extendPacket1 0xd, extendPacket1 0x2211⟩,
      ⟨extendPacket1 0x97, extendPacket1 0xf, extendPacket1 0x4209⟩,
      ⟨extendPacket1 0x85, extendPacket1 0x13, extendPacket1 0x2409⟩,
      ⟨extendPacket1 0xdd, extendPacket1 0x1b, extendPacket1 0x4411⟩], [
      ⟨0, 1, extendPacket1 0x221⟩,
      ⟨0, 3, extendPacket1 0x61⟩,
      ⟨0, 4, extendPacket1 0x4806⟩,
      ⟨1, 2, extendPacket1 0x4019⟩,
      ⟨1, 3, extendPacket1 0x2018⟩,
      ⟨1, 4, extendPacket1 0x2018⟩,
      ⟨2, 3, extendPacket1 0x2018⟩,
      ⟨2, 4, extendPacket1 0x88d⟩,
      ⟨3, 4, extendPacket1 0x4d3⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x17, extendPacket1 0x2f, extendPacket1 0x4b⟩,
      ⟨extendPacket1 0xcf, extendPacket1 0x7, extendPacket1 0x4b⟩], [
      ⟨0, 3, extendPacket1 0x61⟩,
      ⟨0, 5, extendPacket1 0x61⟩,
      ⟨1, 2, extendPacket1 0x2895⟩,
      ⟨1, 3, extendPacket1 0x88d⟩,
      ⟨1, 5, extendPacket1 0x2018⟩,
      ⟨2, 3, extendPacket1 0x2807⟩,
      ⟨2, 5, extendPacket1 0x92⟩,
      ⟨3, 5, extendPacket1 0x208a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3903
