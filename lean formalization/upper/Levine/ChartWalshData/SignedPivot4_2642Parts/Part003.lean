import Levine.ChartWalshData.SignedPivot4_2642Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2642

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2642


namespace Levine.ChartWalshPrice.SignedPivot4_2642

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2642 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2642


namespace Levine.ChartWalshPrice.SignedPivot4_2642

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2642 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0xe200e200f2002200220052007100f2, 0x1d001d00a9007900bc00a500520069], 6, ![
    ⟨extendPacket0 0xb100b100f4005400190071005400f4, extendPacket0 0x7f017f0157087d482ac150217d485708⟩,
    ⟨extendPacket0 0x6c006c003100110054000800080031, extendPacket0 0x2980298550555417d487f807f805505⟩,
    ⟨extendPacket0 0x18001800e20080008800e2007100e2, extendPacket0 0x7f947f9449022a045584490250214902⟩,
    ⟨extendPacket0 0xe200e2009800e200e2007400e20090, extendPacket0 0x490249025590490249027d0c49022a10⟩,
    ⟨extendPacket0 0xc000c000c8009800900050005000c8, extendPacket0 0x2f202f2050a055902a100530053050a0⟩,
    ⟨extendPacket0 0xa000a000a000c800c800a0008000a8, extendPacket0 0x2a402a402a4050a050a02a402a0455c0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x270027001600110019000800080031, extendPacket0 0xf000f000500020001000200020002, extendPacket0 0x30303031e0041410a41078061800505⟩,
      ⟨extendPacket0 0x1d001d003c00b600b600050025003c, extendPacket0 0x13001300110009000a000900050011, extendPacket0 0x50285028052824423048050521210528⟩,
      ⟨extendPacket0 0xb400b4000d00270027000d002d000d, extendPacket0 0x1600160013000f000f000b00070013, extendPacket0 0x120c120c502803030a0a028540a1002d⟩,
      ⟨extendPacket0 0x5000500380018003f000800080031, extendPacket0 0x17001700280014001b000200020002, extendPacket0 0x50505054b0066003003000000000000⟩,
      ⟨extendPacket0 0x220022001600110019000800080031, extendPacket0 0x180018000500020001000200020002, extendPacket0 0x44224422000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x443e443e4368496718db46d32392163d⟩,
      ⟨0, 2, extendPacket0 0x17761776142066630a0a519421165500⟩,
      ⟨0, 3, extendPacket0 0x464f464f42c3045002fd00005c140000⟩,
      ⟨0, 4, extendPacket0 0x5125512544926c20284b000000005500⟩,
      ⟨0, 5, extendPacket0 0x4a310000000000000b900000⟩,
      ⟨1, 2, extendPacket0 0x34a034a0d400a4301ab5a0401ab0d10⟩,
      ⟨1, 3, extendPacket0 0x35603560000011b09150dc4061c0a0a⟩,
      ⟨1, 4, extendPacket0 0x2710271112200001b61000000001127⟩,
      ⟨1, 5, extendPacket0 0xa0a00000000000000000000⟩,
      ⟨2, 3, extendPacket0 0x13b013b0d40231301ab000051980000⟩,
      ⟨2, 4, extendPacket0 0x1019101900000a0a0000000000005149⟩,
      ⟨2, 5, extendPacket0 0xb11000000000b9000000000⟩,
      ⟨3, 4, extendPacket0 0x426a426a00000000010e000000000000⟩,
      ⟨3, 5, extendPacket0 0xb900b900000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xb100b100310036003e002100be0027, extendPacket0 0x100010002000d000e0011000b0007, extendPacket0 0x33003300050518066180111103484803⟩,
      ⟨extendPacket0 0x18001800270009001800290004001b, extendPacket0 0x40004000700160014001300110016, extendPacket0 0x7800780030328056180221100784803⟩,
      ⟨extendPacket0 0x3f003f00bf003f003e00ba000c0027, extendPacket0 0xb000b000f001b000e001600130007, extendPacket0 0x34803480060630030000330003300000⟩], [
      ⟨0, 1, extendPacket0 0x36a436a4112718372ab67237115b0353⟩,
      ⟨0, 2, extendPacket0 0x5020502000031670000519450025d12⟩,
      ⟨0, 3, extendPacket0 0x3628362806e10d4520bc000055480000⟩,
      ⟨0, 4, extendPacket0 0x1192112228ee000000480000⟩,
      ⟨1, 2, extendPacket0 0x2e102e1000508470000631511220d10⟩,
      ⟨1, 3, extendPacket0 0x2e102e101ae084741200000061c0a0a⟩,
      ⟨1, 4, extendPacket0 0x119200004b630031031e014b⟩,
      ⟨2, 3, extendPacket0 0x50221170000000051980000⟩,
      ⟨2, 4, extendPacket0 0x80e000000000000595b⟩,
      ⟨3, 4, extendPacket0 0x5020000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2642


namespace Levine.ChartWalshPrice.SignedPivot4_2642

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2642 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2642 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2642
