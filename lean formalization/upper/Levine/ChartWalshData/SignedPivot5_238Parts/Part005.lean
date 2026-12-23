import Levine.ChartWalshData.SignedPivot5_238Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_238

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 238 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_238


namespace Levine.ChartWalshPrice.SignedPivot5_238

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 238 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 9 2 [0x31003100310051, 0x12001200cc0062], 7, ![
    ⟨extendPacket0 0xc400c400f20084, extendPacket0 0x7e187e1860127e58⟩,
    ⟨extendPacket0 0x108010801cc0108, extendPacket0 0x548054802a985480⟩,
    ⟨extendPacket0 0x161016100590111, extendPacket0 0x7e057e052a917e51⟩,
    ⟨extendPacket0 0xf200f2003000d2, extendPacket0 0x6012601200146002⟩,
    ⟨extendPacket0 0x40004001480070, extendPacket0 0x40004054c00054⟩,
    ⟨extendPacket0 0x80008001880080, extendPacket0 0x620062052a00620⟩,
    ⟨extendPacket0 0x100010001000100, extendPacket0 0x2b002b002b002b00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x290029001f01b3, extendPacket0 0x160016001f001c, extendPacket0 0x20c120c124091806⟩,
      ⟨extendPacket0 0x1ba01ba0188003f, extendPacket0 0x1a001a0020001f, extendPacket0 0x2442244252800483⟩,
      ⟨extendPacket0 0x17e017e017a0004, extendPacket0 0x1b001b00210021, extendPacket0 0x4848484812125028⟩,
      ⟨extendPacket0 0x1f001f0044001d, extendPacket0 0x1f001f00220027, extendPacket0 0x4b004b601840a1⟩,
      ⟨extendPacket0 0x1be01be005b017c, extendPacket0 0x2b002b003d0033, extendPacket0 0x8a208a204830c0c⟩,
      ⟨extendPacket0 0xc000c0001f01b3, extendPacket0 0x300030001f001c, extendPacket0 0x660066000000000⟩,
      ⟨extendPacket0 0x320032001f01b3, extendPacket0 0x380038001f001c, extendPacket0 0x4242424200000000⟩], [
      ⟨0, 1, extendPacket0 0x4091409143bd0a3d⟩,
      ⟨0, 2, extendPacket0 0x4a904a921e25e96⟩,
      ⟨0, 3, extendPacket0 0x210b5da2⟩,
      ⟨0, 4, extendPacket0 0xe930e933182143d⟩,
      ⟨0, 5, extendPacket0 0x5da25da221140e94⟩,
      ⟨1, 2, extendPacket0 0x780078000e90000⟩,
      ⟨1, 3, extendPacket0 0x4b304b300e9408b⟩,
      ⟨1, 4, extendPacket0 0x4a904a9170904b4⟩,
      ⟨1, 5, extendPacket0 0x13a013a0108913a0⟩,
      ⟨2, 3, extendPacket0 0x210b210b0000001d⟩,
      ⟨2, 4, extendPacket0 0x1d⟩,
      ⟨2, 5, extendPacket0 0x1f0329⟩,
      ⟨3, 4, extendPacket0 0x1a001a0000001d⟩,
      ⟨3, 5, extendPacket0 0x329032900000000⟩,
      ⟨4, 5, extendPacket0 0x32903290780001d⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x69006900590019, extendPacket0 0x6000600040006, extendPacket0 0x285028522110891⟩,
      ⟨extendPacket0 0x5f005f00690056, extendPacket0 0xf000f000c0009, extendPacket0 0x1089108902851e00⟩,
      ⟨extendPacket0 0x2d002d01ba0178, extendPacket0 0x27002700110012, extendPacket0 0x2d002d34801414⟩,
      ⟨extendPacket0 0x17a017a01780069, extendPacket0 0x2a002a00180016, extendPacket0 0x1212121214140285⟩,
      ⟨extendPacket0 0x1b001b00590019, extendPacket0 0x2e002e00040006, extendPacket0 0x33003300000000⟩], [
      ⟨0, 1, extendPacket0 0x4091409140941e00⟩,
      ⟨0, 2, extendPacket0 0x32b432b421140a20⟩,
      ⟨0, 3, extendPacket0 0x62a962a900001e00⟩,
      ⟨0, 4, extendPacket0 0x353413a0⟩,
      ⟨0, 5, extendPacket0 0x1aa91aa900000000⟩,
      ⟨1, 2, extendPacket0 0xf60000⟩,
      ⟨1, 3, extendPacket0 0x4091409103c00000⟩,
      ⟨1, 4, extendPacket0 0x409404a9⟩,
      ⟨2, 3, extendPacket0 0x22222222001f0000⟩,
      ⟨2, 4, extendPacket0 0x1d⟩,
      ⟨2, 5, extendPacket0 0x90c090c00000000⟩,
      ⟨3, 4, extendPacket0 0x143f0000⟩,
      ⟨3, 5, extendPacket0 0x329032900000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x360036002f004f, extendPacket0 0x900090017000f, extendPacket0 0xa0a0a0a10891089⟩,
      ⟨extendPacket0 0x193019300460026, extendPacket0 0xc000c001b0019, extendPacket0 0x12121212140a140a⟩,
      ⟨extendPacket0 0x440044006b004b, extendPacket0 0x2100210035002e, extendPacket0 0x1818181804830483⟩], [
      ⟨0, 1, extendPacket0 0xf632ab⟩,
      ⟨0, 2, extendPacket0 0x13a013a000f6352b⟩,
      ⟨0, 3, extendPacket0 0x199a199a210b2116⟩,
      ⟨0, 4, extendPacket0 0x352b⟩,
      ⟨0, 5, extendPacket0 0x199a199a001f2116⟩,
      ⟨1, 2, extendPacket0 0x1f0000⟩,
      ⟨1, 3, extendPacket0 0x210b210b⟩,
      ⟨1, 4, extendPacket0 0x7800000⟩,
      ⟨1, 5, extendPacket0 0x780⟩,
      ⟨2, 3, extendPacket0 0x1a001a00002116⟩,
      ⟨2, 4, extendPacket0 0x14200000⟩,
      ⟨2, 5, extendPacket0 0x1f001d⟩,
      ⟨3, 4, extendPacket0 0x1420210b⟩,
      ⟨3, 5, extendPacket0 0x210b⟩,
      ⟨4, 5, extendPacket0 0x7800000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_238


namespace Levine.ChartWalshPrice.SignedPivot5_238

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 238 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 238 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_238


namespace Levine.ChartWalshPrice.SignedPivot5_238

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 238 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_238
