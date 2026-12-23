import Levine.ChartWalshData.SignedPivot4_5586Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_5586

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 5586 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5586 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5586


namespace Levine.ChartWalshPrice.SignedPivot4_5586

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 5586 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5586


namespace Levine.ChartWalshPrice.SignedPivot4_5586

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

end Levine.ChartWalshPrice.SignedPivot4_5586


namespace Levine.ChartWalshPrice.SignedPivot4_5586

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket1 0xb1, extendPacket1 0x41⟩,
    ⟨extendPacket1 0xc2, extendPacket1 0x3802⟩,
    ⟨extendPacket1 0x94, extendPacket1 0x2c08⟩,
    ⟨extendPacket1 0xe8, extendPacket1 0x2080⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x5464⟩,
    ⟨extendPacket1 0x90, extendPacket1 0x5470⟩,
    ⟨extendPacket1 0x40, extendPacket1 0xa00⟩,
    ⟨extendPacket1 0xa0, extendPacket1 0x5500⟩], [
    ⟨16, [
      ⟨extendPacket1 0xa1, extendPacket1 0x31, extendPacket1 0x55⟩,
      ⟨extendPacket1 0x46, extendPacket1 0x36, extendPacket1 0x1e⟩,
      ⟨extendPacket1 0x2, extendPacket1 0x52, extendPacket1 0x66⟩,
      ⟨extendPacket1 0xe5, extendPacket1 0x55, extendPacket1 0x2d⟩], [
      ⟨0, 2, extendPacket1 0x549⟩,
      ⟨0, 4, extendPacket1 0x528⟩,
      ⟨0, 5, extendPacket1 0x55⟩,
      ⟨0, 6, extendPacket1 0x55⟩,
      ⟨1, 2, extendPacket1 0x140a⟩,
      ⟨1, 4, extendPacket1 0x549⟩,
      ⟨1, 5, extendPacket1 0xa3e⟩,
      ⟨1, 6, extendPacket1 0x208a⟩,
      ⟨2, 4, extendPacket1 0x1143⟩,
      ⟨2, 5, extendPacket1 0xa3e⟩,
      ⟨2, 6, extendPacket1 0x208a⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x59, extendPacket1 0x9, extendPacket1 0x20c1⟩,
      ⟨extendPacket1 0x1f, extendPacket1 0x3f, extendPacket1 0x34cb⟩,
      ⟨extendPacket1 0xb3, extendPacket1 0x53, extendPacket1 0x606⟩,
      ⟨extendPacket1 0xbc, extendPacket1 0x5c, extendPacket1 0x120c⟩], [
      ⟨0, 1, extendPacket1 0x1b49⟩,
      ⟨0, 2, extendPacket1 0x549⟩,
      ⟨0, 4, extendPacket1 0x57d⟩,
      ⟨0, 5, extendPacket1 0x61⟩,
      ⟨0, 6, extendPacket1 0xa0a⟩,
      ⟨1, 2, extendPacket1 0xa0a⟩,
      ⟨1, 3, extendPacket1 0x208a⟩,
      ⟨1, 4, extendPacket1 0x34⟩,
      ⟨1, 5, extendPacket1 0x1122⟩,
      ⟨1, 6, extendPacket1 0x3b96⟩,
      ⟨2, 3, extendPacket1 0x2a80⟩,
      ⟨2, 4, extendPacket1 0x34⟩,
      ⟨2, 5, extendPacket1 0x528⟩,
      ⟨2, 6, extendPacket1 0x2f9c⟩,
      ⟨3, 4, extendPacket1 0x2596⟩,
      ⟨3, 5, extendPacket1 0x208a⟩,
      ⟨3, 6, extendPacket1 0xa0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xf1, extendPacket1 0x41, extendPacket1 0xa41⟩,
      ⟨extendPacket1 0x16, extendPacket1 0x46, extendPacket1 0xa0a⟩,
      ⟨extendPacket1 0xea, extendPacket1 0x5a, extendPacket1 0x66⟩,
      ⟨extendPacket1 0xd, extendPacket1 0x5d, extendPacket1 0x2d⟩], [
      ⟨0, 2, extendPacket1 0x549⟩,
      ⟨0, 3, extendPacket1 0x55⟩,
      ⟨0, 4, extendPacket1 0x57d⟩,
      ⟨0, 6, extendPacket1 0xa0a⟩,
      ⟨1, 2, extendPacket1 0x140a⟩,
      ⟨1, 3, extendPacket1 0xa0a⟩,
      ⟨1, 4, extendPacket1 0xf77⟩,
      ⟨1, 6, extendPacket1 0x2a80⟩,
      ⟨2, 3, extendPacket1 0xa0a⟩,
      ⟨2, 4, extendPacket1 0x1b7d⟩,
      ⟨2, 6, extendPacket1 0x2a80⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x56, extendPacket1 0x6, extendPacket1 0x140a⟩,
      ⟨extendPacket1 0x1b, extendPacket1 0x1b, extendPacket1 0x483⟩,
      ⟨extendPacket1 0x4d, extendPacket1 0x1d, extendPacket1 0x1089⟩], [
      ⟨0, 1, extendPacket1 0x1143⟩,
      ⟨0, 2, extendPacket1 0x549⟩,
      ⟨1, 2, extendPacket1 0x208a⟩,
      ⟨1, 3, extendPacket1 0x3b96⟩,
      ⟨1, 4, extendPacket1 0x1143⟩,
      ⟨2, 3, extendPacket1 0x2f9c⟩,
      ⟨2, 4, extendPacket1 0x549⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xe7, extendPacket1 0x7, extendPacket1 0x4b⟩,
      ⟨extendPacket1 0xe3, extendPacket1 0x23, extendPacket1 0x33⟩,
      ⟨extendPacket1 0x4, extendPacket1 0x24, extendPacket1 0x78⟩], [
      ⟨0, 2, extendPacket1 0x549⟩,
      ⟨0, 4, extendPacket1 0x528⟩,
      ⟨0, 5, extendPacket1 0x55⟩,
      ⟨1, 2, extendPacket1 0x140a⟩,
      ⟨1, 4, extendPacket1 0x549⟩,
      ⟨1, 5, extendPacket1 0xa3e⟩,
      ⟨2, 4, extendPacket1 0x1143⟩,
      ⟨2, 5, extendPacket1 0xa3e⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xbe, extendPacket1 0xe, extendPacket1 0x140a⟩,
      ⟨extendPacket1 0xb5, extendPacket1 0x25, extendPacket1 0x1818⟩,
      ⟨extendPacket1 0xba, extendPacket1 0x2a, extendPacket1 0xc12⟩], [
      ⟨0, 1, extendPacket1 0x1b1c⟩,
      ⟨0, 2, extendPacket1 0x51c⟩,
      ⟨0, 4, extendPacket1 0x528⟩,
      ⟨0, 5, extendPacket1 0x34⟩,
      ⟨1, 2, extendPacket1 0xa0a⟩,
      ⟨1, 3, extendPacket1 0x1b1c⟩,
      ⟨1, 5, extendPacket1 0x1116⟩,
      ⟨2, 3, extendPacket1 0x51c⟩,
      ⟨2, 5, extendPacket1 0x51c⟩,
      ⟨3, 4, extendPacket1 0x528⟩,
      ⟨3, 5, extendPacket1 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xf, extendPacket1 0xf, extendPacket1 0x4b⟩,
      ⟨extendPacket1 0xb, extendPacket1 0x2b, extendPacket1 0x33⟩,
      ⟨extendPacket1 0xec, extendPacket1 0x2c, extendPacket1 0x78⟩], [
      ⟨0, 2, extendPacket1 0x549⟩,
      ⟨0, 4, extendPacket1 0x528⟩,
      ⟨0, 5, extendPacket1 0x55⟩,
      ⟨1, 2, extendPacket1 0x140a⟩,
      ⟨1, 4, extendPacket1 0x549⟩,
      ⟨1, 5, extendPacket1 0xa3e⟩,
      ⟨2, 4, extendPacket1 0x1143⟩,
      ⟨2, 5, extendPacket1 0xa3e⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x42, extendPacket1 0x12, extendPacket1 0x6060⟩,
      ⟨extendPacket1 0x14, extendPacket1 0x14, extendPacket1 0x6060⟩], [
      ⟨1, 2, extendPacket1 0x3480⟩,
      ⟨1, 4, extendPacket1 0x4469⟩,
      ⟨2, 4, extendPacket1 0x5063⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5586
