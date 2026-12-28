import Levine.ChartWalshData.SignedPivot6_233TinyBatched.Batch001

namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 6 233 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns6 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 6 233 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 6 233 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 6 233 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 10 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 10 2 [0x1e201e201e201e2, 0x254023402550235], 8, ![
    ⟨extendPacket0 0x71007102710271, extendPacket0 0x550155012d012d01⟩,
    ⟨extendPacket0 0x8000800080008, extendPacket0 0x7f807f807f807f80⟩,
    ⟨extendPacket0 0x210021002100210, extendPacket0 0x7804780478047804⟩,
    ⟨extendPacket0 0x1d203d201d203d2, extendPacket0 0x6002180260021802⟩,
    ⟨extendPacket0 0x1e401e401e401e4, extendPacket0 0x7e087e087e087e08⟩,
    ⟨extendPacket0 0x120018001200180, extendPacket0 0x510062005100620⟩,
    ⟨extendPacket0 0x180014001800140, extendPacket0 0x620054006200540⟩,
    ⟨extendPacket0 0x340032003400320, extendPacket0 0x7d407d107d407d10⟩], [
    ⟨16, [
      ⟨extendPacket0 0x71007102710026, extendPacket0 0x100010001001c, extendPacket0 0x550055002d000606⟩,
      ⟨extendPacket0 0x7900790036002e, extendPacket0 0x300030018001e, extendPacket0 0x2a802a800a0a0186⟩,
      ⟨extendPacket0 0x3c201c2003e0023, extendPacket0 0xc000c001a0029, extendPacket0 0x18066006208a0303⟩,
      ⟨extendPacket0 0x4700260057002b, extendPacket0 0x19001c001d002b, extendPacket0 0x303180603030483⟩,
      ⟨extendPacket0 0x4f0057005f0026, extendPacket0 0x1b001d001f001c, extendPacket0 0x483030304830000⟩,
      ⟨extendPacket0 0x306005f02710026, extendPacket0 0x3c001f0001001c, extendPacket0 0x6006048300000000⟩], [
      ⟨0, 1, extendPacket0 0x7435246562a91f81⟩,
      ⟨0, 2, extendPacket0 0x49d24cfa05281cf8⟩,
      ⟨0, 3, extendPacket0 0x143444646de40000⟩,
      ⟨0, 4, extendPacket0 0x4436146628020000⟩,
      ⟨0, 5, extendPacket0 0x5002000000000000⟩,
      ⟨1, 2, extendPacket0 0x337a31d202a80be6⟩,
      ⟨1, 3, extendPacket0 0x49d231d200000000⟩,
      ⟨1, 4, extendPacket0 0xbb50be705280780⟩,
      ⟨1, 5, extendPacket0 0x1801000000000780⟩,
      ⟨2, 4, extendPacket0 0xa640a3600000000⟩,
      ⟨2, 5, extendPacket0 0x8cc000000000000⟩,
      ⟨3, 4, extendPacket0 0x22660a3600000000⟩,
      ⟨3, 5, extendPacket0 0x20ce000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x36002e00080008, extendPacket0 0x18001e00020002, extendPacket0 0x140a018607800780⟩,
      ⟨extendPacket0 0x3e004200610061, extendPacket0 0x1a002c00050005, extendPacket0 0x208a060605050505⟩,
      ⟨extendPacket0 0x83003300690069, extendPacket0 0x29002d00070007, extendPacket0 0x3003030302850285⟩,
      ⟨extendPacket0 0x2b003b00080008, extendPacket0 0x4b002f00020002, extendPacket0 0x483048300000000⟩], [
      ⟨0, 1, extendPacket0 0x269f1f811f811f81⟩,
      ⟨0, 2, extendPacket0 0x1cf81cf8⟩,
      ⟨0, 3, extendPacket0 0x19d000000000⟩,
      ⟨0, 4, extendPacket0 0x1434000000000000⟩,
      ⟨0, 5, extendPacket0 0x10cd000000000000⟩,
      ⟨0, 6, extendPacket0 0x651000000000000⟩,
      ⟨1, 2, extendPacket0 0xa360bb40be6⟩,
      ⟨1, 3, extendPacket0 0x1b7800000000⟩,
      ⟨1, 4, extendPacket0 0x20ce01d100000000⟩,
      ⟨1, 5, extendPacket0 0x1d100000000⟩,
      ⟨1, 6, extendPacket0 0x20ce000000000000⟩,
      ⟨2, 4, extendPacket0 0xa3600000000⟩,
      ⟨2, 5, extendPacket0 0x89e00000000⟩,
      ⟨3, 4, extendPacket0 0xa3600000000⟩,
      ⟨3, 5, extendPacket0 0x20ce089e00000000⟩,
      ⟨3, 6, extendPacket0 0x20ce000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8000803060279, extendPacket0 0x20002003c0003, extendPacket0 0x7800780001e5280⟩,
      ⟨extendPacket0 0x2610261030e0047, extendPacket0 0x50005003e0019, extendPacket0 0x5050505001e4209⟩,
      ⟨extendPacket0 0x26902690306004f, extendPacket0 0x70007003c001b, extendPacket0 0x285028500001089⟩], [
      ⟨0, 1, extendPacket0 0x1f811f817d281801⟩,
      ⟨0, 2, extendPacket0 0x1cf81cf819d00000⟩,
      ⟨0, 3, extendPacket0 0x61d019d0⟩,
      ⟨0, 5, extendPacket0 0x5280000⟩,
      ⟨1, 2, extendPacket0 0x13b413e6091c0000⟩,
      ⟨1, 3, extendPacket0 0x211e5be4⟩,
      ⟨1, 4, extendPacket0 0x52852aa⟩,
      ⟨1, 5, extendPacket0 0x3790000⟩,
      ⟨4, 5, extendPacket0 0x7800000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 6 233 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 6 233 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 6 233 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_233
