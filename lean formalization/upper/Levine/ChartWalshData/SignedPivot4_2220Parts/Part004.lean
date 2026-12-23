import Levine.ChartWalshData.SignedPivot4_2220Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_2220

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 2220 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2220


namespace Levine.ChartWalshPrice.SignedPivot4_2220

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

end Levine.ChartWalshPrice.SignedPivot4_2220


namespace Levine.ChartWalshPrice.SignedPivot4_2220

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0xe10071, 0xfe006e], 6, ![
    ⟨extendPacket1 0x6a006a, extendPacket1 0x18821882⟩,
    ⟨extendPacket1 0x740034, extendPacket1 0x79087828⟩,
    ⟨extendPacket1 0xc000f1, extendPacket1 0x6d043801⟩,
    ⟨extendPacket1 0xf100d8, extendPacket1 0x38011290⟩,
    ⟨extendPacket1 0xd80080, extendPacket1 0x12906c24⟩,
    ⟨extendPacket1 0xa000e0, extendPacket1 0x6c606d40⟩], [
    ⟨16, [
      ⟨extendPacket1 0x1e001b, extendPacket1 0x30015, extendPacket1 0x208a0483⟩,
      ⟨extendPacket1 0x45002f, extendPacket1 0xe0017, extendPacket1 0x24090483⟩,
      ⟨extendPacket1 0x2f001b, extendPacket1 0xf0015, extendPacket1 0x4830000⟩], [
      ⟨0, 1, extendPacket1 0x10c0092⟩,
      ⟨0, 2, extendPacket1 0x5ba0000⟩,
      ⟨0, 3, extendPacket1 0x20bf0000⟩,
      ⟨1, 2, extendPacket1 0x38190863⟩,
      ⟨1, 3, extendPacket1 0x290e0000⟩,
      ⟨1, 4, extendPacket1 0x1c10⟩,
      ⟨2, 3, extendPacket1 0x19380000⟩,
      ⟨2, 4, extendPacket1 0x1878⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2220


namespace Levine.ChartWalshPrice.SignedPivot4_2220

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 2220 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2220 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2220
