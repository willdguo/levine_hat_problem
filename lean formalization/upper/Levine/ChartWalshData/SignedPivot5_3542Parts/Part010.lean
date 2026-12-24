import Levine.ChartWalshData.SignedPivot5_3542Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot5_3542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 5 3542 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3542 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3542


namespace Levine.ChartWalshPrice.SignedPivot5_3542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 5 3542 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3542


namespace Levine.ChartWalshPrice.SignedPivot5_3542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid4 : Section.Scores.paid block4 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3542


namespace Levine.ChartWalshPrice.SignedPivot5_3542

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 9 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 9 0 [0xe9], 8, ![
    ⟨extendPacket5 0x162, extendPacket5 0x2302⟩,
    ⟨extendPacket5 0x174, extendPacket5 0x3d08⟩,
    ⟨extendPacket5 0x131, extendPacket5 0x1101⟩,
    ⟨extendPacket5 0x100, extendPacket5 0x4404⟩,
    ⟨extendPacket5 0x110, extendPacket5 0x4410⟩,
    ⟨extendPacket5 0xc0, extendPacket5 0x2320⟩,
    ⟨extendPacket5 0xa0, extendPacket5 0x2240⟩,
    ⟨extendPacket5 0x188, extendPacket5 0x1980⟩], [
    ⟨16, [
      ⟨extendPacket5 0x121, extendPacket5 0x1c, extendPacket5 0x1111⟩,
      ⟨extendPacket5 0xb2, extendPacket5 0x31, extendPacket5 0x4422⟩,
      ⟨extendPacket5 0x102, extendPacket5 0x61, extendPacket5 0x2222⟩,
      ⟨extendPacket5 0x25, extendPacket5 0x66, extendPacket5 0x2d00⟩,
      ⟨extendPacket5 0x12, extendPacket5 0x71, extendPacket5 0x4242⟩,
      ⟨extendPacket5 0x4, extendPacket5 0x72, extendPacket5 0x78⟩,
      ⟨extendPacket5 0x23, extendPacket5 0x7d, extendPacket5 0x303⟩,
      ⟨extendPacket5 0x35, extendPacket5 0x7e, extendPacket5 0x2d⟩,
      ⟨extendPacket5 0x188, extendPacket5 0x80, extendPacket5 0x1980⟩,
      ⟨extendPacket5 0x1af, extendPacket5 0x8f, extendPacket5 0x285⟩], [
      ⟨0, 1, extendPacket5 0x3281⟩,
      ⟨0, 2, extendPacket5 0x332a⟩,
      ⟨0, 3, extendPacket5 0x5b7⟩,
      ⟨0, 4, extendPacket5 0x1ab⟩,
      ⟨0, 5, extendPacket5 0x3c9⟩,
      ⟨0, 6, extendPacket5 0x262⟩,
      ⟨0, 7, extendPacket5 0x3c9⟩,
      ⟨1, 2, extendPacket5 0x19aa⟩,
      ⟨1, 3, extendPacket5 0x552a⟩,
      ⟨1, 4, extendPacket5 0x5136⟩,
      ⟨1, 5, extendPacket5 0xb41⟩,
      ⟨1, 6, extendPacket5 0xb41⟩,
      ⟨1, 7, extendPacket5 0x1db6⟩,
      ⟨2, 4, extendPacket5 0x5b7⟩,
      ⟨2, 5, extendPacket5 0x262⟩,
      ⟨2, 7, extendPacket5 0x1ab⟩,
      ⟨3, 4, extendPacket5 0x41c⟩,
      ⟨3, 5, extendPacket5 0x5b7⟩,
      ⟨3, 6, extendPacket5 0x4014⟩,
      ⟨3, 7, extendPacket5 0x5b7⟩,
      ⟨4, 5, extendPacket5 0x5b7⟩,
      ⟨4, 6, extendPacket5 0x41c⟩,
      ⟨5, 6, extendPacket5 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1fc, extendPacket5 0x8a, extendPacket5 0x408c⟩,
      ⟨extendPacket5 0x1ec, extendPacket5 0x92, extendPacket5 0x6018⟩,
      ⟨extendPacket5 0x1a9, extendPacket5 0x94, extendPacket5 0x891⟩,
      ⟨extendPacket5 0xa9, extendPacket5 0x9c, extendPacket5 0x891⟩,
      ⟨extendPacket5 0x3c, extendPacket5 0xa2, extendPacket5 0x528⟩,
      ⟨extendPacket5 0xd, extendPacket5 0xae, extendPacket5 0x2d⟩,
      ⟨extendPacket5 0x2c, extendPacket5 0xba, extendPacket5 0x198⟩,
      ⟨extendPacket5 0x5c, extendPacket5 0xc2, extendPacket5 0x4c8⟩,
      ⟨extendPacket5 0x19, extendPacket5 0xc4, extendPacket5 0x20c1⟩], [
      ⟨0, 2, extendPacket5 0x2208⟩,
      ⟨0, 4, extendPacket5 0x21c1⟩,
      ⟨0, 7, extendPacket5 0x2208⟩,
      ⟨1, 2, extendPacket5 0xd3f⟩,
      ⟨1, 3, extendPacket5 0x4d2b⟩,
      ⟨1, 4, extendPacket5 0x45a3⟩,
      ⟨1, 5, extendPacket5 0x41c⟩,
      ⟨1, 6, extendPacket5 0x25dd⟩,
      ⟨1, 7, extendPacket5 0x21c1⟩,
      ⟨2, 3, extendPacket5 0x41c⟩,
      ⟨2, 5, extendPacket5 0x1ab⟩,
      ⟨2, 6, extendPacket5 0x3c9⟩,
      ⟨2, 7, extendPacket5 0x888⟩,
      ⟨3, 4, extendPacket5 0x4408⟩,
      ⟨3, 5, extendPacket5 0x5b7⟩,
      ⟨3, 7, extendPacket5 0x1ab⟩,
      ⟨4, 5, extendPacket5 0x41c⟩,
      ⟨4, 7, extendPacket5 0x1ab⟩,
      ⟨5, 7, extendPacket5 0x3c9⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x16, extendPacket5 0x3, extendPacket5 0x1e00⟩,
      ⟨extendPacket5 0x53, extendPacket5 0x5, extendPacket5 0x3003⟩,
      ⟨extendPacket5 0x31, extendPacket5 0xc, extendPacket5 0x5500⟩,
      ⟨extendPacket5 0x21, extendPacket5 0x14, extendPacket5 0x1111⟩,
      ⟨extendPacket5 0x6, extendPacket5 0x1b, extendPacket5 0x1e⟩,
      ⟨extendPacket5 0x1a0, extendPacket5 0x48, extendPacket5 0x2244⟩,
      ⟨extendPacket5 0x1a6, extendPacket5 0x53, extendPacket5 0x4848⟩], [
      ⟨0, 1, extendPacket5 0x23a3⟩,
      ⟨0, 2, extendPacket5 0x1ab⟩,
      ⟨0, 3, extendPacket5 0x607e⟩,
      ⟨0, 4, extendPacket5 0x67e⟩,
      ⟨0, 6, extendPacket5 0x3c9⟩,
      ⟨1, 2, extendPacket5 0x3554⟩,
      ⟨1, 3, extendPacket5 0x153e⟩,
      ⟨1, 4, extendPacket5 0x5815⟩,
      ⟨1, 6, extendPacket5 0x2949⟩,
      ⟨2, 3, extendPacket5 0x4408⟩,
      ⟨2, 4, extendPacket5 0x5b7⟩,
      ⟨3, 4, extendPacket5 0x4014⟩,
      ⟨3, 6, extendPacket5 0x4276⟩,
      ⟨4, 6, extendPacket5 0x262⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x45, extendPacket5 0x6, extendPacket5 0x2409⟩,
      ⟨extendPacket5 0x37, extendPacket5 0x17, extendPacket5 0x4b00⟩,
      ⟨extendPacket5 0xa2, extendPacket5 0x29, extendPacket5 0x4422⟩,
      ⟨extendPacket5 0x1a4, extendPacket5 0x3a, extendPacket5 0xc0c⟩,
      ⟨extendPacket5 0xb0, extendPacket5 0x58, extendPacket5 0x2244⟩,
      ⟨extendPacket5 0x33, extendPacket5 0x65, extendPacket5 0x303⟩,
      ⟨extendPacket5 0x2, extendPacket5 0x69, extendPacket5 0x660⟩], [
      ⟨0, 1, extendPacket5 0x39c0⟩,
      ⟨0, 2, extendPacket5 0x12eb⟩,
      ⟨0, 3, extendPacket5 0x206a⟩,
      ⟨0, 4, extendPacket5 0x2208⟩,
      ⟨0, 5, extendPacket5 0x3c9⟩,
      ⟨0, 6, extendPacket5 0x206a⟩,
      ⟨1, 2, extendPacket5 0x2949⟩,
      ⟨1, 3, extendPacket5 0x489c⟩,
      ⟨1, 4, extendPacket5 0x1ab⟩,
      ⟨1, 5, extendPacket5 0xf5d⟩,
      ⟨2, 3, extendPacket5 0x4408⟩,
      ⟨2, 5, extendPacket5 0x3c9⟩,
      ⟨2, 6, extendPacket5 0x1ab⟩,
      ⟨3, 4, extendPacket5 0x4408⟩,
      ⟨3, 5, extendPacket5 0x4014⟩,
      ⟨3, 6, extendPacket5 0x41c⟩,
      ⟨4, 6, extendPacket5 0x262⟩,
      ⟨5, 6, extendPacket5 0x262⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1b, extendPacket5 0xad, extendPacket5 0x4c80⟩,
      ⟨extendPacket5 0xb, extendPacket5 0xb5, extendPacket5 0x33⟩,
      ⟨extendPacket5 0x1d, extendPacket5 0xb6, extendPacket5 0x1221⟩,
      ⟨extendPacket5 0x3a, extendPacket5 0xb9, extendPacket5 0x1980⟩,
      ⟨extendPacket5 0x28, extendPacket5 0xc8, extendPacket5 0x780⟩,
      ⟨extendPacket5 0x2e, extendPacket5 0xd3, extendPacket5 0x4092⟩], [
      ⟨0, 1, extendPacket5 0x2476⟩,
      ⟨0, 2, extendPacket5 0x12eb⟩,
      ⟨0, 3, extendPacket5 0x3c9⟩,
      ⟨0, 4, extendPacket5 0x3c9⟩,
      ⟨0, 5, extendPacket5 0x262⟩,
      ⟨0, 6, extendPacket5 0x23a3⟩,
      ⟨0, 7, extendPacket5 0x21c1⟩,
      ⟨1, 2, extendPacket5 0x1495⟩,
      ⟨1, 3, extendPacket5 0x5481⟩,
      ⟨1, 4, extendPacket5 0xc94⟩,
      ⟨1, 5, extendPacket5 0x5b7⟩,
      ⟨1, 6, extendPacket5 0x2614⟩,
      ⟨1, 7, extendPacket5 0x21c1⟩,
      ⟨2, 3, extendPacket5 0x4408⟩,
      ⟨2, 4, extendPacket5 0x41c⟩,
      ⟨2, 7, extendPacket5 0x888⟩,
      ⟨3, 4, extendPacket5 0x4408⟩,
      ⟨3, 5, extendPacket5 0x4408⟩,
      ⟨3, 6, extendPacket5 0x4408⟩,
      ⟨3, 7, extendPacket5 0x1ab⟩,
      ⟨4, 5, extendPacket5 0x41c⟩,
      ⟨4, 6, extendPacket5 0x41c⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x27, extendPacket5 0xf, extendPacket5 0x303⟩,
      ⟨extendPacket5 0x1f1, extendPacket5 0x24, extendPacket5 0x1221⟩,
      ⟨extendPacket5 0x93, extendPacket5 0x25, extendPacket5 0x1122⟩], [
      ⟨0, 1, extendPacket5 0x262⟩,
      ⟨0, 2, extendPacket5 0x3281⟩,
      ⟨0, 3, extendPacket5 0x262⟩,
      ⟨0, 5, extendPacket5 0x262⟩,
      ⟨1, 2, extendPacket5 0x21c1⟩,
      ⟨2, 3, extendPacket5 0x1ab⟩,
      ⟨2, 5, extendPacket5 0x3c9⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x14, extendPacket5 0x6a, extendPacket5 0x1860⟩,
      ⟨extendPacket5 0x2a, extendPacket5 0xa1, extendPacket5 0x8a2⟩,
      ⟨extendPacket5 0x4a, extendPacket5 0xc1, extendPacket5 0x10c2⟩], [
      ⟨0, 1, extendPacket5 0x1340⟩,
      ⟨0, 3, extendPacket5 0x3c9⟩,
      ⟨0, 5, extendPacket5 0x262⟩,
      ⟨0, 6, extendPacket5 0x262⟩,
      ⟨0, 7, extendPacket5 0xb41⟩,
      ⟨1, 3, extendPacket5 0x1801⟩,
      ⟨1, 5, extendPacket5 0x1122⟩,
      ⟨1, 6, extendPacket5 0xb41⟩,
      ⟨1, 7, extendPacket5 0x1801⟩,
      ⟨3, 5, extendPacket5 0x1ab⟩,
      ⟨3, 6, extendPacket5 0x262⟩,
      ⟨5, 6, extendPacket5 0x262⟩,
      ⟨5, 7, extendPacket5 0x1ab⟩,
      ⟨6, 7, extendPacket5 0x3c9⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0xf, extendPacket5 0xc7, extendPacket5 0x3480⟩,
      ⟨extendPacket5 0x38, extendPacket5 0xd0, extendPacket5 0x1980⟩,
      ⟨extendPacket5 0x174, extendPacket5 0x2, extendPacket5 0x2d00⟩], [
      ⟨0, 1, extendPacket5 0x2614⟩,
      ⟨0, 2, extendPacket5 0x3148⟩,
      ⟨0, 7, extendPacket5 0x21c1⟩,
      ⟨1, 2, extendPacket5 0x1db6⟩,
      ⟨1, 4, extendPacket5 0x1801⟩,
      ⟨1, 6, extendPacket5 0x2f37⟩,
      ⟨1, 7, extendPacket5 0xc94⟩,
      ⟨2, 7, extendPacket5 0x888⟩,
      ⟨4, 7, extendPacket5 0x1ab⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3542
