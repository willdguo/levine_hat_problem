import Levine.ChartWalshData.SignedPivot4_3431Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_3431

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3431


namespace Levine.ChartWalshPrice.SignedPivot4_3431

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3431 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3431


namespace Levine.ChartWalshPrice.SignedPivot4_3431

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3431 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xdc], 7, ![
    ⟨extendPacket0 0x91, extendPacket0 0x1441⟩,
    ⟨extendPacket0 0xe2, extendPacket0 0x2002⟩,
    ⟨extendPacket0 0xf4, extendPacket0 0x3e08⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x4604⟩,
    ⟨extendPacket0 0x20, extendPacket0 0x60⟩,
    ⟨extendPacket0 0x50, extendPacket0 0x710⟩,
    ⟨extendPacket0 0x88, extendPacket0 0x3e80⟩], [
    ⟨16, [
      ⟨extendPacket0 0x90, extendPacket0 0x28, extendPacket0 0x4114⟩,
      ⟨extendPacket0 0xe3, extendPacket0 0x2b, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0x70, extendPacket0 0x30, extendPacket0 0x660⟩,
      ⟨extendPacket0 0x3, extendPacket0 0x33, extendPacket0 0x33⟩,
      ⟨extendPacket0 0xed, extendPacket0 0x45, extendPacket0 0x1089⟩,
      ⟨extendPacket0 0xf, extendPacket0 0x47, extendPacket0 0x4b⟩,
      ⟨extendPacket0 0x2d, extendPacket0 0x4d, extendPacket0 0x285⟩], [
      ⟨0, 1, extendPacket0 0x1414⟩,
      ⟨0, 2, extendPacket0 0x1475⟩,
      ⟨0, 3, extendPacket0 0x4605⟩,
      ⟨0, 4, extendPacket0 0x61⟩,
      ⟨0, 5, extendPacket0 0x171⟩,
      ⟨0, 6, extendPacket0 0x1475⟩,
      ⟨1, 2, extendPacket0 0x208a⟩,
      ⟨1, 3, extendPacket0 0x4298⟩,
      ⟨1, 4, extendPacket0 0x20eb⟩,
      ⟨1, 5, extendPacket0 0x219a⟩,
      ⟨1, 6, extendPacket0 0x2216⟩,
      ⟨2, 3, extendPacket0 0x1215⟩,
      ⟨2, 4, extendPacket0 0x2417⟩,
      ⟨2, 5, extendPacket0 0x3003⟩,
      ⟨2, 6, extendPacket0 0x2417⟩,
      ⟨3, 5, extendPacket0 0x29c⟩,
      ⟨3, 6, extendPacket0 0x29c⟩,
      ⟨4, 5, extendPacket0 0x29c⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x19, extendPacket0 0x41, extendPacket0 0xa41⟩,
      ⟨extendPacket0 0x9e, extendPacket0 0x46, extendPacket0 0x208a⟩,
      ⟨extendPacket0 0x2f, extendPacket0 0x57, extendPacket0 0x3480⟩,
      ⟨extendPacket0 0x8a, extendPacket0 0x5a, extendPacket0 0x1860⟩,
      ⟨extendPacket0 0xd, extendPacket0 0x5d, extendPacket0 0x2d⟩,
      ⟨extendPacket0 0x7e, extendPacket0 0x5e, extendPacket0 0x606⟩], [
      ⟨0, 2, extendPacket0 0x3eeb⟩,
      ⟨0, 3, extendPacket0 0x2fd⟩,
      ⟨0, 4, extendPacket0 0x61⟩,
      ⟨0, 6, extendPacket0 0x29c⟩,
      ⟨1, 2, extendPacket0 0x888⟩,
      ⟨1, 3, extendPacket0 0x2216⟩,
      ⟨1, 4, extendPacket0 0x20eb⟩,
      ⟨2, 3, extendPacket0 0x3e8a⟩,
      ⟨2, 4, extendPacket0 0x8e9⟩,
      ⟨4, 6, extendPacket0 0x29c⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x16, extendPacket0 0x6, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x22, extendPacket0 0xa, extendPacket0 0x6006⟩,
      ⟨extendPacket0 0xe0, extendPacket0 0x18, extendPacket0 0x4224⟩,
      ⟨extendPacket0 0x14, extendPacket0 0x1c, extendPacket0 0x2828⟩], [
      ⟨0, 2, extendPacket0 0x660⟩,
      ⟨0, 3, extendPacket0 0x1688⟩,
      ⟨1, 2, extendPacket0 0x2a9e⟩,
      ⟨1, 3, extendPacket0 0x608e⟩,
      ⟨2, 3, extendPacket0 0x3e8a⟩,
      ⟨2, 4, extendPacket0 0x2aff⟩,
      ⟨3, 4, extendPacket0 0x4004⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x73, extendPacket0 0x3, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x87, extendPacket0 0x7, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x71, extendPacket0 0x19, extendPacket0 0x1221⟩,
      ⟨extendPacket0 0x85, extendPacket0 0x1d, extendPacket0 0x2828⟩], [
      ⟨0, 1, extendPacket0 0x1089⟩,
      ⟨0, 2, extendPacket0 0x660⟩,
      ⟨0, 3, extendPacket0 0x601⟩,
      ⟨0, 4, extendPacket0 0x1089⟩,
      ⟨1, 2, extendPacket0 0x2a9e⟩,
      ⟨2, 3, extendPacket0 0x3e8a⟩,
      ⟨2, 4, extendPacket0 0x2aff⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2, extendPacket0 0x1a, extendPacket0 0x606⟩,
      ⟨extendPacket0 0x23, extendPacket0 0x23, extendPacket0 0x303⟩,
      ⟨extendPacket0 0x86, extendPacket0 0x2e, extendPacket0 0x606⟩,
      ⟨extendPacket0 0x17, extendPacket0 0x2f, extendPacket0 0x303⟩], [
      ⟨0, 2, extendPacket0 0x601⟩,
      ⟨0, 3, extendPacket0 0x601⟩,
      ⟨1, 3, extendPacket0 0x208a⟩,
      ⟨1, 4, extendPacket0 0x208a⟩,
      ⟨1, 5, extendPacket0 0x208a⟩,
      ⟨2, 3, extendPacket0 0x2417⟩,
      ⟨2, 4, extendPacket0 0x2417⟩,
      ⟨2, 5, extendPacket0 0x2507⟩,
      ⟨3, 4, extendPacket0 0x29c⟩,
      ⟨3, 5, extendPacket0 0x38c⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x91, extendPacket0 0x1, extendPacket0 0x1441⟩,
      ⟨extendPacket0 0x1, extendPacket0 0x29, extendPacket0 0x550⟩,
      ⟨extendPacket0 0x84, extendPacket0 0x34, extendPacket0 0x1818⟩,
      ⟨extendPacket0 0x15, extendPacket0 0x35, extendPacket0 0x909⟩], [
      ⟨0, 2, extendPacket0 0x1a9d⟩,
      ⟨0, 3, extendPacket0 0x660⟩,
      ⟨0, 4, extendPacket0 0x1089⟩,
      ⟨0, 5, extendPacket0 0x1475⟩,
      ⟨2, 5, extendPacket0 0x110⟩,
      ⟨3, 5, extendPacket0 0x110⟩,
      ⟨4, 5, extendPacket0 0x110⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x72, extendPacket0 0x2a, extendPacket0 0x2112⟩,
      ⟨extendPacket0 0xe1, extendPacket0 0x31, extendPacket0 0x1111⟩,
      ⟨extendPacket0 0x88, extendPacket0 0x40, extendPacket0 0x3480⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0x5b, extendPacket0 0x483⟩], [
      ⟨0, 1, extendPacket0 0x2417⟩,
      ⟨0, 2, extendPacket0 0x2216⟩,
      ⟨0, 3, extendPacket0 0x601⟩,
      ⟨0, 4, extendPacket0 0x1414⟩,
      ⟨0, 5, extendPacket0 0x1199⟩,
      ⟨0, 6, extendPacket0 0x1089⟩,
      ⟨1, 4, extendPacket0 0x208a⟩,
      ⟨1, 5, extendPacket0 0x219a⟩,
      ⟨1, 6, extendPacket0 0x208a⟩,
      ⟨2, 3, extendPacket0 0x2802⟩,
      ⟨2, 4, extendPacket0 0x2216⟩,
      ⟨3, 5, extendPacket0 0x110⟩,
      ⟨3, 6, extendPacket0 0x888⟩,
      ⟨4, 5, extendPacket0 0x110⟩,
      ⟨4, 6, extendPacket0 0x29c⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3431


namespace Levine.ChartWalshPrice.SignedPivot4_3431

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3431 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3431 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3431
