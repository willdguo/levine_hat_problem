import Levine.ChartWalshData.SignedPivot3_1165Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot3_1165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 1165 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 7 2 [0x31003100330031, 0xe000e000c000c], 5, ![
    ⟨extendPacket0 0x4a004a00110042, extendPacket0 0x31a231a255614e22⟩,
    ⟨extendPacket0 0x3c003c003c003c, extendPacket0 0x688068806880688⟩,
    ⟨extendPacket0 0x11001100220011, extendPacket0 0x5561556167225561⟩,
    ⟨extendPacket0 0x30003000300030, extendPacket0 0x170017001700170⟩,
    ⟨extendPacket0 0x40004000400040, extendPacket0 0x2844284428442844⟩], [
    ⟨16, [
      ⟨extendPacket0 0x210021001e0021, extendPacket0 0xc000c0006000c, extendPacket0 0x44114411410a4411⟩,
      ⟨extendPacket0 0xa000a000f0002, extendPacket0 0x11001100070011, extendPacket0 0x8c408c404836600⟩,
      ⟨extendPacket0 0x1b001b00210013, extendPacket0 0x15001500090015, extendPacket0 0x4c804c8044110303⟩,
      ⟨extendPacket0 0x60006000c000e, extendPacket0 0x1b001b000a001b, extendPacket0 0x1e001e01982112⟩,
      ⟨extendPacket0 0x170017001e0021, extendPacket0 0x1f001f0006000c, extendPacket0 0x4b004b00000000⟩], [
      ⟨0, 1, extendPacket0 0x44b30033⟩,
      ⟨0, 2, extendPacket0 0x443b443b451b4e37⟩,
      ⟨0, 3, extendPacket0 0xb900b9451b443b⟩,
      ⟨0, 4, extendPacket0 0xb900b900004408⟩,
      ⟨1, 2, extendPacket0 0xb900b900880144⟩,
      ⟨1, 3, extendPacket0 0x4b004b000bb0033⟩,
      ⟨1, 4, extendPacket0 0x4d604d600002051⟩,
      ⟨2, 3, extendPacket0 0x4032403200000177⟩,
      ⟨2, 4, extendPacket0 0x4863486300000853⟩,
      ⟨3, 4, extendPacket0 0x55005500002051⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x11001100110011, extendPacket0 0x4000400010004, extendPacket0 0x1441144114411441⟩,
      ⟨extendPacket0 0xc000c0012000c, extendPacket0 0xa000a000c000a, extendPacket0 0x4c804c8244204c8⟩,
      ⟨extendPacket0 0x1d001d0003001d, extendPacket0 0xe000e000d000e, extendPacket0 0x1089108930031089⟩], [
      ⟨0, 1, extendPacket0 0x1030103000000000⟩,
      ⟨0, 2, extendPacket0 0xec00ec343f026c⟩,
      ⟨0, 3, extendPacket0 0x106510651067046d⟩,
      ⟨1, 2, extendPacket0 0x46f046f000016dd⟩,
      ⟨1, 3, extendPacket0 0x6010000⟩,
      ⟨2, 3, extendPacket0 0x46f046f026c1067⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1165


namespace Levine.ChartWalshPrice.SignedPivot3_1165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 3 1165 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1165 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1165


namespace Levine.ChartWalshPrice.SignedPivot3_1165

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 3 1165 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1165


namespace Levine.ChartWalshPrice.SignedPivot3_1165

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

end Levine.ChartWalshPrice.SignedPivot3_1165
