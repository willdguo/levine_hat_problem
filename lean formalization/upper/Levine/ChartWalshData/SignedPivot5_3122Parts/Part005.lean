import Levine.ChartWalshData.SignedPivot5_3122Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_3122

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 3122 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3122


namespace Levine.ChartWalshPrice.SignedPivot5_3122

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3122 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 9 1 [0x7600b5, 0x1690169], 7, ![
    ⟨extendPacket0 0x1a201ea, extendPacket0 0x44223a82⟩,
    ⟨extendPacket0 0xb100f9, extendPacket0 0x57212981⟩,
    ⟨extendPacket0 0x800140, extendPacket0 0x2242104⟩,
    ⟨extendPacket0 0x15000d8, extendPacket0 0x21107c90⟩,
    ⟨extendPacket0 0x740048, extendPacket0 0x79087ea0⟩,
    ⟨extendPacket0 0xe000e0, extendPacket0 0x3400340⟩,
    ⟨extendPacket0 0x18801fc, extendPacket0 0x5d802488⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1220113, extendPacket0 0x50003, extendPacket0 0x6060303⟩,
      ⟨extendPacket0 0x310161, extendPacket0 0x6000e, extendPacket0 0x50055005⟩,
      ⟨extendPacket0 0x430048, extendPacket0 0xb0010, extendPacket0 0x30035280⟩,
      ⟨extendPacket0 0xc5003a, extendPacket0 0x12001d, extendPacket0 0x24090186⟩,
      ⟨extendPacket0 0x1670113, extendPacket0 0x130003, extendPacket0 0x42090000⟩], [
      ⟨0, 1, extendPacket0 0x17960327⟩,
      ⟨0, 2, extendPacket0 0x42ce1177⟩,
      ⟨0, 3, extendPacket0 0x21e6140a⟩,
      ⟨0, 4, extendPacket0 0x440816d3⟩,
      ⟨1, 2, extendPacket0 0x164f0145⟩,
      ⟨1, 3, extendPacket0 0x316f5147⟩,
      ⟨1, 4, extendPacket0 0x23840000⟩,
      ⟨2, 3, extendPacket0 0x408b⟩,
      ⟨2, 4, extendPacket0 0x145⟩,
      ⟨3, 4, extendPacket0 0x21c1408b⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1610021, extendPacket0 0xe000a, extendPacket0 0x50055500⟩,
      ⟨extendPacket0 0xc3001b, extendPacket0 0xf0017, extendPacket0 0x30034c80⟩,
      ⟨extendPacket0 0x450038, extendPacket0 0x160028, extendPacket0 0x28051980⟩,
      ⟨extendPacket0 0x370021, extendPacket0 0x1b000a, extendPacket0 0x48030000⟩], [
      ⟨0, 1, extendPacket0 0x11501ad8⟩,
      ⟨0, 2, extendPacket0 0x408b0888⟩,
      ⟨0, 3, extendPacket0 0x21c14c80⟩,
      ⟨0, 4, extendPacket0 0x48030888⟩,
      ⟨0, 5, extendPacket0 0x1801⟩,
      ⟨1, 2, extendPacket0 0x1d90000⟩,
      ⟨1, 3, extendPacket0 0x316f0000⟩,
      ⟨1, 4, extendPacket0 0x21e60000⟩,
      ⟨1, 5, extendPacket0 0x39c⟩,
      ⟨2, 3, extendPacket0 0x274408⟩,
      ⟨2, 4, extendPacket0 0x9760000⟩,
      ⟨3, 4, extendPacket0 0x39c04408⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1130183, extendPacket0 0x3001b, extendPacket0 0x3031111⟩,
      ⟨extendPacket0 0x600c1, extendPacket0 0x1d002a, extendPacket0 0x6061441⟩,
      ⟨extendPacket0 0x1810181, extendPacket0 0x2e002e, extendPacket0 0x5050550⟩], [
      ⟨0, 1, extendPacket0 0x442f225d⟩,
      ⟨0, 2, extendPacket0 0x272318⟩,
      ⟨0, 3, extendPacket0 0x2702d9⟩,
      ⟨0, 4, extendPacket0 0x45f61089⟩,
      ⟨0, 5, extendPacket0 0x4a41089⟩,
      ⟨1, 2, extendPacket0 0x27217a⟩,
      ⟨1, 3, extendPacket0 0x23a30000⟩,
      ⟨1, 4, extendPacket0 0x62d60145⟩,
      ⟨1, 5, extendPacket0 0x3bb0327⟩,
      ⟨2, 3, extendPacket0 0x438⟩,
      ⟨2, 4, extendPacket0 0x270000⟩,
      ⟨2, 5, extendPacket0 0x39c0262⟩,
      ⟨3, 4, extendPacket0 0x2d9⟩,
      ⟨3, 5, extendPacket0 0xbb⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3122


namespace Levine.ChartWalshPrice.SignedPivot5_3122

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3122 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3122 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3122


namespace Levine.ChartWalshPrice.SignedPivot5_3122

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 3122 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3122
