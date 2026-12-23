import Levine.ChartWalshData.SignedPivot3_655Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot3_655

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 7 0 0

def packet7 : Section.Packet :=
  ⟨0, masks 7 0 [0x2d], 6, ![
    ⟨extendPacket7 0x42, extendPacket7 0x6002⟩,
    ⟨extendPacket7 0x19, extendPacket7 0x2ac1⟩,
    ⟨extendPacket7 0x5c, extendPacket7 0x188⟩,
    ⟨extendPacket7 0x68, extendPacket7 0x7884⟩,
    ⟨extendPacket7 0x28, extendPacket7 0x7ee0⟩,
    ⟨extendPacket7 0x78, extendPacket7 0x7890⟩], [
    ⟨16, [
      ⟨extendPacket7 0x19, extendPacket7 0x2, extendPacket7 0x20c1⟩,
      ⟨extendPacket7 0x1e, extendPacket7 0x5, extendPacket7 0x208a⟩,
      ⟨extendPacket7 0x2, extendPacket7 0x19, extendPacket7 0x66⟩,
      ⟨extendPacket7 0x5, extendPacket7 0x1e, extendPacket7 0x2d⟩], [
      ⟨0, 1, extendPacket7 0x6060⟩,
      ⟨0, 2, extendPacket7 0x208a⟩,
      ⟨0, 3, extendPacket7 0x2037⟩,
      ⟨0, 4, extendPacket7 0x2037⟩,
      ⟨1, 2, extendPacket7 0xbd⟩,
      ⟨1, 3, extendPacket7 0x60dd⟩,
      ⟨1, 4, extendPacket7 0x20eb⟩,
      ⟨2, 3, extendPacket7 0xbd⟩,
      ⟨2, 4, extendPacket7 0xbd⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x7, extendPacket7 0x7, extendPacket7 0x4803⟩,
      ⟨extendPacket7 0x52, extendPacket7 0x29, extendPacket7 0x6006⟩,
      ⟨extendPacket7 0x9, extendPacket7 0x2a, extendPacket7 0x2805⟩], [
      ⟨0, 1, extendPacket7 0x28bf⟩,
      ⟨0, 2, extendPacket7 0x4036⟩,
      ⟨0, 3, extendPacket7 0x4036⟩,
      ⟨0, 5, extendPacket7 0x408b⟩,
      ⟨1, 2, extendPacket7 0x835⟩,
      ⟨1, 3, extendPacket7 0x5837⟩,
      ⟨1, 5, extendPacket7 0x1801⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x2a, extendPacket7 0x9, extendPacket7 0x1806⟩,
      ⟨extendPacket7 0x40, extendPacket7 0x18, extendPacket7 0x660⟩,
      ⟨extendPacket7 0x1c, extendPacket7 0x1c, extendPacket7 0x780⟩,
      ⟨extendPacket7 0x4c, extendPacket7 0x2c, extendPacket7 0x198⟩,
      ⟨extendPacket7 0xe, extendPacket7 0x2d, extendPacket7 0x6006⟩,
      ⟨extendPacket7 0xc, extendPacket7 0x34, extendPacket7 0x78⟩,
      ⟨extendPacket7 0x68, extendPacket7 0x8, extendPacket7 0x7800⟩], [
      ⟨0, 1, extendPacket7 0x6834⟩,
      ⟨0, 2, extendPacket7 0x4036⟩,
      ⟨0, 3, extendPacket7 0x1089⟩,
      ⟨0, 5, extendPacket7 0x408b⟩,
      ⟨1, 2, extendPacket7 0x2a42⟩,
      ⟨1, 3, extendPacket7 0x5002⟩,
      ⟨1, 5, extendPacket7 0x3062⟩,
      ⟨2, 3, extendPacket7 0xbd⟩,
      ⟨2, 4, extendPacket7 0x528⟩,
      ⟨2, 5, extendPacket7 0x980⟩,
      ⟨3, 4, extendPacket7 0x61⟩,
      ⟨3, 5, extendPacket7 0xbd⟩,
      ⟨4, 5, extendPacket7 0xbd⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x1b, extendPacket7 0x1b, extendPacket7 0x4803⟩,
      ⟨extendPacket7 0x17, extendPacket7 0x2f, extendPacket7 0xa41⟩,
      ⟨extendPacket7 0x71, extendPacket7 0xa, extendPacket7 0x5005⟩,
      ⟨extendPacket7 0x2d, extendPacket7 0xe, extendPacket7 0x120c⟩,
      ⟨extendPacket7 0x6f, extendPacket7 0xf, extendPacket7 0x4b⟩], [
      ⟨0, 1, extendPacket7 0x2fd⟩,
      ⟨0, 2, extendPacket7 0x208a⟩,
      ⟨0, 4, extendPacket7 0x4057⟩,
      ⟨1, 2, extendPacket7 0x2802⟩,
      ⟨1, 4, extendPacket7 0x1801⟩,
      ⟨1, 5, extendPacket7 0x1a41⟩,
      ⟨2, 3, extendPacket7 0x1034⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x12, extendPacket7 0x31, extendPacket7 0x4422⟩,
      ⟨extendPacket7 0xb, extendPacket7 0x33, extendPacket7 0x4c80⟩,
      ⟨extendPacket7 0x6a, extendPacket7 0x11, extendPacket7 0x8a2⟩], [
      ⟨0, 1, extendPacket7 0x60bc⟩,
      ⟨0, 5, extendPacket7 0x208a⟩,
      ⟨1, 4, extendPacket7 0x1414⟩,
      ⟨1, 5, extendPacket7 0x38ea⟩,
      ⟨4, 5, extendPacket7 0x61⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x5b, extendPacket7 0x3, extendPacket7 0x4803⟩,
      ⟨extendPacket7 0x28, extendPacket7 0x10, extendPacket7 0x7800⟩,
      ⟨extendPacket7 0x73, extendPacket7 0x13, extendPacket7 0x3003⟩], [
      ⟨0, 1, extendPacket7 0x68e8⟩,
      ⟨0, 3, extendPacket7 0x1089⟩,
      ⟨0, 4, extendPacket7 0x4057⟩,
      ⟨1, 4, extendPacket7 0x1801⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_655


namespace Levine.ChartWalshPrice.SignedPivot3_655

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet7_ok : packet7.valid 3 655 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 655 ledger0.rates packet7 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_655


namespace Levine.ChartWalshPrice.SignedPivot3_655

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block7 : Section.Block 3 655 := ⟨ledger0, packet7, ⟨packet7_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_655


namespace Levine.ChartWalshPrice.SignedPivot3_655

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

end Levine.ChartWalshPrice.SignedPivot3_655
