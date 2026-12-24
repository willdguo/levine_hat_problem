import Levine.ChartWalshData.SignedPivot4_4606Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_4606

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4606 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4606 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4606


namespace Levine.ChartWalshPrice.SignedPivot4_4606

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 4606 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4606


namespace Levine.ChartWalshPrice.SignedPivot4_4606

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

end Levine.ChartWalshPrice.SignedPivot4_4606


namespace Levine.ChartWalshPrice.SignedPivot4_4606

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0xc3, 0x39], 6, ![
    ⟨extendPacket1 0xec, extendPacket1 0x48b8⟩,
    ⟨extendPacket1 0x91, extendPacket1 0x1101⟩,
    ⟨extendPacket1 0xd8, extendPacket1 0x3194⟩,
    ⟨extendPacket1 0xe8, extendPacket1 0x30c0⟩,
    ⟨extendPacket1 0x9a, extendPacket1 0x5db2⟩,
    ⟨extendPacket1 0xc0, extendPacket1 0x4e00⟩], [
    ⟨16, [
      ⟨extendPacket1 0x2c, extendPacket1 0x21, extendPacket1 0x2a8⟩,
      ⟨extendPacket1 0x28, extendPacket1 0x28, extendPacket1 0x4c80⟩,
      ⟨extendPacket1 0x1c, extendPacket1 0x2d, extendPacket1 0x528⟩,
      ⟨extendPacket1 0x27, extendPacket1 0x33, extendPacket1 0x4803⟩,
      ⟨extendPacket1 0x13, extendPacket1 0x36, extendPacket1 0x303⟩], [
      ⟨0, 1, extendPacket1 0x5847⟩,
      ⟨0, 2, extendPacket1 0x119⟩,
      ⟨0, 3, extendPacket1 0x58bd⟩,
      ⟨0, 4, extendPacket1 0x4416⟩,
      ⟨0, 5, extendPacket1 0xa14⟩,
      ⟨1, 2, extendPacket1 0x119⟩,
      ⟨1, 4, extendPacket1 0x61c⟩,
      ⟨1, 5, extendPacket1 0x602⟩,
      ⟨2, 3, extendPacket1 0x119⟩,
      ⟨2, 4, extendPacket1 0x133⟩,
      ⟨2, 5, extendPacket1 0x602⟩,
      ⟨4, 5, extendPacket1 0xa14⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x49, extendPacket1 0x6, extendPacket1 0x2094⟩,
      ⟨extendPacket1 0x4, extendPacket1 0x9, extendPacket1 0x2850⟩,
      ⟨extendPacket1 0xa1, extendPacket1 0xe, extendPacket1 0x55⟩,
      ⟨extendPacket1 0xb, extendPacket1 0x12, extendPacket1 0x891⟩], [
      ⟨0, 1, extendPacket1 0x1b84⟩,
      ⟨0, 2, extendPacket1 0x2193⟩,
      ⟨0, 3, extendPacket1 0x1a53⟩,
      ⟨0, 4, extendPacket1 0xac4⟩,
      ⟨1, 2, extendPacket1 0x2143⟩,
      ⟨1, 3, extendPacket1 0x1c9⟩,
      ⟨1, 4, extendPacket1 0x119⟩,
      ⟨2, 3, extendPacket1 0x215d⟩,
      ⟨2, 4, extendPacket1 0x119⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xf, extendPacket1 0x1b, extendPacket1 0x3480⟩,
      ⟨extendPacket1 0x18, extendPacket1 0x24, extendPacket1 0x3480⟩], [
      ⟨0, 1, extendPacket1 0x1140⟩,
      ⟨0, 2, extendPacket1 0x2143⟩,
      ⟨0, 4, extendPacket1 0xac4⟩,
      ⟨0, 5, extendPacket1 0xcc6⟩,
      ⟨1, 2, extendPacket1 0x311a⟩,
      ⟨1, 3, extendPacket1 0x118e⟩,
      ⟨1, 4, extendPacket1 0x175c⟩,
      ⟨1, 5, extendPacket1 0x1140⟩,
      ⟨2, 3, extendPacket1 0x2193⟩,
      ⟨2, 4, extendPacket1 0x2741⟩,
      ⟨2, 5, extendPacket1 0x2143⟩,
      ⟨3, 4, extendPacket1 0x61c⟩,
      ⟨4, 5, extendPacket1 0xc08⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x23, extendPacket1 0x3a, extendPacket1 0x33⟩,
      ⟨extendPacket1 0x17, extendPacket1 0x3f, extendPacket1 0x4b⟩,
      ⟨extendPacket1 0xd8, extendPacket1 0x4, extendPacket1 0x2094⟩,
      ⟨extendPacket1 0xa5, extendPacket1 0x7, extendPacket1 0x2d⟩,
      ⟨extendPacket1 0x79, extendPacket1 0xa, extendPacket1 0x20c1⟩], [
      ⟨0, 1, extendPacket1 0x1190⟩,
      ⟨0, 2, extendPacket1 0x1d7⟩,
      ⟨0, 3, extendPacket1 0x106d⟩,
      ⟨0, 4, extendPacket1 0xfa⟩,
      ⟨0, 5, extendPacket1 0xfa⟩,
      ⟨1, 2, extendPacket1 0x2044⟩,
      ⟨1, 3, extendPacket1 0x107⟩,
      ⟨2, 3, extendPacket1 0x2143⟩,
      ⟨2, 4, extendPacket1 0x2a⟩,
      ⟨3, 4, extendPacket1 0xd0⟩,
      ⟨3, 5, extendPacket1 0xce⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4606
