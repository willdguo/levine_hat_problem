import Levine.ChartWalshData.SignedPivot3_1166Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot3_1166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 1166 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 7 1 [0x310033, 0xe000c], 5, ![
    ⟨extendPacket0 0x7a0011, extendPacket0 0x30c25561⟩,
    ⟨extendPacket0 0x3c003c, extendPacket0 0x6880688⟩,
    ⟨extendPacket0 0x110022, extendPacket0 0x55616722⟩,
    ⟨extendPacket0 0x300030, extendPacket0 0x1700170⟩,
    ⟨extendPacket0 0x700070, extendPacket0 0x29242924⟩], [
    ⟨16, [
      ⟨extendPacket0 0x21001e, extendPacket0 0xc0006, extendPacket0 0x4411410a⟩,
      ⟨extendPacket0 0x70000f, extendPacket0 0x100007, extendPacket0 0x9240483⟩,
      ⟨extendPacket0 0xa0021, extendPacket0 0x110009, extendPacket0 0x1e04411⟩,
      ⟨extendPacket0 0x1b000c, extendPacket0 0x15000a, extendPacket0 0x4c800198⟩,
      ⟨extendPacket0 0x6001e, extendPacket0 0x1b0006, extendPacket0 0x1e0000⟩,
      ⟨extendPacket0 0x17001e, extendPacket0 0x1f0006, extendPacket0 0x4b0000⟩], [
      ⟨0, 1, extendPacket0 0x44b7⟩,
      ⟨0, 2, extendPacket0 0x457b451f⟩,
      ⟨0, 3, extendPacket0 0xd9451f⟩,
      ⟨0, 4, extendPacket0 0x8dd0000⟩,
      ⟨1, 2, extendPacket0 0xd90088⟩,
      ⟨1, 3, extendPacket0 0x4b600bf⟩,
      ⟨1, 4, extendPacket0 0x4b60000⟩,
      ⟨2, 3, extendPacket0 0x40340000⟩,
      ⟨2, 4, extendPacket0 0x48630000⟩,
      ⟨3, 4, extendPacket0 0x350000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x110011, extendPacket0 0x40001, extendPacket0 0x14411441⟩,
      ⟨extendPacket0 0xc0012, extendPacket0 0xa000c, extendPacket0 0x4c82442⟩,
      ⟨extendPacket0 0x1d0003, extendPacket0 0xe000d, extendPacket0 0x10893003⟩], [
      ⟨0, 1, extendPacket0 0x10500000⟩,
      ⟨0, 2, extendPacket0 0xec343b⟩,
      ⟨0, 3, extendPacket0 0x10651067⟩,
      ⟨1, 2, extendPacket0 0x4090000⟩,
      ⟨1, 3, extendPacket0 0x601⟩,
      ⟨2, 3, extendPacket0 0x409026c⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1166


namespace Levine.ChartWalshPrice.SignedPivot3_1166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 3 1166 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1166 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1166


namespace Levine.ChartWalshPrice.SignedPivot3_1166

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 3 1166 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1166


namespace Levine.ChartWalshPrice.SignedPivot3_1166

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

end Levine.ChartWalshPrice.SignedPivot3_1166
