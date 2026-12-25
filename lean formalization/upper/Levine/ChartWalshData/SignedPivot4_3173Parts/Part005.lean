import Levine.ChartWalshData.SignedPivot4_3173Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_3173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3173 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3173


namespace Levine.ChartWalshPrice.SignedPivot4_3173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3173 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x340034003400340036003200610096, 0x680068006800680068006800960069], 6, ![
    ⟨extendPacket0 0xb900b900b900b900b900b900e200e2, extendPacket0 0xa100a100a100a100a100a149024902⟩,
    ⟨extendPacket0 0x4a004a004a004a00e2007400080099, extendPacket0 0x1ce21ce21ce21ce249027d087f8000c1⟩,
    ⟨extendPacket0 0xc800c800c800c800c800e200600048, extendPacket0 0x50845084508450845084490205647a84⟩,
    ⟨extendPacket0 0xdc00dc00dc00dc00dc00c800b10028, extendPacket0 0x28e828e828e828e828e850847f217fe0⟩,
    ⟨extendPacket0 0x700070007000700070007000740074, extendPacket0 0x570057005700570057005707d087d08⟩,
    ⟨extendPacket0 0x800080008000800080008000f000d8, extendPacket0 0x2a002a002a002a002a002a002f705090⟩], [
    ⟨16, [
      ⟨extendPacket0 0x710071007100710071000500080028, extendPacket0 0x50005000500050005000b00020008, extendPacket0 0x5005500550055005500505282a804c80⟩,
      ⟨extendPacket0 0x96009600960096002a00700014001b, extendPacket0 0xa000a000a000a000600100014000f, extendPacket0 0x140a140a140a140a1806055028284c80⟩,
      ⟨extendPacket0 0x2f002f002f002f002b0004001c0028, extendPacket0 0xb000b000b000b0013001200160008, extendPacket0 0x30033003300330034803007802a80000⟩,
      ⟨extendPacket0 0x140014001400140071000500080028, extendPacket0 0xc000c000c000c0005000b00020008, extendPacket0 0x50285028502850280000000000000000⟩,
      ⟨extendPacket0 0x700070007000700071000500080028, extendPacket0 0x100010001000100005000b00020008, extendPacket0 0x5500550055005500000000000000000⟩,
      ⟨extendPacket0 0x10001000100010071000500080028, extendPacket0 0x150015001500150005000b00020008, extendPacket0 0x550055005500550000000000000000⟩,
      ⟨extendPacket0 0x150015001500150071000500080028, extendPacket0 0x190019001900190005000b00020008, extendPacket0 0x21212121212121210000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x3b003b003b003b0a870418090441c0⟩,
      ⟨0, 2, extendPacket0 0x40b040b040b040b0103d000000004810⟩,
      ⟨0, 3, extendPacket0 0xb400b400b400b40000000000000449⟩,
      ⟨0, 4, extendPacket0 0x1fe01fe01fe01fe008d01ae09040000⟩,
      ⟨1, 2, extendPacket0 0x61006100610061508f000023a208fa⟩,
      ⟨1, 3, extendPacket0 0x361c361c361c361c0000041800000502⟩,
      ⟨1, 4, extendPacket0 0x4290429042904290a0a155e20990000⟩,
      ⟨2, 3, extendPacket0 0x408b408b408b408b0a33000000000449⟩,
      ⟨2, 4, extendPacket0 0xb400b400b400b4408b000009310000⟩,
      ⟨3, 4, extendPacket0 0x2323232323232323000011a202a40000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3173


namespace Levine.ChartWalshPrice.SignedPivot4_3173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3173 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3173 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3173


namespace Levine.ChartWalshPrice.SignedPivot4_3173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 3173 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3173
