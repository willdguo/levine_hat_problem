import Levine.ChartWalshData.SignedPivot3_565Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot3_565

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 565 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 7 0 [0x23, 0x78], 5, ![
    ⟨extendPacket0 0x29, extendPacket0 0x2b91⟩,
    ⟨extendPacket0 0x4c, extendPacket0 0x23d8⟩,
    ⟨extendPacket0 0x18, extendPacket0 0x7f94⟩,
    ⟨extendPacket0 0x62, extendPacket0 0x4302⟩,
    ⟨extendPacket0 0x48, extendPacket0 0x5ba0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x18, extendPacket0 0x4, extendPacket0 0x4b00⟩,
      ⟨extendPacket0 0x7, extendPacket0 0xb, extendPacket0 0x4b00⟩], [
      ⟨0, 1, extendPacket0 0x300⟩,
      ⟨0, 2, extendPacket0 0xa0a⟩,
      ⟨0, 3, extendPacket0 0x4a2c⟩,
      ⟨1, 2, extendPacket0 0x4803⟩,
      ⟨2, 3, extendPacket0 0x4109⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1f, extendPacket0 0xf, extendPacket0 0x3048⟩,
      ⟨extendPacket0 0x4, extendPacket0 0x12, extendPacket0 0x3048⟩], [
      ⟨0, 1, extendPacket0 0x48⟩,
      ⟨0, 2, extendPacket0 0x20a0⟩,
      ⟨0, 3, extendPacket0 0x2010⟩,
      ⟨0, 4, extendPacket0 0x3084⟩,
      ⟨1, 2, extendPacket0 0x48⟩,
      ⟨1, 3, extendPacket0 0x48⟩,
      ⟨1, 4, extendPacket0 0x48⟩,
      ⟨2, 3, extendPacket0 0x1039⟩,
      ⟨2, 4, extendPacket0 0x1089⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_565


namespace Levine.ChartWalshPrice.SignedPivot3_565

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 3 565 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 565 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_565


namespace Levine.ChartWalshPrice.SignedPivot3_565

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 3 565 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_565


namespace Levine.ChartWalshPrice.SignedPivot3_565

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

end Levine.ChartWalshPrice.SignedPivot3_565
