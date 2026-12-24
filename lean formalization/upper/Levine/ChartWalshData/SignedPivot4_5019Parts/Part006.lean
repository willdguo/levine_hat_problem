import Levine.ChartWalshData.SignedPivot4_5019Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_5019

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 5019 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5019 ledger0.rates packet1 = true)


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
def block1 : Section.Block 4 5019 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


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
theorem paid1 : Section.Scores.paid block1 = true :=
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
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x34], 7, ![
    ⟨extendPacket2 0xf1, extendPacket2 0x2801⟩,
    ⟨extendPacket2 0x42, extendPacket2 0x6002⟩,
    ⟨extendPacket2 0x8, extendPacket2 0x7f80⟩,
    ⟨extendPacket2 0xc0, extendPacket2 0x7c04⟩,
    ⟨extendPacket2 0x30, extendPacket2 0x150⟩,
    ⟨extendPacket2 0x54, extendPacket2 0x7e08⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x7a60⟩], [
    ⟨16, [
      ⟨extendPacket2 0xb3, extendPacket2 0x3, extendPacket2 0x4803⟩,
      ⟨extendPacket2 0x82, extendPacket2 0xa, extendPacket2 0x1806⟩,
      ⟨extendPacket2 0x1e, extendPacket2 0x26, extendPacket2 0x6180⟩,
      ⟨extendPacket2 0x88, extendPacket2 0x44, extendPacket2 0x1e0⟩,
      ⟨extendPacket2 0xa, extendPacket2 0x4e, extendPacket2 0x66⟩,
      ⟨extendPacket2 0x3, extendPacket2 0x53, extendPacket2 0x3003⟩], [
      ⟨0, 1, extendPacket2 0x68ac⟩,
      ⟨0, 2, extendPacket2 0x393e⟩,
      ⟨0, 4, extendPacket2 0x94d⟩,
      ⟨0, 6, extendPacket2 0x20df⟩,
      ⟨1, 2, extendPacket2 0x4993⟩,
      ⟨1, 4, extendPacket2 0x20af⟩,
      ⟨1, 5, extendPacket2 0x6001⟩,
      ⟨1, 6, extendPacket2 0x70⟩,
      ⟨2, 3, extendPacket2 0x113c⟩,
      ⟨2, 4, extendPacket2 0x1801⟩,
      ⟨2, 5, extendPacket2 0x190⟩,
      ⟨2, 6, extendPacket2 0x1991⟩,
      ⟨3, 4, extendPacket2 0x1e0⟩,
      ⟨3, 6, extendPacket2 0x8ad⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x17, extendPacket2 0x3b, extendPacket2 0x4242⟩,
      ⟨extendPacket2 0x40, extendPacket2 0x48, extendPacket2 0x660⟩,
      ⟨extendPacket2 0xb8, extendPacket2 0x54, extendPacket2 0x4b0⟩,
      ⟨extendPacket2 0xb, extendPacket2 0x57, extendPacket2 0x33⟩,
      ⟨extendPacket2 0x14, extendPacket2 0x68, extendPacket2 0x5028⟩,
      ⟨extendPacket2 0x1d, extendPacket2 0x75, extendPacket2 0x1089⟩], [
      ⟨0, 1, extendPacket2 0x6001⟩,
      ⟨0, 2, extendPacket2 0x3b96⟩,
      ⟨0, 3, extendPacket2 0x2802⟩,
      ⟨0, 4, extendPacket2 0x2992⟩,
      ⟨0, 5, extendPacket2 0x20af⟩,
      ⟨0, 6, extendPacket2 0x70⟩,
      ⟨1, 2, extendPacket2 0x2423⟩,
      ⟨1, 3, extendPacket2 0x2423⟩,
      ⟨1, 4, extendPacket2 0x6071⟩,
      ⟨1, 5, extendPacket2 0x2207⟩,
      ⟨1, 6, extendPacket2 0x40ae⟩,
      ⟨2, 3, extendPacket2 0x1718⟩,
      ⟨2, 4, extendPacket2 0x1e25⟩,
      ⟨2, 5, extendPacket2 0x2a8⟩,
      ⟨2, 6, extendPacket2 0xf19⟩,
      ⟨3, 4, extendPacket2 0x1e0⟩,
      ⟨3, 5, extendPacket2 0x2a8⟩,
      ⟨3, 6, extendPacket2 0xc51⟩,
      ⟨4, 5, extendPacket2 0x2a8⟩,
      ⟨4, 6, extendPacket2 0x348⟩,
      ⟨5, 6, extendPacket2 0x70⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xf8, extendPacket2 0x1c, extendPacket2 0x2d0⟩,
      ⟨extendPacket2 0x9, extendPacket2 0x1d, extendPacket2 0x2850⟩,
      ⟨extendPacket2 0x16, extendPacket2 0x22, extendPacket2 0x1e00⟩,
      ⟨extendPacket2 0x1f, extendPacket2 0x3f, extendPacket2 0x3480⟩], [
      ⟨0, 1, extendPacket2 0x68ac⟩,
      ⟨0, 2, extendPacket2 0x548e⟩,
      ⟨0, 4, extendPacket2 0x70⟩,
      ⟨0, 5, extendPacket2 0x2802⟩,
      ⟨1, 2, extendPacket2 0x2a8⟩,
      ⟨2, 3, extendPacket2 0x1718⟩,
      ⟨2, 4, extendPacket2 0x1e25⟩,
      ⟨2, 5, extendPacket2 0x190⟩,
      ⟨2, 6, extendPacket2 0xa05⟩,
      ⟨3, 4, extendPacket2 0x1e0⟩,
      ⟨3, 6, extendPacket2 0xc51⟩,
      ⟨4, 5, extendPacket2 0x1e0⟩,
      ⟨5, 6, extendPacket2 0x654⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x8, extendPacket2 0x4, extendPacket2 0x5500⟩,
      ⟨extendPacket2 0x31, extendPacket2 0x9, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0x1, extendPacket2 0x19, extendPacket2 0x505⟩], [
      ⟨0, 2, extendPacket2 0x7d1c⟩,
      ⟨0, 3, extendPacket2 0x2802⟩,
      ⟨0, 4, extendPacket2 0x8ad⟩,
      ⟨1, 2, extendPacket2 0x6001⟩,
      ⟨1, 3, extendPacket2 0x6001⟩,
      ⟨2, 3, extendPacket2 0x1420⟩,
      ⟨2, 4, extendPacket2 0x94d⟩,
      ⟨2, 6, extendPacket2 0xc51⟩,
      ⟨3, 4, extendPacket2 0x56c⟩,
      ⟨3, 6, extendPacket2 0xc51⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x15, extendPacket2 0x71, extendPacket2 0x2d00⟩,
      ⟨extendPacket2 0x8b, extendPacket2 0x17, extendPacket2 0x3480⟩,
      ⟨extendPacket2 0xf0, extendPacket2 0x18, extendPacket2 0x550⟩,
      ⟨extendPacket2 0x4b, extendPacket2 0x1f, extendPacket2 0x2d0⟩,
      ⟨extendPacket2 0x54, extendPacket2 0x20, extendPacket2 0x1e00⟩], [
      ⟨0, 1, extendPacket2 0x68ac⟩,
      ⟨0, 2, extendPacket2 0x7b38⟩,
      ⟨0, 4, extendPacket2 0x70⟩,
      ⟨0, 5, extendPacket2 0x2802⟩,
      ⟨0, 6, extendPacket2 0x2802⟩,
      ⟨1, 2, extendPacket2 0x1e25⟩,
      ⟨1, 4, extendPacket2 0x70⟩,
      ⟨2, 3, extendPacket2 0xe89⟩,
      ⟨2, 4, extendPacket2 0x1e55⟩,
      ⟨2, 5, extendPacket2 0x1801⟩,
      ⟨2, 6, extendPacket2 0xf19⟩,
      ⟨3, 4, extendPacket2 0x1e0⟩,
      ⟨3, 6, extendPacket2 0xc51⟩,
      ⟨4, 5, extendPacket2 0x1e0⟩,
      ⟨5, 6, extendPacket2 0x654⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x73, extendPacket2 0xb, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x38, extendPacket2 0x14, extendPacket2 0x6600⟩,
      ⟨extendPacket2 0xc9, extendPacket2 0x15, extendPacket2 0x4411⟩,
      ⟨extendPacket2 0x7a, extendPacket2 0x16, extendPacket2 0x1212⟩], [
      ⟨0, 1, extendPacket2 0x20af⟩,
      ⟨0, 2, extendPacket2 0x593f⟩,
      ⟨0, 3, extendPacket2 0xc21⟩,
      ⟨0, 4, extendPacket2 0x93d⟩,
      ⟨1, 2, extendPacket2 0x271b⟩,
      ⟨1, 3, extendPacket2 0x2423⟩,
      ⟨1, 4, extendPacket2 0x213f⟩,
      ⟨2, 3, extendPacket2 0x1801⟩,
      ⟨2, 4, extendPacket2 0x1801⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x2, extendPacket2 0x4a, extendPacket2 0x6600⟩,
      ⟨extendPacket2 0x4a, extendPacket2 0x6, extendPacket2 0x1e00⟩,
      ⟨extendPacket2 0xc0, extendPacket2 0x8, extendPacket2 0x7800⟩], [
      ⟨1, 2, extendPacket2 0x1801⟩,
      ⟨1, 6, extendPacket2 0x6001⟩,
      ⟨2, 3, extendPacket2 0x1718⟩,
      ⟨2, 6, extendPacket2 0xa05⟩,
      ⟨3, 4, extendPacket2 0x1e0⟩,
      ⟨3, 6, extendPacket2 0xc51⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x39, extendPacket2 0xd, extendPacket2 0x2805⟩,
      ⟨extendPacket2 0x8a, extendPacket2 0xe, extendPacket2 0x6006⟩,
      ⟨extendPacket2 0x7b, extendPacket2 0xf, extendPacket2 0x4803⟩], [
      ⟨0, 1, extendPacket2 0x20af⟩,
      ⟨0, 2, extendPacket2 0x4422⟩,
      ⟨0, 3, extendPacket2 0x48c⟩,
      ⟨1, 2, extendPacket2 0xc21⟩,
      ⟨1, 3, extendPacket2 0x48c⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xc1, extendPacket2 0x11, extendPacket2 0x2850⟩,
      ⟨extendPacket2 0x72, extendPacket2 0x12, extendPacket2 0x2112⟩,
      ⟨extendPacket2 0x83, extendPacket2 0x13, extendPacket2 0x942⟩], [
      ⟨0, 1, extendPacket2 0x2802⟩,
      ⟨0, 4, extendPacket2 0x190⟩,
      ⟨1, 4, extendPacket2 0x70⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x1c, extendPacket2 0x6c, extendPacket2 0x780⟩,
      ⟨extendPacket2 0xf9, extendPacket2 0x5, extendPacket2 0x780⟩], [
      ⟨0, 2, extendPacket2 0x7b4⟩,
      ⟨2, 3, extendPacket2 0xe89⟩,
      ⟨2, 5, extendPacket2 0x7b4⟩,
      ⟨2, 6, extendPacket2 0xb95⟩,
      ⟨3, 4, extendPacket2 0x1e0⟩,
      ⟨3, 6, extendPacket2 0xc51⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5019
