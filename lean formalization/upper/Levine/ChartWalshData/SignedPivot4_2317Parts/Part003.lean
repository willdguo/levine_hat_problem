import Levine.ChartWalshData.SignedPivot4_2317Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2317

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 2317 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2317 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2317


namespace Levine.ChartWalshPrice.SignedPivot4_2317

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2317


namespace Levine.ChartWalshPrice.SignedPivot4_2317

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2317 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2317


namespace Levine.ChartWalshPrice.SignedPivot4_2317

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2317 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x2a00180021001f], 7, ![
    ⟨extendPacket0 0xd10019008200d1, extendPacket0 0x34412ac106423441⟩,
    ⟨extendPacket0 0x9400820094004a, extendPacket0 0x18480642184818c2⟩,
    ⟨extendPacket0 0x4a005c00c80094, extendPacket0 0x18c206c81e801848⟩,
    ⟨extendPacket0 0xe8002000800020, extendPacket0 0x1ec4004460240044⟩,
    ⟨extendPacket0 0xf800f8007100f8, extendPacket0 0x1ed01ed054211ed0⟩,
    ⟨extendPacket0 0x6800a0009000a0, extendPacket0 0x7ee0606060306060⟩,
    ⟨extendPacket0 0xc000c000c000c0, extendPacket0 0x6100610061006100⟩], [
    ⟨16, [
      ⟨extendPacket0 0x39001900c800d1, extendPacket0 0x9000100040001, extendPacket0 0x2850a411e001441⟩,
      ⟨extendPacket0 0xa2005c003b0045, extendPacket0 0xc000400150005, extendPacket0 0x60604c844222409⟩,
      ⟨extendPacket0 0x3600390012000f, extendPacket0 0xe000900210007, extendPacket0 0xa0a028542423048⟩,
      ⟨extendPacket0 0x2900a2000400d1, extendPacket0 0x11000a00220001, extendPacket0 0x891060618600000⟩,
      ⟨extendPacket0 0x6c002600c800d1, extendPacket0 0x12001600040001, extendPacket0 0x6180a0a00000000⟩], [
      ⟨0, 1, extendPacket0 0x8880c413920⟩,
      ⟨0, 2, extendPacket0 0x88802820a0a1801⟩,
      ⟨0, 3, extendPacket0 0x6b702fd00000000⟩,
      ⟨0, 4, extendPacket0 0x4350a0a04b60000⟩,
      ⟨0, 5, extendPacket0 0x2820000⟩,
      ⟨1, 2, extendPacket0 0x83e041a180100ed⟩,
      ⟨1, 3, extendPacket0 0xc0b067e00000000⟩,
      ⟨1, 4, extendPacket0 0x83e00e604b60000⟩,
      ⟨1, 5, extendPacket0 0x18010000⟩,
      ⟨2, 3, extendPacket0 0x4fc000041200000⟩,
      ⟨2, 4, extendPacket0 0xc9086e00000483⟩,
      ⟨3, 4, extendPacket0 0x24b000041200000⟩,
      ⟨3, 5, extendPacket0 0x41200000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x4a00a40016002f, extendPacket0 0x400140003000f, extendPacket0 0x10c21818140a2409⟩,
      ⟨extendPacket0 0x260006004a0029, extendPacket0 0x16001e00050011, extendPacket0 0x12120c1210c22211⟩,
      ⟨extendPacket0 0x2d001f005c006c, extendPacket0 0x23001f00060014, extendPacket0 0x2a8348004c80618⟩,
      ⟨extendPacket0 0x4001e0016002f, extendPacket0 0x3200460003000f, extendPacket0 0x78208a00000000⟩], [
      ⟨0, 1, extendPacket0 0x140a2930004a2d55⟩,
      ⟨0, 2, extendPacket0 0x4fc0c740483293b⟩,
      ⟨0, 3, extendPacket0 0x2822bb20000352b⟩,
      ⟨0, 4, extendPacket0 0x104031a80000275f⟩,
      ⟨0, 5, extendPacket0 0xb6434400000000⟩,
      ⟨0, 6, extendPacket0 0x609800000000⟩,
      ⟨1, 2, extendPacket0 0xb60099108900ed⟩,
      ⟨1, 3, extendPacket0 0x483021b00001801⟩,
      ⟨1, 4, extendPacket0 0xc910f600000000⟩,
      ⟨1, 5, extendPacket0 0x234500000000⟩,
      ⟨1, 6, extendPacket0 0x7f00000000⟩,
      ⟨2, 3, extendPacket0 0x60100000000081a⟩,
      ⟨2, 4, extendPacket0 0x7f086e000002fd⟩,
      ⟨2, 5, extendPacket0 0xc9000000000000⟩,
      ⟨2, 6, extendPacket0 0x7f00000000⟩,
      ⟨3, 4, extendPacket0 0x24b101000000000⟩,
      ⟨3, 5, extendPacket0 0x24b000000000000⟩,
      ⟨4, 5, extendPacket0 0x7f000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xd100450002004a, extendPacket0 0x1000500090002, extendPacket0 0x14412409606010c2⟩,
      ⟨extendPacket0 0x45003f0014006a, extendPacket0 0x30017000a000a, extendPacket0 0x2409240960601806⟩,
      ⟨extendPacket0 0xf004500020009, extendPacket0 0x7000500090019, extendPacket0 0x30480000000008c4⟩], [
      ⟨0, 1, extendPacket0 0x180125dd14400888⟩,
      ⟨0, 2, extendPacket0 0x39200c7400000000⟩,
      ⟨0, 3, extendPacket0 0x60011064⟩,
      ⟨0, 4, extendPacket0 0x212110bc0000⟩,
      ⟨1, 2, extendPacket0 0xc9009900000000⟩,
      ⟨1, 3, extendPacket0 0x48300006001007f⟩,
      ⟨1, 4, extendPacket0 0x46504b60888⟩,
      ⟨2, 4, extendPacket0 0x86e00000000⟩,
      ⟨3, 4, extendPacket0 0xed⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2317
