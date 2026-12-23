import Levine.ChartWalshData.SignedPivot3_523Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 7 0 0

def packet7 : Section.Packet :=
  ⟨0, masks 7 0 [0x39], 6, ![
    ⟨extendPacket7 0x6a, extendPacket7 0x1ec2⟩,
    ⟨extendPacket7 0x74, extendPacket7 0x7f48⟩,
    ⟨extendPacket7 0x11, extendPacket7 0x5541⟩,
    ⟨extendPacket7 0x28, extendPacket7 0x7ec4⟩,
    ⟨extendPacket7 0x30, extendPacket7 0x150⟩,
    ⟨extendPacket7 0x40, extendPacket7 0x660⟩], [
    ⟨16, [
      ⟨extendPacket7 0x42, extendPacket7 0x9, extendPacket7 0x6006⟩,
      ⟨extendPacket7 0x21, extendPacket7 0x14, extendPacket7 0x4411⟩,
      ⟨extendPacket7 0x9, extendPacket7 0x1c, extendPacket7 0x2244⟩,
      ⟨extendPacket7 0x17, extendPacket7 0x1f, extendPacket7 0x303⟩,
      ⟨extendPacket7 0x40, extendPacket7 0x20, extendPacket7 0x660⟩,
      ⟨extendPacket7 0x70, extendPacket7 0x30, extendPacket7 0x330⟩], [
      ⟨0, 1, extendPacket7 0x43c3⟩,
      ⟨0, 2, extendPacket7 0x767⟩,
      ⟨0, 3, extendPacket7 0x200c⟩,
      ⟨0, 4, extendPacket7 0x3ce⟩,
      ⟨0, 5, extendPacket7 0x450⟩,
      ⟨1, 2, extendPacket7 0x6167⟩,
      ⟨1, 3, extendPacket7 0x4192⟩,
      ⟨1, 4, extendPacket7 0x6001⟩,
      ⟨2, 3, extendPacket7 0x7f⟩,
      ⟨2, 4, extendPacket7 0x450⟩,
      ⟨2, 5, extendPacket7 0x348⟩,
      ⟨3, 4, extendPacket7 0x86⟩,
      ⟨4, 5, extendPacket7 0x7f⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x1e, extendPacket7 0x3, extendPacket7 0x6180⟩,
      ⟨extendPacket7 0x11, extendPacket7 0x4, extendPacket7 0x5500⟩,
      ⟨extendPacket7 0x18, extendPacket7 0x18, extendPacket7 0x3480⟩], [
      ⟨0, 1, extendPacket7 0x61e1⟩,
      ⟨0, 2, extendPacket7 0x1420⟩,
      ⟨0, 3, extendPacket7 0x14d9⟩,
      ⟨0, 4, extendPacket7 0x1688⟩,
      ⟨1, 2, extendPacket7 0x4114⟩,
      ⟨1, 3, extendPacket7 0x2073⟩,
      ⟨1, 4, extendPacket7 0x2222⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x2, extendPacket7 0x29, extendPacket7 0x2222⟩,
      ⟨extendPacket7 0x13, extendPacket7 0x2d, extendPacket7 0x3300⟩,
      ⟨extendPacket7 0x1a, extendPacket7 0x31, extendPacket7 0x1122⟩], [
      ⟨0, 1, extendPacket7 0x20f5⟩,
      ⟨0, 2, extendPacket7 0x1070⟩,
      ⟨0, 3, extendPacket7 0x3003⟩,
      ⟨0, 4, extendPacket7 0x100f⟩,
      ⟨0, 5, extendPacket7 0x888⟩,
      ⟨1, 2, extendPacket7 0x2344⟩,
      ⟨1, 3, extendPacket7 0x1e0⟩,
      ⟨1, 4, extendPacket7 0x166⟩,
      ⟨1, 5, extendPacket7 0x917⟩,
      ⟨3, 5, extendPacket7 0xf9⟩,
      ⟨4, 5, extendPacket7 0x166⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xf, extendPacket7 0x7, extendPacket7 0x140a⟩,
      ⟨extendPacket7 0x6, extendPacket7 0x1b, extendPacket7 0x140a⟩], [
      ⟨0, 1, extendPacket7 0x20f5⟩,
      ⟨0, 2, extendPacket7 0x160e⟩,
      ⟨0, 3, extendPacket7 0x3453⟩,
      ⟨0, 4, extendPacket7 0x160e⟩,
      ⟨1, 2, extendPacket7 0x22e⟩,
      ⟨1, 3, extendPacket7 0xf9⟩,
      ⟨1, 4, extendPacket7 0x22e⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xd, extendPacket7 0x2e, extendPacket7 0x5028⟩,
      ⟨extendPacket7 0x4, extendPacket7 0x32, extendPacket7 0x5028⟩], [
      ⟨0, 1, extendPacket7 0x1e0⟩,
      ⟨0, 2, extendPacket7 0x1070⟩,
      ⟨0, 3, extendPacket7 0x1070⟩,
      ⟨0, 4, extendPacket7 0x1169⟩,
      ⟨0, 5, extendPacket7 0x888⟩,
      ⟨1, 2, extendPacket7 0x425c⟩,
      ⟨1, 3, extendPacket7 0x408b⟩,
      ⟨1, 4, extendPacket7 0x400d⟩,
      ⟨1, 5, extendPacket7 0x917⟩,
      ⟨2, 5, extendPacket7 0x22e⟩,
      ⟨3, 5, extendPacket7 0xf9⟩,
      ⟨4, 5, extendPacket7 0x166⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x1c, extendPacket7 0x2a, extendPacket7 0x780⟩,
      ⟨extendPacket7 0xb, extendPacket7 0x35, extendPacket7 0x4c80⟩,
      ⟨extendPacket7 0x74, extendPacket7 0x2, extendPacket7 0x4b00⟩], [
      ⟨0, 1, extendPacket7 0x4d35⟩,
      ⟨0, 2, extendPacket7 0xf90⟩,
      ⟨0, 3, extendPacket7 0x6f8⟩,
      ⟨0, 4, extendPacket7 0xe89⟩,
      ⟨0, 5, extendPacket7 0x251⟩,
      ⟨1, 2, extendPacket7 0x4072⟩,
      ⟨1, 3, extendPacket7 0x1e0⟩,
      ⟨1, 4, extendPacket7 0x4223⟩,
      ⟨1, 5, extendPacket7 0x4803⟩,
      ⟨2, 5, extendPacket7 0x348⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523


namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet7_ok : packet7.valid 3 523 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 523 ledger0.rates packet7 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523


namespace Levine.ChartWalshPrice.SignedPivot3_523

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block7 : Section.Block 3 523 := ⟨ledger0, packet7, ⟨packet7_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_523


namespace Levine.ChartWalshPrice.SignedPivot3_523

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

end Levine.ChartWalshPrice.SignedPivot3_523
