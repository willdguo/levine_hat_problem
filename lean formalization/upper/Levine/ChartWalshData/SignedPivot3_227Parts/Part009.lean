import Levine.ChartWalshData.SignedPivot3_227Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot3_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 7 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 7 0 [0x43], 6, ![
    ⟨extendPacket5 0x51, extendPacket5 0x4421⟩,
    ⟨extendPacket5 0x24, extendPacket5 0x7d28⟩,
    ⟨extendPacket5 0x8, extendPacket5 0x7f80⟩,
    ⟨extendPacket5 0x10, extendPacket5 0x4⟩,
    ⟨extendPacket5 0x20, extendPacket5 0x550⟩,
    ⟨extendPacket5 0x72, extendPacket5 0x7242⟩], [
    ⟨16, [
      ⟨extendPacket5 0x18, extendPacket5 0xc, extendPacket5 0x6180⟩,
      ⟨extendPacket5 0x61, extendPacket5 0x19, extendPacket5 0x55⟩,
      ⟨extendPacket5 0x69, extendPacket5 0x1d, extendPacket5 0x55⟩,
      ⟨extendPacket5 0x62, extendPacket5 0x28, extendPacket5 0x6006⟩,
      ⟨extendPacket5 0x6a, extendPacket5 0x2c, extendPacket5 0x186⟩], [
      ⟨0, 2, extendPacket5 0x4113⟩,
      ⟨0, 4, extendPacket5 0x1ca⟩,
      ⟨0, 5, extendPacket5 0x40f0⟩,
      ⟨1, 2, extendPacket5 0x2112⟩,
      ⟨1, 4, extendPacket5 0x942⟩,
      ⟨1, 5, extendPacket5 0x20f1⟩,
      ⟨2, 4, extendPacket5 0x910⟩,
      ⟨2, 5, extendPacket5 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x2c, extendPacket5 0x6, extendPacket5 0x2a8⟩,
      ⟨extendPacket5 0x6d, extendPacket5 0xf, extendPacket5 0x4209⟩,
      ⟨extendPacket5 0x4, extendPacket5 0x12, extendPacket5 0x5028⟩,
      ⟨extendPacket5 0x1f, extendPacket5 0x2f, extendPacket5 0x1089⟩], [
      ⟨0, 1, extendPacket5 0x1112⟩,
      ⟨0, 2, extendPacket5 0x4690⟩,
      ⟨0, 3, extendPacket5 0x40a2⟩,
      ⟨0, 4, extendPacket5 0x458a⟩,
      ⟨0, 5, extendPacket5 0x29⟩,
      ⟨1, 2, extendPacket5 0x143a⟩,
      ⟨1, 3, extendPacket5 0x10a3⟩,
      ⟨1, 4, extendPacket5 0x1468⟩,
      ⟨1, 5, extendPacket5 0x1169⟩,
      ⟨2, 3, extendPacket5 0x282⟩,
      ⟨2, 5, extendPacket5 0x198⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x8, extendPacket5 0x4, extendPacket5 0x1980⟩,
      ⟨extendPacket5 0x65, extendPacket5 0xb, extendPacket5 0x909⟩,
      ⟨extendPacket5 0xf, extendPacket5 0x27, extendPacket5 0x1089⟩], [
      ⟨0, 1, extendPacket5 0x1802⟩,
      ⟨0, 2, extendPacket5 0x499⟩,
      ⟨0, 3, extendPacket5 0x29⟩,
      ⟨0, 4, extendPacket5 0x528⟩,
      ⟨0, 5, extendPacket5 0x29⟩,
      ⟨1, 2, extendPacket5 0xd89⟩,
      ⟨1, 3, extendPacket5 0x939⟩,
      ⟨1, 4, extendPacket5 0x4e2⟩,
      ⟨1, 5, extendPacket5 0x1169⟩,
      ⟨2, 5, extendPacket5 0x198⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x14, extendPacket5 0x1a, extendPacket5 0x1818⟩,
      ⟨extendPacket5 0x7, extendPacket5 0x23, extendPacket5 0x909⟩,
      ⟨extendPacket5 0x3, extendPacket5 0x31, extendPacket5 0x1111⟩], [
      ⟨0, 1, extendPacket5 0x1c9b⟩,
      ⟨0, 4, extendPacket5 0x499⟩,
      ⟨1, 3, extendPacket5 0x199a⟩,
      ⟨1, 4, extendPacket5 0xddb⟩,
      ⟨1, 5, extendPacket5 0x19c8⟩,
      ⟨3, 4, extendPacket5 0x198⟩,
      ⟨4, 5, extendPacket5 0x198⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x20, extendPacket5 0x10, extendPacket5 0x550⟩,
      ⟨extendPacket5 0x17, extendPacket5 0x2b, extendPacket5 0x942⟩,
      ⟨extendPacket5 0x13, extendPacket5 0x39, extendPacket5 0x2112⟩,
      ⟨extendPacket5 0x34, extendPacket5 0xa, extendPacket5 0x2d00⟩], [
      ⟨0, 1, extendPacket5 0x2802⟩,
      ⟨0, 3, extendPacket5 0x4b0⟩,
      ⟨0, 4, extendPacket5 0x52⟩,
      ⟨1, 3, extendPacket5 0x1b1⟩,
      ⟨1, 4, extendPacket5 0x2441⟩,
      ⟨1, 5, extendPacket5 0x2802⟩,
      ⟨3, 4, extendPacket5 0x52⟩,
      ⟨4, 5, extendPacket5 0x52⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_227


namespace Levine.ChartWalshPrice.SignedPivot3_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 3 227 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 227 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_227


namespace Levine.ChartWalshPrice.SignedPivot3_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 3 227 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_227


namespace Levine.ChartWalshPrice.SignedPivot3_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid5 : Section.Scores.paid block5 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_227
