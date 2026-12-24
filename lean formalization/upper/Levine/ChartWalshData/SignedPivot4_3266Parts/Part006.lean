import Levine.ChartWalshData.SignedPivot4_3266Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_3266

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3266 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3266 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3266


namespace Levine.ChartWalshPrice.SignedPivot4_3266

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 3266 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3266


namespace Levine.ChartWalshPrice.SignedPivot4_3266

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

end Levine.ChartWalshPrice.SignedPivot4_3266


namespace Levine.ChartWalshPrice.SignedPivot4_3266

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0xf6, 0x9a], 6, ![
    ⟨extendPacket1 0x91, extendPacket1 0x1441⟩,
    ⟨extendPacket1 0x72, extendPacket1 0x6012⟩,
    ⟨extendPacket1 0x90, extendPacket1 0x4114⟩,
    ⟨extendPacket1 0x24, extendPacket1 0x7818⟩,
    ⟨extendPacket1 0x60, extendPacket1 0x660⟩,
    ⟨extendPacket1 0xc8, extendPacket1 0x3880⟩], [
    ⟨16, [
      ⟨extendPacket1 0x90, extendPacket1 0x4, extendPacket1 0x4114⟩,
      ⟨extendPacket1 0x1, extendPacket1 0x5, extendPacket1 0x505⟩,
      ⟨extendPacket1 0x12, extendPacket1 0x12, extendPacket1 0x4422⟩,
      ⟨extendPacket1 0x83, extendPacket1 0x13, extendPacket1 0x33⟩], [
      ⟨0, 1, extendPacket1 0x43f⟩,
      ⟨0, 2, extendPacket1 0x525⟩,
      ⟨0, 4, extendPacket1 0x421⟩,
      ⟨1, 2, extendPacket1 0x4010⟩,
      ⟨1, 4, extendPacket1 0x4010⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x25, extendPacket1 0xd, extendPacket1 0x505⟩,
      ⟨extendPacket1 0x60, extendPacket1 0x10, extendPacket1 0x660⟩,
      ⟨extendPacket1 0x82, extendPacket1 0x16, extendPacket1 0x66⟩,
      ⟨extendPacket1 0x13, extendPacket1 0x17, extendPacket1 0x303⟩], [
      ⟨0, 1, extendPacket1 0x7f⟩,
      ⟨0, 2, extendPacket1 0x45e⟩,
      ⟨0, 3, extendPacket1 0x421⟩,
      ⟨0, 4, extendPacket1 0x601⟩,
      ⟨1, 2, extendPacket1 0x104⟩,
      ⟨1, 4, extendPacket1 0x220⟩,
      ⟨2, 3, extendPacket1 0x104⟩,
      ⟨2, 4, extendPacket1 0x324⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3266
