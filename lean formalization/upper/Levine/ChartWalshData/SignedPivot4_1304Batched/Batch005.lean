import Levine.ChartWalshData.SignedPivot4_1304Batched.Batch004

namespace Levine.ChartWalshPrice.SignedPivot4_1304

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 1304 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1304 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1304

namespace Levine.ChartWalshPrice.SignedPivot4_1304

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 1304 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1304

namespace Levine.ChartWalshPrice.SignedPivot4_1304

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1304

namespace Levine.ChartWalshPrice.SignedPivot4_1304

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 3 0

def packet4 : Section.Packet :=
  ⟨3, masks 8 3 [0x300030011000300d600e600c400f4, 0x9d009d002c003d00eb00db00f900c9], 3, ![
    ⟨extendPacket4 0x70007000200070007000700020002, extendPacket4 0x4b4b4b4b66664b4b4b4b4b4b66666666⟩,
    ⟨extendPacket4 0xb000b006a006f0009000900cb006a, extendPacket4 0x4cb34cb31f8632ab2ad52ad568931f86⟩,
    ⟨extendPacket4 0x130013000e000c0013001100d8000b, extendPacket4 0x33373337619e07f8333755515ba44cb3⟩], [
    ⟨16, [
      ⟨extendPacket4 0xb000b0002000c001400180013000b, extendPacket4 0x20002000100040005000600060004, extendPacket4 0x48034803600604b01860348011110891⟩,
      ⟨extendPacket4 0x180018000e000b001a001f00110009, extendPacket4 0x60006000400050006000700070005, extendPacket4 0x4c804c80619e04b01860348011110891⟩,
      ⟨extendPacket4 0x1f001f000c000c001400180013000b, extendPacket4 0x70007000500040005000600060004, extendPacket4 0x4830483019800000000000000000000⟩], [
      ⟨0, 1, extendPacket4 0x15a115a1410a046c0f7064d041954803⟩,
      ⟨0, 2, extendPacket4 0x442244226c9d249d16f016f051830197⟩,
      ⟨1, 2, extendPacket4 0x90909094422084d57604248404e404e⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1304

namespace Levine.ChartWalshPrice.SignedPivot4_1304

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 1304 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1304 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1304

namespace Levine.ChartWalshPrice.SignedPivot4_1304

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 1304 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1304
