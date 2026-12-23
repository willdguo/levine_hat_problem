import Levine.ChartWalshData.SignedPivot3_830Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot3_830

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 830 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 830 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_830


namespace Levine.ChartWalshPrice.SignedPivot3_830

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 830 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_830


namespace Levine.ChartWalshPrice.SignedPivot3_830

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

end Levine.ChartWalshPrice.SignedPivot3_830


namespace Levine.ChartWalshPrice.SignedPivot3_830

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 7 0 [0x4f], 6, ![
    ⟨extendPacket4 0x51, extendPacket4 0x5001⟩,
    ⟨extendPacket4 0x72, extendPacket4 0x6012⟩,
    ⟨extendPacket4 0x64, extendPacket4 0x7e18⟩,
    ⟨extendPacket4 0x10, extendPacket4 0x14⟩,
    ⟨extendPacket4 0x20, extendPacket4 0x320⟩,
    ⟨extendPacket4 0x48, extendPacket4 0x7ac0⟩], [
    ⟨16, [
      ⟨extendPacket4 0x23, extendPacket4 0x3, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0x16, extendPacket4 0x6, extendPacket4 0x140a⟩,
      ⟨extendPacket4 0x41, extendPacket4 0x9, extendPacket4 0x5005⟩,
      ⟨extendPacket4 0x62, extendPacket4 0xa, extendPacket4 0x6006⟩,
      ⟨extendPacket4 0x6, extendPacket4 0xe, extendPacket4 0x606⟩,
      ⟨extendPacket4 0x3, extendPacket4 0x13, extendPacket4 0x1221⟩,
      ⟨extendPacket4 0x5, extendPacket4 0x1d, extendPacket4 0x2d⟩], [
      ⟨0, 1, extendPacket4 0x7056⟩,
      ⟨0, 2, extendPacket4 0x123f⟩,
      ⟨0, 3, extendPacket4 0x5002⟩,
      ⟨0, 4, extendPacket4 0x5002⟩,
      ⟨1, 2, extendPacket4 0x268⟩,
      ⟨1, 3, extendPacket4 0x6001⟩,
      ⟨1, 4, extendPacket4 0x423d⟩,
      ⟨2, 3, extendPacket4 0x408⟩,
      ⟨2, 4, extendPacket4 0x268⟩,
      ⟨3, 4, extendPacket4 0x276⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x15, extendPacket4 0x15, extendPacket4 0x2121⟩,
      ⟨extendPacket4 0x13, extendPacket4 0x1b, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x19, extendPacket4 0x21, extendPacket4 0xa41⟩,
      ⟨extendPacket4 0xa, extendPacket4 0x3a, extendPacket4 0x66⟩,
      ⟨extendPacket4 0x25, extendPacket4 0xd, extendPacket4 0x2805⟩], [
      ⟨0, 1, extendPacket4 0x404b⟩,
      ⟨0, 2, extendPacket4 0x5274⟩,
      ⟨0, 3, extendPacket4 0x1e⟩,
      ⟨0, 4, extendPacket4 0x268⟩,
      ⟨0, 5, extendPacket4 0x1049⟩,
      ⟨1, 2, extendPacket4 0x4055⟩,
      ⟨1, 3, extendPacket4 0x2054⟩,
      ⟨1, 4, extendPacket4 0x2174⟩,
      ⟨1, 5, extendPacket4 0x276⟩,
      ⟨2, 3, extendPacket4 0x856⟩,
      ⟨2, 4, extendPacket4 0x120⟩,
      ⟨2, 5, extendPacket4 0x1801⟩,
      ⟨3, 4, extendPacket4 0x13e⟩,
      ⟨3, 5, extendPacket4 0x276⟩,
      ⟨4, 5, extendPacket4 0x268⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x1c, extendPacket4 0x3c, extendPacket4 0x2a8⟩,
      ⟨extendPacket4 0x74, extendPacket4 0xc, extendPacket4 0x1e00⟩,
      ⟨extendPacket4 0x42, extendPacket4 0x1a, extendPacket4 0x4224⟩,
      ⟨extendPacket4 0x54, extendPacket4 0x1c, extendPacket4 0xc0c⟩,
      ⟨extendPacket4 0x48, extendPacket4 0x20, extendPacket4 0x5280⟩], [
      ⟨0, 2, extendPacket4 0x5002⟩,
      ⟨0, 5, extendPacket4 0x5002⟩,
      ⟨1, 2, extendPacket4 0x4055⟩,
      ⟨1, 3, extendPacket4 0x4055⟩,
      ⟨1, 4, extendPacket4 0x423d⟩,
      ⟨2, 3, extendPacket4 0x1057⟩,
      ⟨2, 4, extendPacket4 0xe36⟩,
      ⟨2, 5, extendPacket4 0x2a8⟩,
      ⟨3, 5, extendPacket4 0x2a8⟩,
      ⟨4, 5, extendPacket4 0x2a8⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x2c, extendPacket4 0x24, extendPacket4 0x4c8⟩,
      ⟨extendPacket4 0xf, extendPacket4 0x27, extendPacket4 0x4b⟩,
      ⟨extendPacket4 0x9, extendPacket4 0x29, extendPacket4 0x285⟩,
      ⟨extendPacket4 0x57, extendPacket4 0xf, extendPacket4 0x606⟩], [
      ⟨0, 1, extendPacket4 0x4055⟩,
      ⟨0, 2, extendPacket4 0x445d⟩,
      ⟨0, 3, extendPacket4 0x1049⟩,
      ⟨0, 5, extendPacket4 0xc0⟩,
      ⟨1, 2, extendPacket4 0x445d⟩,
      ⟨1, 3, extendPacket4 0x1e⟩,
      ⟨1, 5, extendPacket4 0x276⟩,
      ⟨2, 3, extendPacket4 0x1637⟩,
      ⟨2, 5, extendPacket4 0x6a0⟩,
      ⟨3, 5, extendPacket4 0x2b6⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x1f, extendPacket4 0x2f, extendPacket4 0x3048⟩,
      ⟨extendPacket4 0x1a, extendPacket4 0x32, extendPacket4 0x1122⟩,
      ⟨extendPacket4 0xc, extendPacket4 0x34, extendPacket4 0x78⟩,
      ⟨extendPacket4 0x52, extendPacket4 0x12, extendPacket4 0x2112⟩], [
      ⟨0, 1, extendPacket4 0x7048⟩,
      ⟨0, 2, extendPacket4 0x268⟩,
      ⟨0, 3, extendPacket4 0x5002⟩,
      ⟨0, 4, extendPacket4 0x5002⟩,
      ⟨0, 5, extendPacket4 0x526a⟩,
      ⟨1, 2, extendPacket4 0x301d⟩,
      ⟨1, 3, extendPacket4 0x6001⟩,
      ⟨1, 4, extendPacket4 0x6269⟩,
      ⟨1, 5, extendPacket4 0x6277⟩,
      ⟨2, 3, extendPacket4 0x268⟩,
      ⟨2, 4, extendPacket4 0x268⟩,
      ⟨2, 5, extendPacket4 0x1221⟩,
      ⟨3, 5, extendPacket4 0x268⟩,
      ⟨4, 5, extendPacket4 0x348⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x47, extendPacket4 0x7, extendPacket4 0x4803⟩,
      ⟨extendPacket4 0x33, extendPacket4 0xb, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0x44, extendPacket4 0x14, extendPacket4 0x7800⟩], [
      ⟨0, 1, extendPacket4 0x7048⟩,
      ⟨0, 2, extendPacket4 0x1801⟩,
      ⟨0, 3, extendPacket4 0x1049⟩,
      ⟨0, 4, extendPacket4 0x5002⟩,
      ⟨1, 2, extendPacket4 0x2802⟩,
      ⟨1, 3, extendPacket4 0x204a⟩,
      ⟨1, 4, extendPacket4 0x2054⟩,
      ⟨2, 4, extendPacket4 0x856⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x26, extendPacket4 0x1e, extendPacket4 0xc0c⟩,
      ⟨extendPacket4 0x5e, extendPacket4 0x26, extendPacket4 0x4c8⟩,
      ⟨extendPacket4 0x58, extendPacket4 0x28, extendPacket4 0x8c4⟩], [
      ⟨0, 2, extendPacket4 0x5002⟩,
      ⟨0, 3, extendPacket4 0x5002⟩,
      ⟨0, 5, extendPacket4 0x5002⟩,
      ⟨1, 2, extendPacket4 0x4a75⟩,
      ⟨1, 3, extendPacket4 0x4055⟩,
      ⟨1, 5, extendPacket4 0x42fd⟩,
      ⟨2, 3, extendPacket4 0x145f⟩,
      ⟨2, 4, extendPacket4 0xc5e⟩,
      ⟨2, 5, extendPacket4 0x1cc9⟩,
      ⟨3, 4, extendPacket4 0x1e⟩,
      ⟨3, 5, extendPacket4 0xde⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_830
