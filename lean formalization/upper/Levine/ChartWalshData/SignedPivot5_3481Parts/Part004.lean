import Levine.ChartWalshData.SignedPivot5_3481Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_3481

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3481 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3481 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3481


namespace Levine.ChartWalshPrice.SignedPivot5_3481

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 3481 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3481


namespace Levine.ChartWalshPrice.SignedPivot5_3481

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

end Levine.ChartWalshPrice.SignedPivot5_3481


namespace Levine.ChartWalshPrice.SignedPivot5_3481

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 9 0 [0x75], 8, ![
    ⟨extendPacket1 0x162, extendPacket1 0x3702⟩,
    ⟨extendPacket1 0xf1, extendPacket1 0x5201⟩,
    ⟨extendPacket1 0x8, extendPacket1 0x7f80⟩,
    ⟨extendPacket1 0x100, extendPacket1 0x5004⟩,
    ⟨extendPacket1 0xd0, extendPacket1 0x710⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x620⟩,
    ⟨extendPacket1 0xe0, extendPacket1 0x740⟩,
    ⟨extendPacket1 0x174, extendPacket1 0x2908⟩], [
    ⟨16, [
      ⟨extendPacket1 0x6a, extendPacket1 0xd, extendPacket1 0x1806⟩,
      ⟨extendPacket1 0xb2, extendPacket1 0x19, extendPacket1 0x6006⟩,
      ⟨extendPacket1 0x13, extendPacket1 0x2b, extendPacket1 0x3300⟩,
      ⟨extendPacket1 0x11, extendPacket1 0x42, extendPacket1 0x4141⟩,
      ⟨extendPacket1 0x19, extendPacket1 0x46, extendPacket1 0xa41⟩], [
      ⟨0, 1, extendPacket1 0x67d4⟩,
      ⟨0, 2, extendPacket1 0x952⟩,
      ⟨0, 3, extendPacket1 0x329⟩,
      ⟨0, 4, extendPacket1 0x208a⟩,
      ⟨0, 5, extendPacket1 0x2150⟩,
      ⟨1, 2, extendPacket1 0xa7b⟩,
      ⟨1, 3, extendPacket1 0x5002⟩,
      ⟨1, 4, extendPacket1 0x5002⟩,
      ⟨1, 5, extendPacket1 0x1686⟩,
      ⟨1, 6, extendPacket1 0x43ac⟩,
      ⟨2, 3, extendPacket1 0x180f⟩,
      ⟨2, 6, extendPacket1 0x952⟩,
      ⟨3, 4, extendPacket1 0x1087⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x8, extendPacket1 0x4, extendPacket1 0x3300⟩,
      ⟨extendPacket1 0x21, extendPacket1 0x12, extendPacket1 0x1111⟩,
      ⟨extendPacket1 0x29, extendPacket1 0x16, extendPacket1 0x2211⟩], [
      ⟨0, 1, extendPacket1 0x3324⟩,
      ⟨0, 2, extendPacket1 0x1274⟩,
      ⟨0, 4, extendPacket1 0x300d⟩,
      ⟨1, 2, extendPacket1 0x329⟩,
      ⟨1, 4, extendPacket1 0x13ae⟩,
      ⟨2, 4, extendPacket1 0x115d⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x121, extendPacket1 0x1a, extendPacket1 0x505⟩,
      ⟨extendPacket1 0x1b, extendPacket1 0x2f, extendPacket1 0x483⟩,
      ⟨extendPacket1 0x3a, extendPacket1 0x3d, extendPacket1 0x186⟩], [
      ⟨0, 1, extendPacket1 0x5603⟩,
      ⟨0, 2, extendPacket1 0x175c⟩,
      ⟨0, 3, extendPacket1 0x43ac⟩,
      ⟨0, 4, extendPacket1 0x1686⟩,
      ⟨0, 5, extendPacket1 0x175c⟩,
      ⟨1, 2, extendPacket1 0x2f3⟩,
      ⟨1, 3, extendPacket1 0x1274⟩,
      ⟨1, 4, extendPacket1 0x329⟩,
      ⟨1, 5, extendPacket1 0x601⟩,
      ⟨2, 3, extendPacket1 0x115d⟩,
      ⟨2, 4, extendPacket1 0x1087⟩,
      ⟨3, 5, extendPacket1 0x1087⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3481
