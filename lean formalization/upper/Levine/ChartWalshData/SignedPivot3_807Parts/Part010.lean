import Levine.ChartWalshData.SignedPivot3_807Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot3_807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 7 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 7 0 [], 7, ![
    ⟨extendPacket6 0x51, extendPacket6 0x4141⟩,
    ⟨extendPacket6 0x62, extendPacket6 0x7162⟩,
    ⟨extendPacket6 0x34, extendPacket6 0x7b68⟩,
    ⟨extendPacket6 0x48, extendPacket6 0x6b80⟩,
    ⟨extendPacket6 0x20, extendPacket6 0x304⟩,
    ⟨extendPacket6 0x30, extendPacket6 0x310⟩,
    ⟨extendPacket6 0x40, extendPacket6 0x1400⟩], [
    ⟨16, [
      ⟨extendPacket6 0x56, extendPacket6 0x6, extendPacket6 0xa0a⟩,
      ⟨extendPacket6 0x7, extendPacket6 0x7, extendPacket6 0x348⟩,
      ⟨extendPacket6 0x48, extendPacket6 0x8, extendPacket6 0x6180⟩,
      ⟨extendPacket6 0x2a, extendPacket6 0xa, extendPacket6 0x8a2⟩,
      ⟨extendPacket6 0x42, extendPacket6 0x12, extendPacket6 0x6060⟩], [
      ⟨0, 1, extendPacket6 0x40c0⟩,
      ⟨0, 2, extendPacket6 0x29c⟩,
      ⟨0, 3, extendPacket6 0x4114⟩,
      ⟨0, 4, extendPacket6 0x40c0⟩,
      ⟨1, 2, extendPacket6 0x2d7⟩,
      ⟨1, 3, extendPacket6 0x23a3⟩,
      ⟨1, 4, extendPacket6 0x20a0⟩,
      ⟨2, 3, extendPacket6 0x917⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x33, extendPacket6 0x3, extendPacket6 0x3003⟩,
      ⟨extendPacket6 0x1e, extendPacket6 0xe, extendPacket6 0x6180⟩,
      ⟨extendPacket6 0x27, extendPacket6 0x17, extendPacket6 0x4803⟩,
      ⟨extendPacket6 0x3, extendPacket6 0x23, extendPacket6 0x1111⟩,
      ⟨extendPacket6 0x29, extendPacket6 0x29, extendPacket6 0x891⟩], [
      ⟨0, 1, extendPacket6 0x2115⟩,
      ⟨0, 2, extendPacket6 0x303⟩,
      ⟨0, 3, extendPacket6 0x408b⟩,
      ⟨0, 4, extendPacket6 0x408b⟩,
      ⟨0, 5, extendPacket6 0x348⟩,
      ⟨1, 2, extendPacket6 0x2802⟩,
      ⟨1, 3, extendPacket6 0x20a0⟩,
      ⟨1, 4, extendPacket6 0x2a⟩,
      ⟨1, 5, extendPacket6 0x15f4⟩,
      ⟨2, 3, extendPacket6 0x8a2⟩,
      ⟨2, 4, extendPacket6 0x8a2⟩,
      ⟨2, 5, extendPacket6 0x8a2⟩,
      ⟨3, 5, extendPacket6 0x19f⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x41, extendPacket6 0x31, extendPacket6 0x55⟩,
      ⟨extendPacket6 0x46, extendPacket6 0x36, extendPacket6 0xa14⟩,
      ⟨extendPacket6 0x9, extendPacket6 0x39, extendPacket6 0x2a80⟩,
      ⟨extendPacket6 0x22, extendPacket6 0x42, extendPacket6 0x6060⟩,
      ⟨extendPacket6 0x1b, extendPacket6 0x5b, extendPacket6 0x40a1⟩], [
      ⟨0, 1, extendPacket6 0x20c1⟩,
      ⟨0, 2, extendPacket6 0x8a2⟩,
      ⟨0, 3, extendPacket6 0x4217⟩,
      ⟨0, 4, extendPacket6 0x425c⟩,
      ⟨0, 5, extendPacket6 0x2d7⟩,
      ⟨0, 6, extendPacket6 0x19f⟩,
      ⟨1, 2, extendPacket6 0xa14⟩,
      ⟨1, 3, extendPacket6 0x20a0⟩,
      ⟨1, 4, extendPacket6 0x2115⟩,
      ⟨1, 5, extendPacket6 0x2115⟩,
      ⟨1, 6, extendPacket6 0x20c1⟩,
      ⟨2, 3, extendPacket6 0xa14⟩,
      ⟨2, 4, extendPacket6 0x1b5⟩,
      ⟨2, 5, extendPacket6 0x917⟩,
      ⟨3, 5, extendPacket6 0x888⟩,
      ⟨3, 6, extendPacket6 0x19f⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x51, extendPacket6 0x1, extendPacket6 0x4141⟩,
      ⟨extendPacket6 0x19, extendPacket6 0x9, extendPacket6 0x20c1⟩,
      ⟨extendPacket6 0x2d, extendPacket6 0xd, extendPacket6 0x40a1⟩,
      ⟨extendPacket6 0x13, extendPacket6 0x13, extendPacket6 0x2121⟩], [
      ⟨0, 1, extendPacket6 0x61⟩,
      ⟨0, 2, extendPacket6 0x4175⟩,
      ⟨0, 3, extendPacket6 0x425c⟩,
      ⟨0, 4, extendPacket6 0x303⟩,
      ⟨1, 2, extendPacket6 0x61⟩,
      ⟨1, 3, extendPacket6 0x2115⟩,
      ⟨1, 4, extendPacket6 0x20a0⟩,
      ⟨2, 3, extendPacket6 0x1b5⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x4c, extendPacket6 0x2c, extendPacket6 0x2a8⟩,
      ⟨extendPacket6 0x1d, extendPacket6 0x2d, extendPacket6 0x5280⟩,
      ⟨extendPacket6 0x23, extendPacket6 0x33, extendPacket6 0x3030⟩,
      ⟨extendPacket6 0x24, extendPacket6 0x34, extendPacket6 0x6018⟩], [
      ⟨0, 1, extendPacket6 0x2174⟩,
      ⟨0, 2, extendPacket6 0x1d4⟩,
      ⟨0, 3, extendPacket6 0x40c0⟩,
      ⟨0, 4, extendPacket6 0x40c0⟩,
      ⟨0, 5, extendPacket6 0x29c⟩,
      ⟨1, 2, extendPacket6 0x34e1⟩,
      ⟨1, 3, extendPacket6 0x1441⟩,
      ⟨1, 4, extendPacket6 0x1441⟩,
      ⟨1, 5, extendPacket6 0x1b5⟩,
      ⟨2, 3, extendPacket6 0x2a⟩,
      ⟨2, 4, extendPacket6 0x2a⟩,
      ⟨2, 5, extendPacket6 0x1b5⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x17, extendPacket6 0x37, extendPacket6 0x4b00⟩,
      ⟨extendPacket6 0xe, extendPacket6 0x3e, extendPacket6 0x6180⟩,
      ⟨extendPacket6 0x25, extendPacket6 0x45, extendPacket6 0x2828⟩,
      ⟨extendPacket6 0x1c, extendPacket6 0x5c, extendPacket6 0x2a8⟩], [
      ⟨0, 1, extendPacket6 0x20a0⟩,
      ⟨0, 2, extendPacket6 0x29c⟩,
      ⟨0, 3, extendPacket6 0x425c⟩,
      ⟨0, 5, extendPacket6 0x348⟩,
      ⟨0, 6, extendPacket6 0x1d4⟩,
      ⟨1, 2, extendPacket6 0xa14⟩,
      ⟨1, 3, extendPacket6 0x20c1⟩,
      ⟨1, 4, extendPacket6 0x20a0⟩,
      ⟨1, 5, extendPacket6 0x20c1⟩,
      ⟨1, 6, extendPacket6 0x20c1⟩,
      ⟨2, 3, extendPacket6 0x329⟩,
      ⟨2, 4, extendPacket6 0x888⟩,
      ⟨2, 5, extendPacket6 0x303⟩,
      ⟨2, 6, extendPacket6 0xa14⟩,
      ⟨3, 5, extendPacket6 0x888⟩,
      ⟨3, 6, extendPacket6 0x19f⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x4f, extendPacket6 0xf, extendPacket6 0x4b⟩,
      ⟨extendPacket6 0x45, extendPacket6 0x15, extendPacket6 0x2d⟩,
      ⟨extendPacket6 0xa, extendPacket6 0x1a, extendPacket6 0x66⟩], [
      ⟨0, 1, extendPacket6 0x19f⟩,
      ⟨0, 2, extendPacket6 0x362⟩,
      ⟨0, 3, extendPacket6 0x303⟩,
      ⟨0, 4, extendPacket6 0x19f⟩,
      ⟨1, 2, extendPacket6 0x2a⟩,
      ⟨1, 4, extendPacket6 0x1fe⟩,
      ⟨2, 3, extendPacket6 0x2a⟩,
      ⟨2, 4, extendPacket6 0x93d⟩,
      ⟨3, 4, extendPacket6 0x917⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x14, extendPacket6 0x14, extendPacket6 0x5028⟩,
      ⟨extendPacket6 0xd, extendPacket6 0x1d, extendPacket6 0x5028⟩], [
      ⟨0, 1, extendPacket6 0x1420⟩,
      ⟨0, 2, extendPacket6 0x29c⟩,
      ⟨0, 3, extendPacket6 0x425c⟩,
      ⟨1, 3, extendPacket6 0x1441⟩,
      ⟨2, 3, extendPacket6 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x4, extendPacket6 0x24, extendPacket6 0x1860⟩,
      ⟨extendPacket6 0x1a, extendPacket6 0x2a, extendPacket6 0x1860⟩], [
      ⟨0, 1, extendPacket6 0x1d4⟩,
      ⟨0, 2, extendPacket6 0x1d4⟩,
      ⟨1, 2, extendPacket6 0x1e34⟩,
      ⟨1, 3, extendPacket6 0x1768⟩,
      ⟨2, 3, extendPacket6 0x917⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x4b, extendPacket6 0x2b, extendPacket6 0x4092⟩,
      ⟨extendPacket6 0x2e, extendPacket6 0x2e, extendPacket6 0x4092⟩], [
      ⟨0, 1, extendPacket6 0x1fe⟩,
      ⟨0, 2, extendPacket6 0x4276⟩,
      ⟨0, 3, extendPacket6 0x29c⟩,
      ⟨0, 5, extendPacket6 0x1d4⟩,
      ⟨1, 2, extendPacket6 0x2d7⟩,
      ⟨1, 3, extendPacket6 0x329⟩,
      ⟨1, 5, extendPacket6 0x61⟩,
      ⟨2, 3, extendPacket6 0x1b5⟩,
      ⟨2, 5, extendPacket6 0x1b5⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x2, extendPacket6 0x52, extendPacket6 0x66⟩,
      ⟨extendPacket6 0x4a, extendPacket6 0x5a, extendPacket6 0x66⟩], [
      ⟨0, 3, extendPacket6 0x348⟩,
      ⟨0, 4, extendPacket6 0x348⟩,
      ⟨1, 3, extendPacket6 0x2a⟩,
      ⟨1, 4, extendPacket6 0x61⟩,
      ⟨2, 4, extendPacket6 0x8a2⟩,
      ⟨3, 4, extendPacket6 0x917⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_807


namespace Levine.ChartWalshPrice.SignedPivot3_807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 3 807 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 807 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_807


namespace Levine.ChartWalshPrice.SignedPivot3_807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 3 807 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_807


namespace Levine.ChartWalshPrice.SignedPivot3_807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid6 : Section.Scores.paid block6 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_807
