import Levine.ChartWalshData.SignedPivot5_3032Batched.Batch002

namespace Levine.ChartWalshPrice.SignedPivot5_3032

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 3032 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3032

namespace Levine.ChartWalshPrice.SignedPivot5_3032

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

end Levine.ChartWalshPrice.SignedPivot5_3032

namespace Levine.ChartWalshPrice.SignedPivot5_3032

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 9 1 [0xb50061], 3, ![
    ⟨extendPacket1 0x20002, extendPacket1 0x66666666⟩,
    ⟨extendPacket1 0xd000d1, extendPacket1 0x7305265⟩,
    ⟨extendPacket1 0x1d801d9, extendPacket1 0x6a903fc5⟩], [
    ⟨8, [
      ⟨extendPacket1 0x20002, extendPacket1 0x10001, extendPacket1 0x44224422⟩,
      ⟨extendPacket1 0x1da01db, extendPacket1 0x50005, extendPacket1 0x8a208a2⟩,
      ⟨extendPacket1 0x1080108, extendPacket1 0x60006, extendPacket1 0x4c804c80⟩], [
      ⟨0, 1, extendPacket1 0x76897689⟩,
      ⟨0, 2, extendPacket1 0x5e8b5e8b⟩,
      ⟨1, 2, extendPacket1 0x2aaa2aaa⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3032

namespace Levine.ChartWalshPrice.SignedPivot5_3032

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 3032 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3032 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3032

namespace Levine.ChartWalshPrice.SignedPivot5_3032

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 5 3032 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3032

namespace Levine.ChartWalshPrice.SignedPivot5_3032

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

end Levine.ChartWalshPrice.SignedPivot5_3032
