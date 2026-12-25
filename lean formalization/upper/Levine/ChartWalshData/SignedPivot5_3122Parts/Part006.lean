import Levine.ChartWalshData.SignedPivot5_3122Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot5_3122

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

end Levine.ChartWalshPrice.SignedPivot5_3122


namespace Levine.ChartWalshPrice.SignedPivot5_3122

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 9 0 [0xd6, 0x169], 7, ![
    ⟨extendPacket1 0x62, extendPacket1 0x6702⟩,
    ⟨extendPacket1 0x171, extendPacket1 0x7401⟩,
    ⟨extendPacket1 0xc8, extendPacket1 0x7c84⟩,
    ⟨extendPacket1 0x1fc, extendPacket1 0x2488⟩,
    ⟨extendPacket1 0x150, extendPacket1 0x2110⟩,
    ⟨extendPacket1 0xe0, extendPacket1 0x340⟩,
    ⟨extendPacket1 0x1c0, extendPacket1 0x2320⟩], [
    ⟨16, [
      ⟨extendPacket1 0xc8, extendPacket1 0x4, extendPacket1 0x4c80⟩,
      ⟨extendPacket1 0x8d, extendPacket1 0xa, extendPacket1 0x1089⟩,
      ⟨extendPacket1 0x27, extendPacket1 0xf, extendPacket1 0x909⟩,
      ⟨extendPacket1 0x21, extendPacket1 0x12, extendPacket1 0x5500⟩], [
      ⟨0, 1, extendPacket1 0x6545⟩,
      ⟨0, 2, extendPacket1 0x4971⟩,
      ⟨0, 3, extendPacket1 0x57d⟩,
      ⟨0, 4, extendPacket1 0x6545⟩,
      ⟨1, 2, extendPacket1 0xc0b⟩,
      ⟨1, 3, extendPacket1 0x1486⟩,
      ⟨1, 4, extendPacket1 0x3148⟩,
      ⟨2, 3, extendPacket1 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x113, extendPacket1 0x3, extendPacket1 0x303⟩,
      ⟨extendPacket1 0x43, extendPacket1 0x13, extendPacket1 0x2211⟩,
      ⟨extendPacket1 0xac, extendPacket1 0x18, extendPacket1 0x198⟩,
      ⟨extendPacket1 0xce, extendPacket1 0x19, extendPacket1 0x208a⟩], [
      ⟨0, 1, extendPacket1 0x303a⟩,
      ⟨0, 2, extendPacket1 0x1089⟩,
      ⟨0, 3, extendPacket1 0x203f⟩,
      ⟨0, 4, extendPacket1 0x71f⟩,
      ⟨1, 4, extendPacket1 0x57d⟩,
      ⟨3, 4, extendPacket1 0x172⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3122


namespace Levine.ChartWalshPrice.SignedPivot5_3122

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 3122 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3122 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3122


namespace Levine.ChartWalshPrice.SignedPivot5_3122

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 5 3122 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3122
