import Levine.ChartWalshData.SignedPivot4_3780Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_3780

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3780 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3780 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3780


namespace Levine.ChartWalshPrice.SignedPivot4_3780

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 3780 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3780


namespace Levine.ChartWalshPrice.SignedPivot4_3780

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

end Levine.ChartWalshPrice.SignedPivot4_3780


namespace Levine.ChartWalshPrice.SignedPivot4_3780

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 8 1 [0x320092, 0xcc00cc], 6, ![
    ⟨extendPacket1 0xf10099, extendPacket1 0x1217bc1⟩,
    ⟨extendPacket1 0xb400b4, extendPacket1 0x29082908⟩,
    ⟨extendPacket1 0x2200aa, extendPacket1 0x66024882⟩,
    ⟨extendPacket1 0x300048, extendPacket1 0x707a84⟩,
    ⟨extendPacket1 0xc00068, extendPacket1 0x54047ae0⟩,
    ⟨extendPacket1 0x8800d0, extendPacket1 0x2e805410⟩], [
    ⟨16, [
      ⟨extendPacket1 0x22000d, extendPacket1 0x4001b, extendPacket1 0x66005005⟩,
      ⟨extendPacket1 0x130001, extendPacket1 0x150029, extendPacket1 0x33005005⟩,
      ⟨extendPacket1 0x1000d, extendPacket1 0x19001b, extendPacket1 0x55000000⟩], [
      ⟨0, 1, extendPacket1 0x5063⟩,
      ⟨0, 2, extendPacket1 0x66880000⟩,
      ⟨0, 3, extendPacket1 0x9e0⟩,
      ⟨0, 4, extendPacket1 0x5983⟩,
      ⟨0, 5, extendPacket1 0x50a5⟩,
      ⟨1, 2, extendPacket1 0x9810000⟩,
      ⟨1, 3, extendPacket1 0x21830926⟩,
      ⟨1, 4, extendPacket1 0x947⟩,
      ⟨2, 3, extendPacket1 0x608c0000⟩,
      ⟨2, 4, extendPacket1 0x70880000⟩,
      ⟨2, 5, extendPacket1 0x4c080000⟩,
      ⟨3, 4, extendPacket1 0x148200c6⟩,
      ⟨3, 5, extendPacket1 0xa7⟩,
      ⟨4, 5, extendPacket1 0x46020000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3780
