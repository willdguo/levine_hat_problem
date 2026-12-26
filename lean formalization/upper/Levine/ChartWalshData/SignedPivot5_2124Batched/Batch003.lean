import Levine.ChartWalshData.SignedPivot5_2124Batched.Batch002

namespace Levine.ChartWalshPrice.SignedPivot5_2124

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2124 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2124 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2124

namespace Levine.ChartWalshPrice.SignedPivot5_2124

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 2124 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2124

namespace Levine.ChartWalshPrice.SignedPivot5_2124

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

end Levine.ChartWalshPrice.SignedPivot5_2124

namespace Levine.ChartWalshPrice.SignedPivot5_2124

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 4 0

def packet1 : Section.Packet :=
  ⟨4, masks 9 4 [0x15f015f015f015f015f015f015f0169007800d601b50175007501b4019300f1], 3, ![
    ⟨extendPacket1 0x920092009200920092009200920002000100330032000200020091000300f2, extendPacket1 0x6a626a626a626a626a626a626a62666655553367663266666666595133336b12⟩,
    ⟨extendPacket1 0x4800480048004800480048004801870199013d013e01040187004800d00121, extendPacket1 0x7ea07ea07ea07ea07ea07ea07ea0216b40f134d907ea1e58216b7ea00d243325⟩,
    ⟨extendPacket1 0x18401840184018401840184018401c901ad0199019b004901c9018201d90034, extendPacket1 0x125812581258125812581258125841d538dd40f126972bf541d50c4641d1782c⟩], [
    ⟨8, [
      ⟨extendPacket1 0x48004800480048004800480048000200010033013e01060002004800030121, extendPacket1 0x2000200020002000200020002000100010001000200030001000200010002, extendPacket1 0x1e001e001e001e001e001e001e0060605500330002a860186060660011222121⟩,
      ⟨extendPacket1 0x11601160116011601160116011601c901ac013d019b004901c9011301da0034, extendPacket1 0x5000500050005000500050005000400050002000400040004000500050004, extendPacket1 0x181818181818181818181818181841412d003480028522114141441122222828⟩,
      ⟨extendPacket1 0x15e015e015e015e015e015e015e01cb0034010e00a5014f01cb015b010a0115, extendPacket1 0x7000700070007000700070007000500060003000600070005000700070006, extendPacket1 0x618061806180618061806180618212178000780002d42092121221133000909⟩], [
      ⟨0, 1, extendPacket1 0xd540d540d540d540d540d540d5441c042093f210494223501c46a1d32813c08⟩,
      ⟨0, 2, extendPacket1 0x13a013a013a013a013a013a013a060013f212c810da0600160011e00140e3281⟩,
      ⟨1, 2, extendPacket1 0x1d7b1d7b1d7b1d7b1d7b1d7b1d7b4c607e012121469d003d0c647e0103290329⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2124

namespace Levine.ChartWalshPrice.SignedPivot5_2124

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 2124 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2124 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2124

namespace Levine.ChartWalshPrice.SignedPivot5_2124

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 5 2124 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2124
