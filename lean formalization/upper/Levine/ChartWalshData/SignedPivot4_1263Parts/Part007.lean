import Levine.ChartWalshData.SignedPivot4_1263Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_1263

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 1263 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1263 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1263


namespace Levine.ChartWalshPrice.SignedPivot4_1263

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 1263 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1263


namespace Levine.ChartWalshPrice.SignedPivot4_1263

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

end Levine.ChartWalshPrice.SignedPivot4_1263


namespace Levine.ChartWalshPrice.SignedPivot4_1263

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x11, 0xc], 6, ![
    ⟨extendPacket2 0xa2, extendPacket2 0x7f06⟩,
    ⟨extendPacket2 0x6c, extendPacket2 0x188⟩,
    ⟨extendPacket2 0x31, extendPacket2 0x5501⟩,
    ⟨extendPacket2 0xc0, extendPacket2 0x1f10⟩,
    ⟨extendPacket2 0x40, extendPacket2 0x620⟩,
    ⟨extendPacket2 0xe0, extendPacket2 0x1f40⟩], [
    ⟨16, [
      ⟨extendPacket2 0x31, extendPacket2 0x4, extendPacket2 0x5500⟩,
      ⟨extendPacket2 0x1d, extendPacket2 0x16, extendPacket2 0x1089⟩,
      ⟨extendPacket2 0x22, extendPacket2 0x19, extendPacket2 0x4422⟩,
      ⟨extendPacket2 0x13, extendPacket2 0x1d, extendPacket2 0x33⟩,
      ⟨extendPacket2 0xd1, extendPacket2 0x24, extendPacket2 0xa41⟩,
      ⟨extendPacket2 0xbd, extendPacket2 0x26, extendPacket2 0x4b00⟩,
      ⟨extendPacket2 0x4c, extendPacket2 0x2a, extendPacket2 0x198⟩,
      ⟨extendPacket2 0x11, extendPacket2 0x2c, extendPacket2 0x4141⟩], [
      ⟨0, 1, extendPacket2 0x5c71⟩,
      ⟨0, 2, extendPacket2 0x4003⟩,
      ⟨0, 3, extendPacket2 0x4470⟩,
      ⟨0, 4, extendPacket2 0x5050⟩,
      ⟨1, 2, extendPacket2 0x4fb⟩,
      ⟨1, 3, extendPacket2 0x2fa⟩,
      ⟨1, 4, extendPacket2 0x88⟩,
      ⟨1, 5, extendPacket2 0x88⟩,
      ⟨2, 3, extendPacket2 0x4158⟩,
      ⟨2, 4, extendPacket2 0x528⟩,
      ⟨3, 4, extendPacket2 0x15b⟩,
      ⟨3, 5, extendPacket2 0x15b⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x62, extendPacket2 0x9, extendPacket2 0x6006⟩,
      ⟨extendPacket2 0xe, extendPacket2 0xb, extendPacket2 0x2112⟩,
      ⟨extendPacket2 0x2c, extendPacket2 0x12, extendPacket2 0x528⟩,
      ⟨extendPacket2 0xbf, extendPacket2 0x17, extendPacket2 0x2d⟩,
      ⟨extendPacket2 0xb1, extendPacket2 0x1c, extendPacket2 0x4411⟩], [
      ⟨0, 1, extendPacket2 0x275e⟩,
      ⟨0, 2, extendPacket2 0x4005⟩,
      ⟨0, 3, extendPacket2 0x475⟩,
      ⟨0, 4, extendPacket2 0x452d⟩,
      ⟨1, 2, extendPacket2 0x15b⟩,
      ⟨1, 3, extendPacket2 0x272⟩,
      ⟨2, 3, extendPacket2 0x15b⟩,
      ⟨2, 4, extendPacket2 0x528⟩,
      ⟨3, 4, extendPacket2 0x15b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1263
