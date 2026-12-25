import Levine.ChartWalshData.SignedPivot5_2498Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_2498

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 2498 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2498


namespace Levine.ChartWalshPrice.SignedPivot5_2498

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2498 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 9 2 [0x12001201a10171, 0x17501a500120012], 7, ![
    ⟨extendPacket0 0x1e101e101840084, extendPacket0 0x2805280504485048⟩,
    ⟨extendPacket0 0x1c801c801c801c8, extendPacket0 0x280028002800280⟩,
    ⟨extendPacket0 0xb200b200b201e1, extendPacket0 0x4e024e024e022805⟩,
    ⟨extendPacket0 0x184008401e100b2, extendPacket0 0x448504828054e02⟩,
    ⟨extendPacket0 0x1a00120012001a0, extendPacket0 0x7c60545054507c60⟩,
    ⟨extendPacket0 0x12000a000a00120, extendPacket0 0x5450286028605450⟩,
    ⟨extendPacket0 0x1c001c001c001c0, extendPacket0 0x7d007d007d007d00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x17a01e101200029, extendPacket0 0x6000100100006, extendPacket0 0x4c80280550500285⟩,
      ⟨extendPacket0 0x4c017a01240153, extendPacket0 0xa00060021000c, extendPacket0 0x4c84c8028280606⟩,
      ⟨extendPacket0 0x2401200012001f, extendPacket0 0x1800100024000f, extendPacket0 0x2828505060600483⟩,
      ⟨extendPacket0 0xd006c00040029, extendPacket0 0x1b001a00310006, extendPacket0 0x1089061818180000⟩,
      ⟨extendPacket0 0x15e013f01200029, extendPacket0 0x1e001f00100006, extendPacket0 0x208a600600000000⟩,
      ⟨extendPacket0 0x120001201200029, extendPacket0 0x20002400100006, extendPacket0 0x5050424200000000⟩,
      ⟨extendPacket0 0x1b000d01200029, extendPacket0 0x37002b00100006, extendPacket0 0x33108900000000⟩], [
      ⟨0, 1, extendPacket0 0x2a802a8500000282⟩,
      ⟨0, 2, extendPacket0 0x23a323a648310923⟩,
      ⟨0, 3, extendPacket0 0x95b787d28020e93⟩,
      ⟨0, 4, extendPacket0 0x11302124507a0000⟩,
      ⟨0, 5, extendPacket0 0x95b095b05620000⟩,
      ⟨1, 2, extendPacket0 0x4408028200000926⟩,
      ⟨1, 3, extendPacket0 0x7b813e200000e93⟩,
      ⟨1, 4, extendPacket0 0x1130007800000000⟩,
      ⟨1, 5, extendPacket0 0x78028200000000⟩,
      ⟨2, 3, extendPacket0 0xe9b051200000005⟩,
      ⟨2, 4, extendPacket0 0xc61468a48490000⟩,
      ⟨2, 5, extendPacket0 0x4d53095b65290000⟩,
      ⟨3, 4, extendPacket0 0x1d29507a00000000⟩,
      ⟨3, 5, extendPacket0 0x542595900000000⟩,
      ⟨4, 5, extendPacket0 0x1130000011100000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1e1002901360124, extendPacket0 0x1000300050011, extendPacket0 0x280502850a0a2828⟩,
      ⟨extendPacket0 0x2901530016013b, extendPacket0 0x300050015001e, extendPacket0 0x28506060a0a08a2⟩,
      ⟨extendPacket0 0x153001f0136013f, extendPacket0 0x5000f0005002f, extendPacket0 0x600604830000208a⟩,
      ⟨extendPacket0 0x136002901360124, extendPacket0 0xc000300050011, extendPacket0 0x4242000000000000⟩,
      ⟨extendPacket0 0x13b002901360124, extendPacket0 0x17000300050011, extendPacket0 0x8c4000000000000⟩], [
      ⟨0, 1, extendPacket0 0x9230926000002fa⟩,
      ⟨0, 2, extendPacket0 0x6bb2000544700078⟩,
      ⟨0, 3, extendPacket0 0x92300000eeb⟩,
      ⟨0, 4, extendPacket0 0x95e00004408413a⟩,
      ⟨0, 5, extendPacket0 0x4408⟩,
      ⟨1, 2, extendPacket0 0x7b80eb300002802⟩,
      ⟨1, 3, extendPacket0 0x542028200000000⟩,
      ⟨1, 4, extendPacket0 0x2820000000002fa⟩,
      ⟨1, 5, extendPacket0 0x282⟩,
      ⟨2, 3, extendPacket0 0x46f20eb300000000⟩,
      ⟨2, 4, extendPacket0 0x7c000000ec3287a⟩,
      ⟨2, 5, extendPacket0 0x2802⟩,
      ⟨3, 4, extendPacket0 0x542000000006bba⟩,
      ⟨3, 5, extendPacket0 0x4ae3⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2498


namespace Levine.ChartWalshPrice.SignedPivot5_2498

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2498 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2498 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2498


namespace Levine.ChartWalshPrice.SignedPivot5_2498

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 2498 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2498
