import Levine.ChartWalshData.SignedPivot4_514Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 514 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 514 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 514 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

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

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0xc1, 0xe8], 6, ![
    ⟨extendPacket1 0xfa, extendPacket1 0x7c2⟩,
    ⟨extendPacket1 0x2c, extendPacket1 0x7c8⟩,
    ⟨extendPacket1 0x10, extendPacket1 0x4⟩,
    ⟨extendPacket1 0xc0, extendPacket1 0x1e10⟩,
    ⟨extendPacket1 0x99, extendPacket1 0x3781⟩,
    ⟨extendPacket1 0xe8, extendPacket1 0x61a0⟩], [
    ⟨8, [
      ⟨extendPacket1 0x38, extendPacket1 0x2c, extendPacket1 0x4b00⟩,
      ⟨extendPacket1 0xb1, extendPacket1 0x38, extendPacket1 0x4830⟩,
      ⟨extendPacket1 0xa5, extendPacket1 0x16, extendPacket1 0x3048⟩,
      ⟨extendPacket1 0xa3, extendPacket1 0x19, extendPacket1 0xa41⟩,
      ⟨extendPacket1 0x49, extendPacket1 0x1c, extendPacket1 0x2805⟩,
      ⟨extendPacket1 0xb3, extendPacket1 0x1d, extendPacket1 0x55⟩,
      ⟨extendPacket1 0x65, extendPacket1 0x1e, extendPacket1 0x55⟩,
      ⟨extendPacket1 0x9f, extendPacket1 0x1f, extendPacket1 0x1e⟩,
      ⟨extendPacket1 0x8b, extendPacket1 0x31, extendPacket1 0x1122⟩], [
      ⟨0, 1, extendPacket1 0x21b⟩,
      ⟨0, 2, extendPacket1 0x37a⟩,
      ⟨0, 3, extendPacket1 0x19cb⟩,
      ⟨0, 4, extendPacket1 0x180⟩,
      ⟨0, 5, extendPacket1 0xab⟩,
      ⟨1, 3, extendPacket1 0x120a⟩,
      ⟨1, 4, extendPacket1 0x2021⟩,
      ⟨2, 3, extendPacket1 0x1011⟩,
      ⟨2, 4, extendPacket1 0xab⟩,
      ⟨2, 5, extendPacket1 0x408b⟩,
      ⟨3, 4, extendPacket1 0x2a2a⟩,
      ⟨3, 5, extendPacket1 0x10ba⟩,
      ⟨4, 5, extendPacket1 0x4290⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x2c, extendPacket1 0x2, extendPacket1 0x4c8⟩,
      ⟨extendPacket1 0xc0, extendPacket1 0x8, extendPacket1 0x1e00⟩,
      ⟨extendPacket1 0x16, extendPacket1 0xb, extendPacket1 0x1212⟩,
      ⟨extendPacket1 0x63, extendPacket1 0x11, extendPacket1 0x3003⟩,
      ⟨extendPacket1 0xb5, extendPacket1 0x12, extendPacket1 0x3048⟩,
      ⟨extendPacket1 0x12, extendPacket1 0x21, extendPacket1 0x4422⟩,
      ⟨extendPacket1 0xd2, extendPacket1 0x29, extendPacket1 0x4830⟩,
      ⟨extendPacket1 0x4f, extendPacket1 0x13, extendPacket1 0x483⟩], [
      ⟨0, 3, extendPacket1 0x1e4b⟩,
      ⟨0, 4, extendPacket1 0x3480⟩,
      ⟨0, 5, extendPacket1 0x41b⟩,
      ⟨1, 3, extendPacket1 0x251⟩,
      ⟨1, 4, extendPacket1 0x206b⟩,
      ⟨3, 5, extendPacket1 0x4830⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x3c, extendPacket1 0x6, extendPacket1 0x4c8⟩,
      ⟨extendPacket1 0x3a, extendPacket1 0x9, extendPacket1 0x10c2⟩,
      ⟨extendPacket1 0x6, extendPacket1 0xf, extendPacket1 0x618⟩,
      ⟨extendPacket1 0x3e, extendPacket1 0x23, extendPacket1 0x208a⟩,
      ⟨extendPacket1 0x2, extendPacket1 0x25, extendPacket1 0x660⟩,
      ⟨extendPacket1 0x4, extendPacket1 0x2a, extendPacket1 0x78⟩,
      ⟨extendPacket1 0x73, extendPacket1 0x15, extendPacket1 0x3003⟩,
      ⟨extendPacket1 0x5f, extendPacket1 0x17, extendPacket1 0x483⟩], [
      ⟨0, 1, extendPacket1 0x600⟩,
      ⟨0, 3, extendPacket1 0x41b⟩,
      ⟨0, 4, extendPacket1 0x600⟩,
      ⟨0, 5, extendPacket1 0x4fa⟩,
      ⟨1, 4, extendPacket1 0x2021⟩,
      ⟨1, 5, extendPacket1 0xe1⟩,
      ⟨2, 3, extendPacket1 0x1011⟩,
      ⟨2, 4, extendPacket1 0x208a⟩,
      ⟨2, 5, extendPacket1 0xab⟩,
      ⟨3, 4, extendPacket1 0x120a⟩,
      ⟨3, 5, extendPacket1 0x2b0⟩,
      ⟨4, 5, extendPacket1 0x208a⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0xfc, extendPacket1 0xe, extendPacket1 0x1980⟩,
      ⟨extendPacket1 0x99, extendPacket1 0x10, extendPacket1 0x3480⟩,
      ⟨extendPacket1 0x75, extendPacket1 0x1a, extendPacket1 0xa41⟩,
      ⟨extendPacket1 0xe8, extendPacket1 0x20, extendPacket1 0x6180⟩,
      ⟨extendPacket1 0xc4, extendPacket1 0x22, extendPacket1 0x660⟩,
      ⟨extendPacket1 0x5d, extendPacket1 0x32, extendPacket1 0x40a1⟩], [
      ⟨0, 1, extendPacket1 0x780⟩,
      ⟨0, 2, extendPacket1 0x180⟩,
      ⟨0, 3, extendPacket1 0x180⟩,
      ⟨0, 4, extendPacket1 0x26c0⟩,
      ⟨0, 5, extendPacket1 0x2511⟩,
      ⟨1, 3, extendPacket1 0x1240⟩,
      ⟨1, 5, extendPacket1 0x40c1⟩,
      ⟨2, 3, extendPacket1 0x1801⟩,
      ⟨3, 4, extendPacket1 0x1801⟩,
      ⟨4, 5, extendPacket1 0x62b1⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0xd0, extendPacket1 0xc, extendPacket1 0xa14⟩,
      ⟨extendPacket1 0x2a, extendPacket1 0xd, extendPacket1 0x8c4⟩,
      ⟨extendPacket1 0xd4, extendPacket1 0x26, extendPacket1 0x2244⟩,
      ⟨extendPacket1 0x2e, extendPacket1 0x27, extendPacket1 0x186⟩,
      ⟨extendPacket1 0x8f, extendPacket1 0x1b, extendPacket1 0x2112⟩], [
      ⟨0, 1, extendPacket1 0xe1⟩,
      ⟨0, 2, extendPacket1 0x39b⟩,
      ⟨0, 3, extendPacket1 0x1b9a⟩,
      ⟨0, 4, extendPacket1 0x138a⟩,
      ⟨0, 5, extendPacket1 0x235b⟩,
      ⟨1, 3, extendPacket1 0x251⟩,
      ⟨2, 3, extendPacket1 0x21b⟩,
      ⟨2, 4, extendPacket1 0x208a⟩,
      ⟨3, 4, extendPacket1 0x223a⟩,
      ⟨4, 5, extendPacket1 0x208a⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x28, extendPacket1 0x28, extendPacket1 0x2a80⟩,
      ⟨extendPacket1 0x14, extendPacket1 0x2e, extendPacket1 0x3030⟩,
      ⟨extendPacket1 0x59, extendPacket1 0x18, extendPacket1 0x891⟩,
      ⟨extendPacket1 0x71, extendPacket1 0x30, extendPacket1 0x1221⟩], [
      ⟨0, 4, extendPacket1 0x20c0⟩,
      ⟨0, 5, extendPacket1 0x20c0⟩,
      ⟨1, 3, extendPacket1 0x1011⟩,
      ⟨1, 4, extendPacket1 0x20c0⟩,
      ⟨1, 5, extendPacket1 0xe1⟩,
      ⟨2, 3, extendPacket1 0x1011⟩,
      ⟨2, 4, extendPacket1 0x208a⟩,
      ⟨2, 5, extendPacket1 0xab⟩,
      ⟨3, 4, extendPacket1 0x1ab1⟩,
      ⟨3, 5, extendPacket1 0x8bb⟩,
      ⟨4, 5, extendPacket1 0xab⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514
