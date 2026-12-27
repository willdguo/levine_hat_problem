import Levine.ChartWalshData.SignedPivot6_140Affine.Prefix008

namespace Levine.ChartWalshPrice.SignedPivot6_140

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 10 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 10 0 [0x71, 0x262], 8, ![
    ⟨extendPacket2 0xe4, extendPacket2 0x7908⟩,
    ⟨extendPacket2 0x108, extendPacket2 0x7980⟩,
    ⟨extendPacket2 0x71, extendPacket2 0x5501⟩,
    ⟨extendPacket2 0x1d2, extendPacket2 0x6102⟩,
    ⟨extendPacket2 0x60, extendPacket2 0x50⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x120⟩,
    ⟨extendPacket2 0x100, extendPacket2 0x600⟩,
    ⟨extendPacket2 0x250, extendPacket2 0x1844⟩], [
    ⟨16, [
      ⟨extendPacket2 0x108, extendPacket2 0x2, extendPacket2 0x6180⟩,
      ⟨extendPacket2 0x71, extendPacket2 0x4, extendPacket2 0x5500⟩,
      ⟨extendPacket2 0x95, extendPacket2 0x5, extendPacket2 0x2409⟩,
      ⟨extendPacket2 0x3e, extendPacket2 0xb, extendPacket2 0x208a⟩,
      ⟨extendPacket2 0x1a3, extendPacket2 0xc, extendPacket2 0x3003⟩], [
      ⟨0, 1, extendPacket2 0x408b⟩,
      ⟨0, 2, extendPacket2 0x67ab⟩,
      ⟨0, 3, extendPacket2 0x1ab⟩,
      ⟨1, 3, extendPacket2 0x1ab⟩,
      ⟨2, 3, extendPacket2 0x3007⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x4f, extendPacket2 0xf, extendPacket2 0x483⟩,
      ⟨extendPacket2 0x11, extendPacket2 0x14, extendPacket2 0x4411⟩,
      ⟨extendPacket2 0x5e, extendPacket2 0x1b, extendPacket2 0x4092⟩], [
      ⟨0, 1, extendPacket2 0x4807⟩,
      ⟨0, 2, extendPacket2 0x4721⟩,
      ⟨0, 3, extendPacket2 0x5921⟩,
      ⟨0, 4, extendPacket2 0x54⟩,
      ⟨0, 7, extendPacket2 0x973⟩,
      ⟨1, 2, extendPacket2 0xe8d⟩,
      ⟨1, 4, extendPacket2 0x1ff⟩,
      ⟨1, 7, extendPacket2 0x973⟩,
      ⟨2, 3, extendPacket2 0x1727⟩,
      ⟨2, 4, extendPacket2 0x655⟩,
      ⟨2, 7, extendPacket2 0x8d8⟩,
      ⟨3, 4, extendPacket2 0x1ff⟩,
      ⟨3, 7, extendPacket2 0x8d8⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_140

namespace Levine.ChartWalshPrice.SignedPivot6_140

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 6 140 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 6 140 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_140

namespace Levine.ChartWalshPrice.SignedPivot6_140

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 6 140 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_140

namespace Levine.ChartWalshPrice.SignedPivot6_140

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_140
