import Levine.ChartWalshData.SignedPivot4_204Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 204 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xf3, 0x15], 6, ![
    ⟨extendPacket0 0x71, extendPacket0 0x5421⟩,
    ⟨extendPacket0 0xc8, extendPacket0 0x1480⟩,
    ⟨extendPacket0 0xb6, extendPacket0 0x746a⟩,
    ⟨extendPacket0 0x34, extendPacket0 0x786c⟩,
    ⟨extendPacket0 0xa0, extendPacket0 0x6a70⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x6b00⟩], [
    ⟨16, [
      ⟨extendPacket0 0xb9, extendPacket0 0x3, extendPacket0 0x40a1⟩,
      ⟨extendPacket0 0xc7, extendPacket0 0x5, extendPacket0 0x4b⟩,
      ⟨extendPacket0 0x34, extendPacket0 0x8, extendPacket0 0x6060⟩,
      ⟨extendPacket0 0x1e, extendPacket0 0x36, extendPacket0 0x208a⟩], [
      ⟨0, 1, extendPacket0 0x45a3⟩,
      ⟨0, 2, extendPacket0 0x4db⟩,
      ⟨0, 3, extendPacket0 0x4120⟩,
      ⟨0, 5, extendPacket0 0x4b4⟩,
      ⟨1, 2, extendPacket0 0x259b⟩,
      ⟨1, 4, extendPacket0 0x483⟩,
      ⟨1, 5, extendPacket0 0x483⟩,
      ⟨2, 3, extendPacket0 0x2140⟩,
      ⟨2, 4, extendPacket0 0x268b⟩,
      ⟨2, 5, extendPacket0 0x223f⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x19, extendPacket0 0x13, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0xc0, extendPacket0 0x20, extendPacket0 0x4b00⟩,
      ⟨extendPacket0 0x8, extendPacket0 0x22, extendPacket0 0x6180⟩], [
      ⟨0, 1, extendPacket0 0x5190⟩,
      ⟨0, 2, extendPacket0 0x2140⟩,
      ⟨0, 3, extendPacket0 0x1d10⟩,
      ⟨0, 4, extendPacket0 0x346⟩,
      ⟨0, 5, extendPacket0 0x4b4⟩,
      ⟨1, 3, extendPacket0 0x1d10⟩,
      ⟨1, 4, extendPacket0 0x483⟩,
      ⟨1, 5, extendPacket0 0x793⟩,
      ⟨2, 4, extendPacket0 0x2685⟩,
      ⟨2, 5, extendPacket0 0x2231⟩,
      ⟨4, 5, extendPacket0 0xa04⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x3b, extendPacket0 0xf, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0x22, extendPacket0 0x1c, extendPacket0 0x6006⟩,
      ⟨extendPacket0 0x25, extendPacket0 0x39, extendPacket0 0x2805⟩], [
      ⟨0, 1, extendPacket0 0x4117⟩,
      ⟨0, 2, extendPacket0 0x212f⟩,
      ⟨0, 3, extendPacket0 0xe⟩,
      ⟨0, 4, extendPacket0 0x45a3⟩,
      ⟨0, 5, extendPacket0 0x37⟩,
      ⟨1, 2, extendPacket0 0xe⟩,
      ⟨1, 3, extendPacket0 0x91a⟩,
      ⟨2, 3, extendPacket0 0x914⟩,
      ⟨2, 4, extendPacket0 0x7aa⟩,
      ⟨2, 5, extendPacket0 0x2231⟩,
      ⟨3, 4, extendPacket0 0xa0a⟩,
      ⟨3, 5, extendPacket0 0xa04⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xf, extendPacket0 0x7, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x33, extendPacket0 0x2d, extendPacket0 0x3003⟩], [
      ⟨0, 1, extendPacket0 0x37⟩,
      ⟨0, 2, extendPacket0 0x58⟩,
      ⟨0, 3, extendPacket0 0x39⟩,
      ⟨0, 4, extendPacket0 0x4e2⟩,
      ⟨0, 5, extendPacket0 0x1087⟩,
      ⟨1, 2, extendPacket0 0x212f⟩,
      ⟨1, 3, extendPacket0 0x140a⟩,
      ⟨2, 3, extendPacket0 0x25a2⟩,
      ⟨2, 4, extendPacket0 0x7a4⟩,
      ⟨2, 5, extendPacket0 0x2206⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204


namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 204 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 204 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204


namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 204 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204


namespace Levine.ChartWalshPrice.SignedPivot4_204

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

end Levine.ChartWalshPrice.SignedPivot4_204
