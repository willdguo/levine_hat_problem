import Levine.ChartWalshData.SignedPivot4_2530Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_2530

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 2530 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2530


namespace Levine.ChartWalshPrice.SignedPivot4_2530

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

end Levine.ChartWalshPrice.SignedPivot4_2530


namespace Levine.ChartWalshPrice.SignedPivot4_2530

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x16], 7, ![
    ⟨extendPacket1 0x61, extendPacket1 0x5011⟩,
    ⟨extendPacket1 0xb2, extendPacket1 0x7c32⟩,
    ⟨extendPacket1 0x48, extendPacket1 0x7a80⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x1a04⟩,
    ⟨extendPacket1 0x34, extendPacket1 0x7828⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x500⟩,
    ⟨extendPacket1 0xa0, extendPacket1 0x1a40⟩], [
    ⟨16, [
      ⟨extendPacket1 0x48, extendPacket1 0x4, extendPacket1 0x2a80⟩,
      ⟨extendPacket1 0x32, extendPacket1 0xa, extendPacket1 0x6600⟩,
      ⟨extendPacket1 0x1b, extendPacket1 0xf, extendPacket1 0x4c80⟩], [
      ⟨0, 1, extendPacket1 0xdcc⟩,
      ⟨0, 2, extendPacket1 0x4098⟩,
      ⟨1, 2, extendPacket1 0x2f91⟩,
      ⟨2, 3, extendPacket1 0x2a80⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x29, extendPacket1 0x5, extendPacket1 0x891⟩,
      ⟨extendPacket1 0x21, extendPacket1 0x21, extendPacket1 0x1111⟩,
      ⟨extendPacket1 0x8, extendPacket1 0x24, extendPacket1 0x1980⟩], [
      ⟨0, 1, extendPacket1 0xdcc⟩,
      ⟨0, 2, extendPacket1 0x10cf⟩,
      ⟨0, 5, extendPacket1 0x511⟩,
      ⟨1, 2, extendPacket1 0x511⟩,
      ⟨2, 5, extendPacket1 0xdcc⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x6, extendPacket1 0x1a, extendPacket1 0x1e⟩,
      ⟨extendPacket1 0x4e, extendPacket1 0x1e, extendPacket1 0x1e⟩], [
      ⟨1, 2, extendPacket1 0xa33⟩,
      ⟨1, 3, extendPacket1 0x2a80⟩,
      ⟨2, 3, extendPacket1 0x2844⟩,
      ⟨2, 4, extendPacket1 0x2a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2530


namespace Levine.ChartWalshPrice.SignedPivot4_2530

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 2530 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2530 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2530
