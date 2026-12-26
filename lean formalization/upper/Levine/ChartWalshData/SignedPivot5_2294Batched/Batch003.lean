import Levine.ChartWalshData.SignedPivot5_2294Batched.Batch002

namespace Levine.ChartWalshPrice.SignedPivot5_2294

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2294 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2294 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2294

namespace Levine.ChartWalshPrice.SignedPivot5_2294

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 2294 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2294

namespace Levine.ChartWalshPrice.SignedPivot5_2294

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

end Levine.ChartWalshPrice.SignedPivot5_2294

namespace Levine.ChartWalshPrice.SignedPivot5_2294

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 9 2 [0x12001200720012, 0x1f801a8019800a8], 3, ![
    ⟨extendPacket1 0x4d00b600890001, extendPacket1 0x539d184a2cd55555⟩,
    ⟨extendPacket1 0xa000e001ff009f, extendPacket1 0x6500760638f32cf⟩,
    ⟨extendPacket1 0x3300a101d901f2, extendPacket1 0x336753057dc13122⟩], [
    ⟨8, [
      ⟨extendPacket1 0x33005600890001, extendPacket1 0x4000300010001, extendPacket1 0x3031e0020944444⟩,
      ⟨extendPacket1 0x93001701ff01f3, extendPacket1 0x6000500020005, extendPacket1 0x21210a4161804444⟩,
      ⟨extendPacket1 0xde004101500001, extendPacket1 0x7000600050001, extendPacket1 0x2222144141140000⟩], [
      ⟨0, 1, extendPacket1 0x13432fd078001122⟩,
      ⟨0, 2, extendPacket1 0x2c623b1103b2544f⟩,
      ⟨1, 2, extendPacket1 0x5002060149b45d11⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2294

namespace Levine.ChartWalshPrice.SignedPivot5_2294

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 2294 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2294 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2294

namespace Levine.ChartWalshPrice.SignedPivot5_2294

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 5 2294 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2294
