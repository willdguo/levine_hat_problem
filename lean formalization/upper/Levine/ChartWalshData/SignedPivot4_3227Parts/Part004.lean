import Levine.ChartWalshData.SignedPivot4_3227Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_3227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3227 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3227


namespace Levine.ChartWalshPrice.SignedPivot4_3227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3227 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x14], 7, ![
    ⟨extendPacket0 0x55, extendPacket0 0x2819⟩,
    ⟨extendPacket0 0x16, extendPacket0 0x1e0a⟩,
    ⟨extendPacket0 0x88, extendPacket0 0x1c80⟩,
    ⟨extendPacket0 0x34, extendPacket0 0x780c⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x6620⟩,
    ⟨extendPacket0 0xe0, extendPacket0 0x6640⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x6300⟩], [
    ⟨16, [
      ⟨extendPacket0 0x16, extendPacket0 0x2, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0xdd, extendPacket0 0x5, extendPacket0 0x2409⟩,
      ⟨extendPacket0 0x61, extendPacket0 0x9, extendPacket0 0x5005⟩,
      ⟨extendPacket0 0x22, extendPacket0 0xa, extendPacket0 0x6006⟩], [
      ⟨0, 1, extendPacket0 0x888⟩,
      ⟨0, 2, extendPacket0 0x2d0f⟩,
      ⟨0, 3, extendPacket0 0x7087⟩,
      ⟨1, 2, extendPacket0 0xc65⟩,
      ⟨1, 3, extendPacket0 0x7087⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xb, extendPacket0 0x17, extendPacket0 0xc21⟩,
      ⟨extendPacket0 0x7c, extendPacket0 0x1c, extendPacket0 0x2a8⟩,
      ⟨extendPacket0 0x29, extendPacket0 0x1d, extendPacket0 0x285⟩,
      ⟨extendPacket0 0xd4, extendPacket0 0x28, extendPacket0 0xc0c⟩], [
      ⟨0, 1, extendPacket0 0x2165⟩,
      ⟨0, 2, extendPacket0 0x4e2⟩,
      ⟨0, 3, extendPacket0 0x887⟩,
      ⟨0, 4, extendPacket0 0xbea⟩,
      ⟨0, 5, extendPacket0 0x888⟩,
      ⟨1, 2, extendPacket0 0xc65⟩,
      ⟨1, 3, extendPacket0 0x780⟩,
      ⟨1, 4, extendPacket0 0x4ed⟩,
      ⟨1, 5, extendPacket0 0x2588⟩,
      ⟨2, 3, extendPacket0 0xf⟩,
      ⟨3, 4, extendPacket0 0x36d⟩,
      ⟨3, 5, extendPacket0 0xf⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x9, extendPacket0 0x2d, extendPacket0 0x2805⟩,
      ⟨extendPacket0 0x14, extendPacket0 0x38, extendPacket0 0x2828⟩,
      ⟨extendPacket0 0xdf, extendPacket0 0x3f, extendPacket0 0x2d⟩], [
      ⟨0, 1, extendPacket0 0x4ed⟩,
      ⟨0, 2, extendPacket0 0x2d00⟩,
      ⟨0, 4, extendPacket0 0x29ed⟩,
      ⟨1, 2, extendPacket0 0x36d⟩,
      ⟨1, 3, extendPacket0 0x2165⟩,
      ⟨1, 4, extendPacket0 0x2165⟩,
      ⟨2, 4, extendPacket0 0x362⟩,
      ⟨3, 4, extendPacket0 0xf⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xd6, extendPacket0 0x12, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0x1d, extendPacket0 0x15, extendPacket0 0x5028⟩], [
      ⟨0, 1, extendPacket0 0xf08⟩,
      ⟨0, 2, extendPacket0 0xc6a⟩,
      ⟨0, 3, extendPacket0 0x51e2⟩,
      ⟨0, 4, extendPacket0 0x362⟩,
      ⟨1, 2, extendPacket0 0x1b6c⟩,
      ⟨1, 3, extendPacket0 0x6001⟩,
      ⟨1, 4, extendPacket0 0x2165⟩,
      ⟨2, 3, extendPacket0 0x416b⟩,
      ⟨2, 4, extendPacket0 0x362⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2b, extendPacket0 0x27, extendPacket0 0x483⟩,
      ⟨extendPacket0 0x1f, extendPacket0 0x2f, extendPacket0 0x483⟩], [
      ⟨0, 1, extendPacket0 0x31ec⟩,
      ⟨0, 3, extendPacket0 0x1089⟩,
      ⟨1, 3, extendPacket0 0x216a⟩,
      ⟨2, 3, extendPacket0 0x4e2⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xc0, extendPacket0 0x10, extendPacket0 0x6600⟩,
      ⟨extendPacket0 0x8, extendPacket0 0x44, extendPacket0 0x6600⟩], [
      ⟨0, 1, extendPacket0 0x2d00⟩,
      ⟨0, 2, extendPacket0 0x2d00⟩,
      ⟨0, 4, extendPacket0 0x2208⟩,
      ⟨0, 6, extendPacket0 0x2208⟩,
      ⟨1, 2, extendPacket0 0xf08⟩,
      ⟨1, 4, extendPacket0 0x780⟩,
      ⟨1, 6, extendPacket0 0x26e5⟩,
      ⟨2, 3, extendPacket0 0x416b⟩,
      ⟨3, 4, extendPacket0 0x4209⟩,
      ⟨3, 6, extendPacket0 0x4209⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3227


namespace Levine.ChartWalshPrice.SignedPivot4_3227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3227 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3227 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3227


namespace Levine.ChartWalshPrice.SignedPivot4_3227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 3227 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3227
