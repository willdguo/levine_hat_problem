import Levine.ChartWalshData.SignedPivot3_227Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot3_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 7 0 0

def packet7 : Section.Packet :=
  ⟨0, masks 7 0 [], 7, ![
    ⟨extendPacket7 0x31, extendPacket7 0x5001⟩,
    ⟨extendPacket7 0x72, extendPacket7 0x7242⟩,
    ⟨extendPacket7 0x44, extendPacket7 0x6908⟩,
    ⟨extendPacket7 0x8, extendPacket7 0x7f80⟩,
    ⟨extendPacket7 0x10, extendPacket7 0x4⟩,
    ⟨extendPacket7 0x20, extendPacket7 0x550⟩,
    ⟨extendPacket7 0x60, extendPacket7 0x1420⟩], [
    ⟨16, [
      ⟨extendPacket7 0x62, extendPacket7 0x12, extendPacket7 0x4242⟩,
      ⟨extendPacket7 0x65, extendPacket7 0x15, extendPacket7 0x909⟩,
      ⟨extendPacket7 0x6a, extendPacket7 0x1a, extendPacket7 0x942⟩,
      ⟨extendPacket7 0x63, extendPacket7 0x23, extendPacket7 0x2211⟩,
      ⟨extendPacket7 0x64, extendPacket7 0x24, extendPacket7 0x6018⟩], [
      ⟨0, 1, extendPacket7 0x62d1⟩,
      ⟨0, 2, extendPacket7 0x499b⟩,
      ⟨0, 4, extendPacket7 0x408b⟩,
      ⟨0, 5, extendPacket7 0x40d9⟩,
      ⟨1, 2, extendPacket7 0x2850⟩,
      ⟨1, 3, extendPacket7 0x52⟩,
      ⟨1, 4, extendPacket7 0x2208⟩,
      ⟨1, 5, extendPacket7 0x2390⟩,
      ⟨2, 3, extendPacket7 0x910⟩,
      ⟨2, 4, extendPacket7 0x208a⟩,
      ⟨2, 5, extendPacket7 0x20d8⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x20, extendPacket7 0x20, extendPacket7 0x550⟩,
      ⟨extendPacket7 0x11, extendPacket7 0x21, extendPacket7 0x1111⟩,
      ⟨extendPacket7 0x16, extendPacket7 0x26, extendPacket7 0x1e00⟩,
      ⟨extendPacket7 0x19, extendPacket7 0x29, extendPacket7 0xa41⟩], [
      ⟨0, 1, extendPacket7 0x2208⟩,
      ⟨0, 2, extendPacket7 0x2802⟩,
      ⟨0, 3, extendPacket7 0x113b⟩,
      ⟨0, 5, extendPacket7 0x52⟩,
      ⟨1, 2, extendPacket7 0x38a1⟩,
      ⟨1, 3, extendPacket7 0x3649⟩,
      ⟨2, 3, extendPacket7 0x2e30⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x6d, extendPacket7 0x1d, extendPacket7 0x4209⟩,
      ⟨extendPacket7 0x1, extendPacket7 0x31, extendPacket7 0x5050⟩,
      ⟨extendPacket7 0x6, extendPacket7 0x36, extendPacket7 0x1818⟩,
      ⟨extendPacket7 0x9, extendPacket7 0x39, extendPacket7 0xa41⟩], [
      ⟨0, 1, extendPacket7 0x20d8⟩,
      ⟨0, 2, extendPacket7 0x6889⟩,
      ⟨0, 3, extendPacket7 0x5028⟩,
      ⟨0, 5, extendPacket7 0x40d9⟩,
      ⟨1, 2, extendPacket7 0x1879⟩,
      ⟨1, 3, extendPacket7 0x1169⟩,
      ⟨1, 5, extendPacket7 0x2390⟩,
      ⟨2, 3, extendPacket7 0xa0a⟩,
      ⟨2, 5, extendPacket7 0x20d8⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x2c, extendPacket7 0x4c, extendPacket7 0x2a8⟩,
      ⟨extendPacket7 0x6f, extendPacket7 0x4f, extendPacket7 0x20c1⟩,
      ⟨extendPacket7 0x2, extendPacket7 0x52, extendPacket7 0x660⟩,
      ⟨extendPacket7 0x5, extendPacket7 0x55, extendPacket7 0x2409⟩], [
      ⟨0, 1, extendPacket7 0x10f1⟩,
      ⟨0, 2, extendPacket7 0x198⟩,
      ⟨0, 3, extendPacket7 0x158b⟩,
      ⟨0, 4, extendPacket7 0x10a3⟩,
      ⟨1, 2, extendPacket7 0x2140⟩,
      ⟨1, 3, extendPacket7 0x7f8⟩,
      ⟨1, 4, extendPacket7 0x32f9⟩,
      ⟨1, 6, extendPacket7 0x3029⟩,
      ⟨2, 3, extendPacket7 0x2208⟩,
      ⟨2, 4, extendPacket7 0x198⟩,
      ⟨2, 6, extendPacket7 0x25a2⟩,
      ⟨3, 4, extendPacket7 0x528⟩,
      ⟨3, 6, extendPacket7 0x113b⟩,
      ⟨4, 6, extendPacket7 0x4b0⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x6b, extendPacket7 0x2b, extendPacket7 0x4092⟩,
      ⟨extendPacket7 0x6c, extendPacket7 0x2c, extendPacket7 0x198⟩,
      ⟨extendPacket7 0x1e, extendPacket7 0x2e, extendPacket7 0x410a⟩], [
      ⟨0, 1, extendPacket7 0x52⟩,
      ⟨0, 2, extendPacket7 0x51b0⟩,
      ⟨0, 3, extendPacket7 0x198⟩,
      ⟨0, 5, extendPacket7 0x52⟩,
      ⟨1, 2, extendPacket7 0x13eb⟩,
      ⟨1, 3, extendPacket7 0x198⟩,
      ⟨1, 5, extendPacket7 0x198⟩,
      ⟨2, 3, extendPacket7 0x282⟩,
      ⟨2, 5, extendPacket7 0x52⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x12, extendPacket7 0x42, extendPacket7 0x4242⟩,
      ⟨extendPacket7 0x1a, extendPacket7 0x4a, extendPacket7 0x10c2⟩,
      ⟨extendPacket7 0x1d, extendPacket7 0x4d, extendPacket7 0x5280⟩], [
      ⟨0, 1, extendPacket7 0x2208⟩,
      ⟨0, 2, extendPacket7 0x2112⟩,
      ⟨0, 3, extendPacket7 0x51b0⟩,
      ⟨1, 2, extendPacket7 0x51b0⟩,
      ⟨1, 3, extendPacket7 0x13eb⟩,
      ⟨2, 3, extendPacket7 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x7, extendPacket7 0x7, extendPacket7 0x4b00⟩,
      ⟨extendPacket7 0x8, extendPacket7 0x8, extendPacket7 0x4b00⟩], [
      ⟨0, 1, extendPacket7 0x7220⟩,
      ⟨0, 2, extendPacket7 0x79b2⟩,
      ⟨0, 3, extendPacket7 0x5028⟩,
      ⟨1, 2, extendPacket7 0x1b31⟩,
      ⟨1, 3, extendPacket7 0x1221⟩,
      ⟨2, 3, extendPacket7 0x910⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xf, extendPacket7 0xf, extendPacket7 0x4b⟩,
      ⟨extendPacket7 0x17, extendPacket7 0x17, extendPacket7 0x4b⟩], [
      ⟨0, 1, extendPacket7 0x5028⟩,
      ⟨0, 2, extendPacket7 0x51b0⟩,
      ⟨0, 3, extendPacket7 0x113b⟩,
      ⟨0, 4, extendPacket7 0x10a3⟩,
      ⟨1, 2, extendPacket7 0x7220⟩,
      ⟨1, 3, extendPacket7 0x307b⟩,
      ⟨1, 4, extendPacket7 0x307b⟩,
      ⟨2, 3, extendPacket7 0x2208⟩,
      ⟨2, 4, extendPacket7 0x208a⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x18, extendPacket7 0x18, extendPacket7 0x3480⟩,
      ⟨extendPacket7 0x1f, extendPacket7 0x1f, extendPacket7 0x3480⟩], [
      ⟨0, 1, extendPacket7 0x5028⟩,
      ⟨0, 2, extendPacket7 0x70a2⟩,
      ⟨0, 3, extendPacket7 0x4b0⟩,
      ⟨1, 2, extendPacket7 0x6001⟩,
      ⟨1, 3, extendPacket7 0x4b0⟩,
      ⟨2, 3, extendPacket7 0x4b0⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x15, extendPacket7 0x45, extendPacket7 0x909⟩,
      ⟨extendPacket7 0x67, extendPacket7 0x47, extendPacket7 0x909⟩], [
      ⟨0, 1, extendPacket7 0x6001⟩,
      ⟨0, 2, extendPacket7 0x70a2⟩,
      ⟨1, 2, extendPacket7 0x5938⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xe, extendPacket7 0x3e, extendPacket7 0x6180⟩,
      ⟨extendPacket7 0x68, extendPacket7 0x48, extendPacket7 0x6180⟩], [
      ⟨0, 1, extendPacket7 0x5028⟩,
      ⟨0, 2, extendPacket7 0x51b0⟩,
      ⟨0, 3, extendPacket7 0x528⟩,
      ⟨0, 4, extendPacket7 0x5028⟩,
      ⟨0, 5, extendPacket7 0x5028⟩,
      ⟨0, 6, extendPacket7 0x5498⟩,
      ⟨1, 2, extendPacket7 0x1221⟩,
      ⟨1, 3, extendPacket7 0x25f0⟩,
      ⟨1, 4, extendPacket7 0x3029⟩,
      ⟨1, 5, extendPacket7 0x3029⟩,
      ⟨1, 6, extendPacket7 0x3499⟩,
      ⟨2, 3, extendPacket7 0x2390⟩,
      ⟨3, 4, extendPacket7 0x198⟩,
      ⟨3, 5, extendPacket7 0x1ca⟩,
      ⟨3, 6, extendPacket7 0x198⟩]⟩]⟩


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
theorem packet7_ok : packet7.valid 3 227 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 227 ledger0.rates packet7 = true)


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
def block7 : Section.Block 3 227 := ⟨ledger0, packet7, ⟨packet7_ok⟩⟩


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
theorem paid7 : Section.Scores.paid block7 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_227
