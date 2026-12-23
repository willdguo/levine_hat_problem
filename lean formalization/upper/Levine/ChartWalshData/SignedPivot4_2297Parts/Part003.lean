import Levine.ChartWalshData.SignedPivot4_2297Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 2297 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2297


namespace Levine.ChartWalshPrice.SignedPivot4_2297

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

end Levine.ChartWalshPrice.SignedPivot4_2297


namespace Levine.ChartWalshPrice.SignedPivot4_2297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0xf1], 7, ![
    ⟨extendPacket1 0x62, extendPacket1 0x6706⟩,
    ⟨extendPacket1 0xf4, extendPacket1 0x3f08⟩,
    ⟨extendPacket1 0x8, extendPacket1 0x7f80⟩,
    ⟨extendPacket1 0xb1, extendPacket1 0x1301⟩,
    ⟨extendPacket1 0x90, extendPacket1 0x4610⟩,
    ⟨extendPacket1 0xc0, extendPacket1 0x4720⟩,
    ⟨extendPacket1 0xa0, extendPacket1 0x4640⟩], [
    ⟨16, [
      ⟨extendPacket1 0x45, extendPacket1 0xa, extendPacket1 0x2409⟩,
      ⟨extendPacket1 0x6c, extendPacket1 0x16, extendPacket1 0x618⟩,
      ⟨extendPacket1 0x29, extendPacket1 0x1c, extendPacket1 0x891⟩,
      ⟨extendPacket1 0x34, extendPacket1 0x22, extendPacket1 0x2828⟩,
      ⟨extendPacket1 0x3c, extendPacket1 0x26, extendPacket1 0x2a8⟩], [
      ⟨0, 1, extendPacket1 0x5280⟩,
      ⟨0, 2, extendPacket1 0x551⟩,
      ⟨0, 3, extendPacket1 0x32f8⟩,
      ⟨0, 4, extendPacket1 0x601⟩,
      ⟨0, 5, extendPacket1 0x350⟩,
      ⟨1, 2, extendPacket1 0x49d1⟩,
      ⟨1, 3, extendPacket1 0xdd9⟩,
      ⟨1, 4, extendPacket1 0xbd8⟩,
      ⟨1, 5, extendPacket1 0x2802⟩,
      ⟨2, 3, extendPacket1 0x1ab⟩,
      ⟨2, 4, extendPacket1 0x1ab⟩,
      ⟨2, 5, extendPacket1 0x1ab⟩,
      ⟨3, 4, extendPacket1 0x2fb⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x8, extendPacket1 0x4, extendPacket1 0x4b00⟩,
      ⟨extendPacket1 0x27, extendPacket1 0xb, extendPacket1 0x4b00⟩], [
      ⟨0, 1, extendPacket1 0x4a81⟩,
      ⟨0, 2, extendPacket1 0x4209⟩,
      ⟨0, 3, extendPacket1 0x4758⟩,
      ⟨1, 2, extendPacket1 0x923⟩,
      ⟨1, 3, extendPacket1 0xc72⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x6, extendPacket1 0x13, extendPacket1 0x1e⟩,
      ⟨extendPacket1 0xe, extendPacket1 0x17, extendPacket1 0x1e⟩], [
      ⟨0, 1, extendPacket1 0x350⟩,
      ⟨0, 2, extendPacket1 0x356⟩,
      ⟨1, 2, extendPacket1 0x4159⟩,
      ⟨1, 4, extendPacket1 0x43a2⟩,
      ⟨2, 4, extendPacket1 0x350⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2297


namespace Levine.ChartWalshPrice.SignedPivot4_2297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 2297 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2297 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2297
