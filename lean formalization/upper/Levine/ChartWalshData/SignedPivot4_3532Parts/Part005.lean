import Levine.ChartWalshData.SignedPivot4_3532Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 3532 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3532 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3532


namespace Levine.ChartWalshPrice.SignedPivot4_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3532


namespace Levine.ChartWalshPrice.SignedPivot4_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3532 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3532


namespace Levine.ChartWalshPrice.SignedPivot4_3532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3532 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0xb700b700f10011, 0xe900e9005400de], 6, ![
    ⟨extendPacket0 0x2a002a00a2002a, extendPacket0 0x1982198260061982⟩,
    ⟨extendPacket0 0x190019000800a4, extendPacket0 0x2ac12ac17f807e18⟩,
    ⟨extendPacket0 0xe800e800710071, extendPacket0 0x78c478c454015401⟩,
    ⟨extendPacket0 0x98009800340088, extendPacket0 0x7990799078087984⟩,
    ⟨extendPacket0 0x5c005c00f00068, extendPacket0 0x6c806c807507ec0⟩,
    ⟨extendPacket0 0xa000a000a000c0, extendPacket0 0x660066006600720⟩], [
    ⟨16, [
      ⟨extendPacket0 0xf100f100a2002a, extendPacket0 0x6000600010001, extendPacket0 0x5005500560061980⟩,
      ⟨extendPacket0 0x1f001f00080019, extendPacket0 0x1f001f00020014, extendPacket0 0x304830484b002a80⟩,
      ⟨extendPacket0 0xa000a00045006e, extendPacket0 0x200020000c001b, extendPacket0 0x66006602409001e⟩,
      ⟨extendPacket0 0x62006200f00064, extendPacket0 0x25002500100022, extendPacket0 0x606060605501818⟩,
      ⟨extendPacket0 0xb000b00660015, extendPacket0 0x2b002b00190026, extendPacket0 0x480348030a142d00⟩,
      ⟨extendPacket0 0x14001400170062, extendPacket0 0x340034001d0029, extendPacket0 0x28282828004b0606⟩], [
      ⟨0, 1, extendPacket0 0xbb30bb3660000de⟩,
      ⟨0, 2, extendPacket0 0x486e486e243b1d88⟩,
      ⟨0, 3, extendPacket0 0x388b388b088e0000⟩,
      ⟨0, 4, extendPacket0 0x1c291c29007609ae⟩,
      ⟨0, 5, extendPacket0 0x13c7⟩,
      ⟨1, 2, extendPacket0 0x9f009f00001e00⟩,
      ⟨1, 3, extendPacket0 0x210721072e0306df⟩,
      ⟨1, 4, extendPacket0 0x42804280320223c⟩,
      ⟨1, 5, extendPacket0 0x24cf24cf0000231a⟩,
      ⟨2, 3, extendPacket0 0x408b408b00000000⟩,
      ⟨2, 4, extendPacket0 0x601060104c10000⟩,
      ⟨2, 5, extendPacket0 0x40e640e600000000⟩,
      ⟨3, 4, extendPacket0 0x6d006d08f80126⟩,
      ⟨3, 5, extendPacket0 0xc6⟩,
      ⟨4, 5, extendPacket0 0x6d006d00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x190019006e0006, extendPacket0 0x20002001b000b, extendPacket0 0x2a802a80208a1e00⟩,
      ⟨extendPacket0 0x690069001f0068, extendPacket0 0xe000e001f0010, extendPacket0 0x285028504832a80⟩,
      ⟨extendPacket0 0x6f006f0015001f, extendPacket0 0x130013003c001f, extendPacket0 0x3003300324093480⟩,
      ⟨extendPacket0 0x60006006e0006, extendPacket0 0x1d001d001b000b, extendPacket0 0x1806180600000000⟩], [
      ⟨0, 1, extendPacket0 0x18f318f36c383a25⟩,
      ⟨0, 2, extendPacket0 0x189e189e408b0888⟩,
      ⟨0, 3, extendPacket0 0x388b388b08880888⟩,
      ⟨0, 4, extendPacket0 0x8e508e500001801⟩,
      ⟨1, 2, extendPacket0 0x6d006d75a93c24⟩,
      ⟨1, 3, extendPacket0 0x2290229143822e2⟩,
      ⟨1, 4, extendPacket0 0x20e720e700000601⟩,
      ⟨1, 5, extendPacket0 0x28020000⟩,
      ⟨2, 3, extendPacket0 0x14380000⟩,
      ⟨2, 4, extendPacket0 0x244024401e00000⟩,
      ⟨2, 5, extendPacket0 0x4c10000⟩,
      ⟨3, 5, extendPacket0 0x8880000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x2a002a003400a2, extendPacket0 0x1000100080009, extendPacket0 0x1980198078006006⟩,
      ⟨extendPacket0 0x5c005c000a008e, extendPacket0 0x10001000230003, extendPacket0 0x4c804c808a24092⟩,
      ⟨extendPacket0 0x450045006400d5, extendPacket0 0x12001200380006, extendPacket0 0x2409240928282211⟩,
      ⟨extendPacket0 0x120012001d005d, extendPacket0 0x290029003e000e, extendPacket0 0x4242424210890285⟩,
      ⟨extendPacket0 0x64006400db00a2, extendPacket0 0x38003800070009, extendPacket0 0x7800780048030000⟩,
      ⟨extendPacket0 0x330033003400a2, extendPacket0 0x3000300080009, extendPacket0 0x303030300000000⟩], [
      ⟨0, 1, extendPacket0 0x31e331e361912092⟩,
      ⟨0, 2, extendPacket0 0x40794079408b0000⟩,
      ⟨0, 3, extendPacket0 0x388b388b600100c6⟩,
      ⟨0, 4, extendPacket0 0x10e410e401e00000⟩,
      ⟨0, 5, extendPacket0 0x189e189e20fa0000⟩,
      ⟨1, 2, extendPacket0 0x1252125215a82054⟩,
      ⟨1, 3, extendPacket0 0x22ce22ce25ab66c6⟩,
      ⟨1, 4, extendPacket0 0xc3f0c3f2ac20000⟩,
      ⟨1, 5, extendPacket0 0x22ce22ce17680000⟩,
      ⟨2, 3, extendPacket0 0xc3904af⟩,
      ⟨2, 4, extendPacket0 0x4250425011690000⟩,
      ⟨2, 5, extendPacket0 0x4c10000⟩,
      ⟨3, 4, extendPacket0 0x1e00000⟩,
      ⟨3, 5, extendPacket0 0x700000⟩,
      ⟨4, 5, extendPacket0 0x3200000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x810081003c0013, extendPacket0 0xa000a000a002d, extendPacket0 0x1111111107800303⟩,
      ⟨extendPacket0 0x5a005a0002000c, extendPacket0 0xd000d00210032, extendPacket0 0x1806180666000780⟩,
      ⟨extendPacket0 0x430043009e005b, extendPacket0 0xf000f000b0005, extendPacket0 0x22112211208a0483⟩,
      ⟨extendPacket0 0x760076004d0013, extendPacket0 0x110011000e002d, extendPacket0 0xa0a0a0a42090000⟩,
      ⟨extendPacket0 0x9e009e00230013, extendPacket0 0x1500150015002d, extendPacket0 0x210c210c03030000⟩], [
      ⟨0, 1, extendPacket0 0x1089108945aa25c5⟩,
      ⟨0, 2, extendPacket0 0x19131913408b0888⟩,
      ⟨0, 3, extendPacket0 0x99a099a408b216a⟩,
      ⟨0, 4, extendPacket0 0x1120112208a0388⟩,
      ⟨0, 5, extendPacket0 0x600100c6⟩,
      ⟨1, 2, extendPacket0 0x2db02db11190a26⟩,
      ⟨1, 3, extendPacket0 0x232e232e35220601⟩,
      ⟨1, 4, extendPacket0 0x2a462a4633230601⟩,
      ⟨1, 5, extendPacket0 0x6010000⟩,
      ⟨2, 3, extendPacket0 0x9f009f10890469⟩,
      ⟨2, 4, extendPacket0 0x6d006d10890000⟩,
      ⟨2, 5, extendPacket0 0x54f⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0xd000d00a0000a, extendPacket0 0x36003600200039, extendPacket0 0x285028506601806⟩,
      ⟨extendPacket0 0xc200c2006c00ff, extendPacket0 0x50005003a0007, extendPacket0 0x6006600604b03003⟩,
      ⟨extendPacket0 0xdb00db007900f9, extendPacket0 0x700070006000c, extendPacket0 0x30303032a802805⟩,
      ⟨extendPacket0 0x98009800f8000a, extendPacket0 0x8000800120039, extendPacket0 0x6180618028500000⟩], [
      ⟨0, 1, extendPacket0 0x23432343000024e3⟩,
      ⟨0, 2, extendPacket0 0x41f441f4000004af⟩,
      ⟨0, 3, extendPacket0 0x18d018d0000104f⟩,
      ⟨0, 4, extendPacket0 0x1927⟩,
      ⟨0, 5, extendPacket0 0x18c7⟩,
      ⟨1, 2, extendPacket0 0x22ce22ce2ab21801⟩,
      ⟨1, 3, extendPacket0 0x208a208a04b124e3⟩,
      ⟨1, 4, extendPacket0 0x6f306f32cc30000⟩,
      ⟨1, 5, extendPacket0 0x601060102b00000⟩,
      ⟨2, 3, extendPacket0 0x408b408b000004af⟩,
      ⟨2, 4, extendPacket0 0x244024400000000⟩,
      ⟨2, 5, extendPacket0 0x9f009f00000000⟩,
      ⟨3, 4, extendPacket0 0x700126⟩,
      ⟨3, 5, extendPacket0 0x7000c6⟩,
      ⟨4, 5, extendPacket0 0x700000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3532
