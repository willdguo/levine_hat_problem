import Levine.ChartWalshData.SignedPivot3_592Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_592

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 2 0

def packet3 : Section.Packet :=
  ⟨2, masks 7 2 [0xa000a0065002b], 6, ![
    ⟨extendPacket3 0x51005100620059, extendPacket3 0x7b017b0149620481⟩,
    ⟨extendPacket3 0x3400340051003c, extendPacket3 0x792879287b0106a8⟩,
    ⟨extendPacket3 0x2a002a00080022, extendPacket3 0x18a218a27f806722⟩,
    ⟨extendPacket3 0x60006000600068, extendPacket3 0x2f042f042f045084⟩,
    ⟨extendPacket3 0x70007000340078, extendPacket3 0x2f102f1079285090⟩,
    ⟨extendPacket3 0x40004000700040, extendPacket3 0x2e402e402f102e40⟩], [
    ⟨16, [
      ⟨extendPacket3 0x21002100310031, extendPacket3 0x110011000a0009, extendPacket3 0x4411441150055005⟩,
      ⟨extendPacket3 0x15001500050003, extendPacket3 0x130013001a0015, extendPacket3 0x90909090c0c3333⟩,
      ⟨extendPacket3 0xb000b001a000e, extendPacket3 0x1500150025001e, extendPacket3 0x48304831980619e⟩,
      ⟨extendPacket3 0xe000e00180019, extendPacket3 0x1e001e002c0021, extendPacket3 0x198019807802a80⟩,
      ⟨extendPacket3 0xa000a001d0014, extendPacket3 0x2c002c0036002a, extendPacket3 0x1806180642092828⟩,
      ⟨extendPacket3 0x1000100310031, extendPacket3 0x390039000a0009, extendPacket3 0x5005500500000000⟩], [
      ⟨0, 1, extendPacket3 0x27f027f1b1c06b6⟩,
      ⟨0, 2, extendPacket3 0x10a310a34a81455f⟩,
      ⟨0, 3, extendPacket3 0x4d1f4d1f0900145f⟩,
      ⟨0, 4, extendPacket3 0x185418544814145f⟩,
      ⟨0, 5, extendPacket3 0x4d1f4d1f49a10a0a⟩,
      ⟨1, 2, extendPacket3 0x8dd08dd141d473f⟩,
      ⟨1, 3, extendPacket3 0x3480348438106b6⟩,
      ⟨1, 4, extendPacket3 0x13701370295069c⟩,
      ⟨1, 5, extendPacket3 0x137013710890abd⟩,
      ⟨2, 3, extendPacket3 0x4d604d610891116⟩,
      ⟨2, 4, extendPacket3 0x1370137050b40a1⟩,
      ⟨2, 5, extendPacket3 0x2a002a050b0000⟩,
      ⟨3, 4, extendPacket3 0x11d011d019f1014⟩,
      ⟨3, 5, extendPacket3 0xa0a⟩,
      ⟨4, 5, extendPacket3 0x2a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x2a002a0056001e, extendPacket3 0x4000400110006, extendPacket3 0x8a208a23048410a⟩,
      ⟨extendPacket3 0x1e001e003c0013, extendPacket3 0x600060014000d, extendPacket3 0x208a208a02a80303⟩,
      ⟨extendPacket3 0x1b001b000f001d, extendPacket3 0xd000d00170013, extendPacket3 0x4803480310c24209⟩,
      ⟨extendPacket3 0xf000f0012001e, extendPacket3 0x27002700210006, extendPacket3 0x3003300322220000⟩,
      ⟨extendPacket3 0x1400140056001e, extendPacket3 0x2a002a00110006, extendPacket3 0x5028502800000000⟩], [
      ⟨0, 1, extendPacket3 0x402340230362044b⟩,
      ⟨0, 2, extendPacket3 0x5028502802d7455f⟩,
      ⟨0, 3, extendPacket3 0xc0b0c0b4381044b⟩,
      ⟨0, 4, extendPacket3 0x2a044b⟩,
      ⟨0, 5, extendPacket3 0x651d651d002a0000⟩,
      ⟨1, 2, extendPacket3 0xa800a81688079e⟩,
      ⟨1, 3, extendPacket3 0x100b100b45800601⟩,
      ⟨1, 4, extendPacket3 0x2222062b⟩,
      ⟨1, 5, extendPacket3 0x11d011d22080000⟩,
      ⟨2, 3, extendPacket3 0x2a002a00000102⟩,
      ⟨2, 4, extendPacket3 0x2a40a1⟩,
      ⟨2, 5, extendPacket3 0x2a002a00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x310031000a003c, extendPacket3 0x90009000d0002, extendPacket3 0x50055005006602a8⟩,
      ⟨extendPacket3 0x500050007000d, extendPacket3 0xb000b0013000b, extendPacket3 0x5050505004b02a8⟩,
      ⟨extendPacket3 0x110011000d003c, extendPacket3 0x210021001e0002, extendPacket3 0x55005500002d0000⟩], [
      ⟨0, 1, extendPacket3 0x255025513eb024a⟩,
      ⟨0, 2, extendPacket3 0x362403c⟩,
      ⟨0, 3, extendPacket3 0x46084608415644c0⟩,
      ⟨0, 4, extendPacket3 0x117e0000⟩,
      ⟨0, 5, extendPacket3 0x571e571e00000000⟩,
      ⟨1, 2, extendPacket3 0x50b0000⟩,
      ⟨1, 3, extendPacket3 0x17171717441f062b⟩,
      ⟨2, 4, extendPacket3 0x2a0000⟩,
      ⟨3, 4, extendPacket3 0x19f0000⟩,
      ⟨3, 5, extendPacket3 0x601060100000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x400040008000a, extendPacket3 0x3200320004002c, extendPacket3 0x3048304866001860⟩,
      ⟨extendPacket3 0x1f001f00020004, extendPacket3 0x3f003f00090032, extendPacket3 0x3048304866001860⟩], [
      ⟨0, 1, extendPacket3 0x2a002a220804d6⟩,
      ⟨0, 2, extendPacket3 0x33343334471544c0⟩,
      ⟨0, 3, extendPacket3 0x2208220843815002⟩,
      ⟨0, 4, extendPacket3 0x14c2⟩,
      ⟨0, 5, extendPacket3 0x348034800000000⟩,
      ⟨1, 2, extendPacket3 0x11d011d22080461⟩,
      ⟨1, 3, extendPacket3 0x100b100b220810a3⟩,
      ⟨1, 4, extendPacket3 0x461⟩,
      ⟨1, 5, extendPacket3 0x840⟩,
      ⟨2, 3, extendPacket3 0x50b1089⟩,
      ⟨2, 5, extendPacket3 0x255025500000840⟩,
      ⟨3, 4, extendPacket3 0x1089⟩,
      ⟨3, 5, extendPacket3 0x348034800000840⟩,
      ⟨4, 5, extendPacket3 0x840⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_592


namespace Levine.ChartWalshPrice.SignedPivot3_592

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 592 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 592 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_592


namespace Levine.ChartWalshPrice.SignedPivot3_592

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 592 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_592


namespace Levine.ChartWalshPrice.SignedPivot3_592

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_592
