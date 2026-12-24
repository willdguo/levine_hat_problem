import Levine.ChartWalshData.SignedPivot4_4355Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_4355

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4355 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4355 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4355


namespace Levine.ChartWalshPrice.SignedPivot4_4355

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 4355 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4355


namespace Levine.ChartWalshPrice.SignedPivot4_4355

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

end Levine.ChartWalshPrice.SignedPivot4_4355


namespace Levine.ChartWalshPrice.SignedPivot4_4355

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0xf2, 0xb8], 6, ![
    ⟨extendPacket1 0x31, extendPacket1 0x5401⟩,
    ⟨extendPacket1 0xfc, extendPacket1 0x7888⟩,
    ⟨extendPacket1 0xe2, extendPacket1 0x1902⟩,
    ⟨extendPacket1 0x68, extendPacket1 0x7a84⟩,
    ⟨extendPacket1 0x58, extendPacket1 0x7bd0⟩,
    ⟨extendPacket1 0xa0, extendPacket1 0x7b20⟩], [
    ⟨16, [
      ⟨extendPacket1 0xa4, extendPacket1 0x12, extendPacket1 0x348⟩,
      ⟨extendPacket1 0x1f, extendPacket1 0x1f, extendPacket1 0x4c8⟩,
      ⟨extendPacket1 0x5c, extendPacket1 0x22, extendPacket1 0x2a8⟩,
      ⟨extendPacket1 0x5, extendPacket1 0x2b, extendPacket1 0x528⟩], [
      ⟨0, 1, extendPacket1 0x8a2⟩,
      ⟨0, 2, extendPacket1 0x4d30⟩,
      ⟨0, 4, extendPacket1 0x146e⟩,
      ⟨0, 5, extendPacket1 0x143e⟩,
      ⟨1, 2, extendPacket1 0x403d⟩,
      ⟨1, 4, extendPacket1 0x1801⟩,
      ⟨1, 5, extendPacket1 0x1801⟩,
      ⟨2, 4, extendPacket1 0x9c0⟩,
      ⟨2, 5, extendPacket1 0x90c⟩,
      ⟨3, 4, extendPacket1 0x3ca⟩,
      ⟨3, 5, extendPacket1 0x2a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1e, extendPacket1 0x6, extendPacket1 0x6180⟩,
      ⟨extendPacket1 0x2f, extendPacket1 0x7, extendPacket1 0x3480⟩,
      ⟨extendPacket1 0x1, extendPacket1 0x19, extendPacket1 0x5500⟩], [
      ⟨0, 1, extendPacket1 0x6ca2⟩,
      ⟨0, 2, extendPacket1 0x4d30⟩,
      ⟨0, 3, extendPacket1 0x44a0⟩,
      ⟨0, 4, extendPacket1 0x44a0⟩,
      ⟨1, 2, extendPacket1 0x1191⟩,
      ⟨1, 3, extendPacket1 0x1801⟩,
      ⟨1, 4, extendPacket1 0x1801⟩,
      ⟨2, 3, extendPacket1 0x990⟩,
      ⟨2, 4, extendPacket1 0x90c⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2e, extendPacket1 0x1e, extendPacket1 0x1e⟩,
      ⟨extendPacket1 0x2a, extendPacket1 0x2c, extendPacket1 0x1806⟩,
      ⟨extendPacket1 0x4, extendPacket1 0x32, extendPacket1 0x1818⟩], [
      ⟨1, 2, extendPacket1 0x19af⟩,
      ⟨1, 3, extendPacket1 0x189d⟩,
      ⟨1, 4, extendPacket1 0x10a3⟩,
      ⟨1, 5, extendPacket1 0x90c⟩,
      ⟨2, 3, extendPacket1 0x2a8⟩,
      ⟨2, 4, extendPacket1 0x83e⟩,
      ⟨2, 5, extendPacket1 0xa0a⟩,
      ⟨3, 4, extendPacket1 0x9c⟩,
      ⟨3, 5, extendPacket1 0x9c⟩,
      ⟨4, 5, extendPacket1 0x9c⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x42, extendPacket1 0x24, extendPacket1 0x2222⟩,
      ⟨extendPacket1 0x1b, extendPacket1 0x2d, extendPacket1 0x8a2⟩,
      ⟨extendPacket1 0xfc, extendPacket1 0x2, extendPacket1 0x7800⟩,
      ⟨extendPacket1 0x59, extendPacket1 0x9, extendPacket1 0x285⟩,
      ⟨extendPacket1 0xa5, extendPacket1 0xb, extendPacket1 0x5005⟩], [
      ⟨0, 1, extendPacket1 0x10a3⟩,
      ⟨0, 2, extendPacket1 0x590e⟩,
      ⟨0, 3, extendPacket1 0x52aa⟩,
      ⟨0, 5, extendPacket1 0x132⟩,
      ⟨1, 2, extendPacket1 0x7190⟩,
      ⟨1, 3, extendPacket1 0x234⟩,
      ⟨1, 4, extendPacket1 0x306⟩,
      ⟨1, 5, extendPacket1 0x2802⟩,
      ⟨2, 3, extendPacket1 0xa0a⟩,
      ⟨3, 5, extendPacket1 0x2a8⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4355
