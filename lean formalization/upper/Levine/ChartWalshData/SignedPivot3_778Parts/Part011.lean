import Levine.ChartWalshData.SignedPivot3_778Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot3_778

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 7 0 0

def packet7 : Section.Packet :=
  ⟨0, masks 7 0 [0x2b], 6, ![
    ⟨extendPacket7 0x71, extendPacket7 0xa41⟩,
    ⟨extendPacket7 0x54, extendPacket7 0x2608⟩,
    ⟨extendPacket7 0x22, extendPacket7 0x6702⟩,
    ⟨extendPacket7 0x40, extendPacket7 0x5e64⟩,
    ⟨extendPacket7 0x50, extendPacket7 0x5e70⟩,
    ⟨extendPacket7 0x68, extendPacket7 0x2080⟩], [
    ⟨8, [
      ⟨extendPacket7 0x71, extendPacket7 0x1, extendPacket7 0xa41⟩,
      ⟨extendPacket7 0x61, extendPacket7 0x19, extendPacket7 0x55⟩,
      ⟨extendPacket7 0x25, extendPacket7 0x3, extendPacket7 0x2409⟩,
      ⟨extendPacket7 0x44, extendPacket7 0x1a, extendPacket7 0x618⟩,
      ⟨extendPacket7 0x35, extendPacket7 0x1b, extendPacket7 0x2805⟩], [
      ⟨0, 1, extendPacket7 0xa0a⟩,
      ⟨0, 3, extendPacket7 0xc6a⟩,
      ⟨0, 4, extendPacket7 0x874⟩,
      ⟨1, 3, extendPacket7 0x26bf⟩,
      ⟨1, 4, extendPacket7 0x26bf⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x66, extendPacket7 0x1e, extendPacket7 0x1e⟩,
      ⟨extendPacket7 0x17, extendPacket7 0x1f, extendPacket7 0x303⟩,
      ⟨extendPacket7 0xd, extendPacket7 0x2b, extendPacket7 0x285⟩,
      ⟨extendPacket7 0x26, extendPacket7 0x16, extendPacket7 0x618⟩,
      ⟨extendPacket7 0x4a, extendPacket7 0x24, extendPacket7 0x780⟩], [
      ⟨0, 1, extendPacket7 0x22c0⟩,
      ⟨0, 2, extendPacket7 0x157⟩,
      ⟨0, 3, extendPacket7 0x27e⟩,
      ⟨0, 4, extendPacket7 0x61⟩,
      ⟨0, 5, extendPacket7 0x20df⟩,
      ⟨1, 2, extendPacket7 0x6381⟩,
      ⟨1, 3, extendPacket7 0x60c9⟩,
      ⟨1, 4, extendPacket7 0x601⟩,
      ⟨1, 5, extendPacket7 0x2494⟩,
      ⟨2, 3, extendPacket7 0x37c⟩,
      ⟨2, 4, extendPacket7 0x329⟩,
      ⟨2, 5, extendPacket7 0x2188⟩,
      ⟨3, 4, extendPacket7 0x55⟩,
      ⟨3, 5, extendPacket7 0x20df⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x1e, extendPacket7 0x26, extendPacket7 0x208a⟩,
      ⟨extendPacket7 0x6f, extendPacket7 0x27, extendPacket7 0x4b⟩,
      ⟨extendPacket7 0xa, extendPacket7 0x2c, extendPacket7 0x1860⟩,
      ⟨extendPacket7 0x59, extendPacket7 0x29, extendPacket7 0x40a1⟩,
      ⟨extendPacket7 0x38, extendPacket7 0x30, extendPacket7 0x7800⟩], [
      ⟨0, 1, extendPacket7 0x20df⟩,
      ⟨0, 2, extendPacket7 0x4803⟩,
      ⟨0, 3, extendPacket7 0x821⟩,
      ⟨0, 4, extendPacket7 0x840⟩,
      ⟨0, 5, extendPacket7 0x208a⟩,
      ⟨1, 3, extendPacket7 0x22a1⟩,
      ⟨1, 4, extendPacket7 0x22a1⟩,
      ⟨1, 5, extendPacket7 0x2295⟩,
      ⟨2, 3, extendPacket7 0x5229⟩,
      ⟨2, 4, extendPacket7 0x4209⟩,
      ⟨2, 5, extendPacket7 0x2295⟩,
      ⟨3, 4, extendPacket7 0x1041⟩,
      ⟨3, 5, extendPacket7 0x208a⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x76, extendPacket7 0x6, extendPacket7 0x410a⟩,
      ⟨extendPacket7 0x7, extendPacket7 0x7, extendPacket7 0x303⟩,
      ⟨extendPacket7 0x65, extendPacket7 0xb, extendPacket7 0x2d⟩,
      ⟨extendPacket7 0x40, extendPacket7 0x8, extendPacket7 0x4224⟩], [
      ⟨0, 1, extendPacket7 0x24a⟩,
      ⟨0, 2, extendPacket7 0x703⟩,
      ⟨0, 3, extendPacket7 0x635⟩,
      ⟨1, 2, extendPacket7 0x4209⟩,
      ⟨1, 3, extendPacket7 0x27e⟩,
      ⟨2, 3, extendPacket7 0x4209⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x14, extendPacket7 0xa, extendPacket7 0x3048⟩,
      ⟨extendPacket7 0x62, extendPacket7 0xc, extendPacket7 0x66⟩,
      ⟨extendPacket7 0x13, extendPacket7 0xd, extendPacket7 0x3003⟩,
      ⟨extendPacket7 0x47, extendPacket7 0xf, extendPacket7 0x2d⟩], [
      ⟨0, 1, extendPacket7 0x20df⟩,
      ⟨0, 2, extendPacket7 0x41e⟩,
      ⟨0, 3, extendPacket7 0x143e⟩,
      ⟨1, 2, extendPacket7 0x609c⟩,
      ⟨1, 3, extendPacket7 0x5036⟩,
      ⟨2, 3, extendPacket7 0x1041⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x3, extendPacket7 0x15, extendPacket7 0x303⟩,
      ⟨extendPacket7 0x22, extendPacket7 0x4, extendPacket7 0x6600⟩,
      ⟨extendPacket7 0x32, extendPacket7 0x1c, extendPacket7 0x6006⟩,
      ⟨extendPacket7 0x43, extendPacket7 0x1d, extendPacket7 0x505⟩], [
      ⟨0, 2, extendPacket7 0x41e⟩,
      ⟨0, 3, extendPacket7 0x21f⟩,
      ⟨1, 3, extendPacket7 0x24a0⟩,
      ⟨1, 4, extendPacket7 0x24a0⟩,
      ⟨2, 3, extendPacket7 0x430b⟩,
      ⟨2, 4, extendPacket7 0x4209⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x4, extendPacket7 0x12, extendPacket7 0x6018⟩,
      ⟨extendPacket7 0x19, extendPacket7 0x21, extendPacket7 0x20c1⟩,
      ⟨extendPacket7 0x21, extendPacket7 0x11, extendPacket7 0x4411⟩,
      ⟨extendPacket7 0x4d, extendPacket7 0x23, extendPacket7 0x4c8⟩], [
      ⟨0, 1, extendPacket7 0x26de⟩,
      ⟨0, 2, extendPacket7 0x4408⟩,
      ⟨0, 4, extendPacket7 0x21f⟩,
      ⟨0, 5, extendPacket7 0x21f⟩,
      ⟨1, 3, extendPacket7 0x4022⟩,
      ⟨1, 4, extendPacket7 0x26bf⟩,
      ⟨1, 5, extendPacket7 0x268b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778


namespace Levine.ChartWalshPrice.SignedPivot3_778

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet7_ok : packet7.valid 3 778 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 778 ledger0.rates packet7 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778


namespace Levine.ChartWalshPrice.SignedPivot3_778

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block7 : Section.Block 3 778 := ⟨ledger0, packet7, ⟨packet7_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778


namespace Levine.ChartWalshPrice.SignedPivot3_778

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

end Levine.ChartWalshPrice.SignedPivot3_778
