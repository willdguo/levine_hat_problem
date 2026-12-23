import Levine.ChartWalshData.SignedPivot3_514Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 7 0 [0x37, 0x39], 5, ![
    ⟨extendPacket1 0x1a, extendPacket1 0x19f2⟩,
    ⟨extendPacket1 0x11, extendPacket1 0x5541⟩,
    ⟨extendPacket1 0x30, extendPacket1 0x154⟩,
    ⟨extendPacket1 0x6c, extendPacket1 0x6cb8⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x6a00⟩], [
    ⟨16, [
      ⟨extendPacket1 0x1a, extendPacket1 0x1, extendPacket1 0x942⟩,
      ⟨extendPacket1 0x11, extendPacket1 0x2, extendPacket1 0x1441⟩,
      ⟨extendPacket1 0xb, extendPacket1 0x3, extendPacket1 0x33⟩,
      ⟨extendPacket1 0x2a, extendPacket1 0x5, extendPacket1 0x1806⟩,
      ⟨extendPacket1 0x1c, extendPacket1 0x1c, extendPacket1 0x528⟩,
      ⟨extendPacket1 0x6, extendPacket1 0x1d, extendPacket1 0x1e⟩], [
      ⟨0, 1, extendPacket1 0x1037⟩,
      ⟨0, 2, extendPacket1 0x1b49⟩,
      ⟨0, 3, extendPacket1 0x16a⟩,
      ⟨0, 4, extendPacket1 0x16a⟩,
      ⟨1, 2, extendPacket1 0x450⟩,
      ⟨1, 3, extendPacket1 0x450⟩,
      ⟨1, 4, extendPacket1 0x44e⟩,
      ⟨2, 3, extendPacket1 0x34⟩,
      ⟨2, 4, extendPacket1 0x1e⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x21, extendPacket1 0x6, extendPacket1 0x1414⟩,
      ⟨extendPacket1 0x27, extendPacket1 0x1b, extendPacket1 0x4803⟩,
      ⟨extendPacket1 0xd, extendPacket1 0x1e, extendPacket1 0x2d⟩,
      ⟨extendPacket1 0x6c, extendPacket1 0x8, extendPacket1 0x4830⟩,
      ⟨extendPacket1 0x76, extendPacket1 0x9, extendPacket1 0x140a⟩], [
      ⟨0, 1, extendPacket1 0x5637⟩,
      ⟨0, 2, extendPacket1 0x1029⟩,
      ⟨0, 3, extendPacket1 0x324c⟩,
      ⟨0, 4, extendPacket1 0x286f⟩,
      ⟨1, 2, extendPacket1 0x409⟩,
      ⟨1, 3, extendPacket1 0x44e⟩,
      ⟨1, 4, extendPacket1 0x4844⟩,
      ⟨2, 3, extendPacket1 0x1e⟩,
      ⟨2, 4, extendPacket1 0x1e⟩,
      ⟨3, 4, extendPacket1 0x1e⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x2c, extendPacket1 0x18, extendPacket1 0x618⟩,
      ⟨extendPacket1 0x17, extendPacket1 0x1f, extendPacket1 0x348⟩,
      ⟨extendPacket1 0x7d, extendPacket1 0xa, extendPacket1 0x2850⟩,
      ⟨extendPacket1 0x5c, extendPacket1 0xc, extendPacket1 0x2d00⟩], [
      ⟨0, 1, extendPacket1 0x140⟩,
      ⟨0, 3, extendPacket1 0x2208⟩,
      ⟨0, 4, extendPacket1 0x2311⟩,
      ⟨1, 2, extendPacket1 0x450⟩,
      ⟨1, 3, extendPacket1 0x2208⟩,
      ⟨1, 4, extendPacket1 0xe44⟩,
      ⟨2, 3, extendPacket1 0x2208⟩,
      ⟨2, 4, extendPacket1 0xa0a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_514


namespace Levine.ChartWalshPrice.SignedPivot3_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 514 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 514 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_514


namespace Levine.ChartWalshPrice.SignedPivot3_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 514 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_514


namespace Levine.ChartWalshPrice.SignedPivot3_514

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

end Levine.ChartWalshPrice.SignedPivot3_514
