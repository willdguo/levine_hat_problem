import Levine.ChartWalshData.SignedPivot5_1635Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_1635

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 1635 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1635


namespace Levine.ChartWalshPrice.SignedPivot5_1635

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1635 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 9 2 [0x134013400750102, 0x480048002b0075], 7, ![
    ⟨extendPacket0 0x31003100f100f1, extendPacket0 0x5501550150215021⟩,
    ⟨extendPacket0 0xb200b200b20008, extendPacket0 0x6202620262027f80⟩,
    ⟨extendPacket0 0x110011000d000d0, extendPacket0 0x2804280405240524⟩,
    ⟨extendPacket0 0xec00ec002c0024, extendPacket0 0x288028807a87828⟩,
    ⟨extendPacket0 0x48004801680060, extendPacket0 0x7e907e9056c00140⟩,
    ⟨extendPacket0 0xc800c800800080, extendPacket0 0x7aa07aa004300430⟩,
    ⟨extendPacket0 0x1680168010001b2, extendPacket0 0x56c056c028004a02⟩], [
    ⟨16, [
      ⟨extendPacket0 0x31003100430021, extendPacket0 0x1000100030005, extendPacket0 0x5500550030030505⟩,
      ⟨extendPacket0 0x5e005e00210005, extendPacket0 0xa000a0005000d, extendPacket0 0x208a208a50050505⟩,
      ⟨extendPacket0 0x1db01db00620021, extendPacket0 0x17001700060005, extendPacket0 0x6180618060060000⟩,
      ⟨extendPacket0 0x16001600430021, extendPacket0 0x1a001a00030005, extendPacket0 0x140a140a00000000⟩], [
      ⟨0, 1, extendPacket0 0x756475647a77183e⟩,
      ⟨0, 2, extendPacket0 0x41724172114d0000⟩,
      ⟨0, 3, extendPacket0 0x5002500203461803⟩,
      ⟨0, 4, extendPacket0 0x55aa55aa00000000⟩,
      ⟨1, 2, extendPacket0 0x2a782a78283f0000⟩,
      ⟨1, 3, extendPacket0 0x6045604500001420⟩,
      ⟨1, 4, extendPacket0 0x2802280200000000⟩,
      ⟨2, 3, extendPacket0 0x2820282000001c4⟩,
      ⟨3, 4, extendPacket0 0x4a904a900000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x6f006f002c0029, extendPacket0 0xb000b00080007, extendPacket0 0x3480348002a80285⟩,
      ⟨extendPacket0 0x480048000d000d, extendPacket0 0x100010000d000f, extendPacket0 0x3480348002a80285⟩], [
      ⟨0, 1, extendPacket0 0x366c366c0000183e⟩,
      ⟨0, 2, extendPacket0 0x41720000⟩,
      ⟨0, 3, extendPacket0 0x16a216a2038e1803⟩,
      ⟨0, 4, extendPacket0 0x1420142000000000⟩,
      ⟨1, 2, extendPacket0 0x42090000⟩,
      ⟨1, 3, extendPacket0 0x22b422b4000013f2⟩,
      ⟨1, 4, extendPacket0 0x224c224c00000000⟩,
      ⟨2, 3, extendPacket0 0xc801c4⟩,
      ⟨3, 4, extendPacket0 0x282028200000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1635


namespace Levine.ChartWalshPrice.SignedPivot5_1635

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 1635 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 1635 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1635


namespace Levine.ChartWalshPrice.SignedPivot5_1635

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 1635 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1635
