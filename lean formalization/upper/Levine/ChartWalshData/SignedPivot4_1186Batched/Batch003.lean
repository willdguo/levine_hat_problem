import Levine.ChartWalshData.SignedPivot4_1186Batched.Batch002

namespace Levine.ChartWalshPrice.SignedPivot4_1186

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 1186 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1186 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1186

namespace Levine.ChartWalshPrice.SignedPivot4_1186

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 1186 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1186

namespace Levine.ChartWalshPrice.SignedPivot4_1186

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

end Levine.ChartWalshPrice.SignedPivot4_1186

namespace Levine.ChartWalshPrice.SignedPivot4_1186

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0x76007700d40082, 0xb000b00d80074], 3, ![
    ⟨extendPacket1 0x70003009300b2, extendPacket1 0x4b4b33332a177f12⟩,
    ⟨extendPacket1 0x44004700e20058, extendPacket1 0x7e784d4b79167984⟩,
    ⟨extendPacket1 0xfa00f90022007d, extendPacket1 0x69235a1663654f9⟩], [
    ⟨8, [
      ⟨extendPacket1 0x44004700e20025, extendPacket1 0x2000200020006, extendPacket1 0x606048486006002d⟩,
      ⟨extendPacket1 0xbe00bd00220097, extendPacket1 0x6000700040007, extendPacket1 0x606048486006002d⟩], [
      ⟨0, 1, extendPacket1 0x2964ced6600144c⟩,
      ⟨0, 2, extendPacket1 0x6214044769081829⟩,
      ⟨1, 2, extendPacket1 0x2366487b4a061e00⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1186

namespace Levine.ChartWalshPrice.SignedPivot4_1186

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 1186 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1186 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1186

namespace Levine.ChartWalshPrice.SignedPivot4_1186

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 1186 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1186
