import Levine.ChartWalshData.SignedPivot4_3305Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_3305

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 3305 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3305 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3305


namespace Levine.ChartWalshPrice.SignedPivot4_3305

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 3305 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3305


namespace Levine.ChartWalshPrice.SignedPivot4_3305

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3305


namespace Levine.ChartWalshPrice.SignedPivot4_3305

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 8 1 [0x9300d2], 7, ![
    ⟨extendPacket2 0x110091, extendPacket2 0x55417441⟩,
    ⟨extendPacket2 0xf40074, extendPacket2 0x5f087e08⟩,
    ⟨extendPacket2 0x80008, extendPacket2 0x7f807f80⟩,
    ⟨extendPacket2 0xe20062, extendPacket2 0x41026002⟩,
    ⟨extendPacket2 0x200020, extendPacket2 0x600060⟩,
    ⟨extendPacket2 0x400050, extendPacket2 0x6040610⟩,
    ⟨extendPacket2 0xd000c0, extendPacket2 0x27102704⟩], [
    ⟨16, [
      ⟨extendPacket2 0xf30008, extendPacket2 0x90004, extendPacket2 0x14413480⟩,
      ⟨extendPacket2 0x2700f3, extendPacket2 0x1b0009, extendPacket2 0xa0a1441⟩,
      ⟨extendPacket2 0x56001e, extendPacket2 0x2a000e, extendPacket2 0x1806208a⟩,
      ⟨extendPacket2 0x60008f, extendPacket2 0x30000f, extendPacket2 0x660004b⟩,
      ⟨extendPacket2 0x8d0008, extendPacket2 0x370004, extendPacket2 0x2d0000⟩], [
      ⟨0, 1, extendPacket2 0x1b6726ef⟩,
      ⟨0, 2, extendPacket2 0x61176d⟩,
      ⟨0, 3, extendPacket2 0x5673006⟩,
      ⟨0, 4, extendPacket2 0x5670000⟩,
      ⟨0, 5, extendPacket2 0x14750000⟩,
      ⟨0, 6, extendPacket2 0x50021590⟩,
      ⟨1, 2, extendPacket2 0x220c0184⟩,
      ⟨1, 3, extendPacket2 0x29c0601⟩,
      ⟨1, 4, extendPacket2 0xa750000⟩,
      ⟨1, 5, extendPacket2 0x8880000⟩,
      ⟨1, 6, extendPacket2 0x31821590⟩,
      ⟨2, 3, extendPacket2 0x29c⟩,
      ⟨2, 4, extendPacket2 0x610000⟩,
      ⟨2, 5, extendPacket2 0x3070000⟩,
      ⟨3, 4, extendPacket2 0x19b0000⟩,
      ⟨3, 5, extendPacket2 0x3070000⟩,
      ⟨3, 6, extendPacket2 0x438c0000⟩,
      ⟨4, 5, extendPacket2 0x29c0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1900e5, extendPacket2 0x50003, extendPacket2 0xa410a41⟩,
      ⟨extendPacket2 0x280016, extendPacket2 0x14000a, extendPacket2 0x1e000a0a⟩,
      ⟨extendPacket2 0x2f0087, extendPacket2 0x1f000b, extendPacket2 0x140a004b⟩,
      ⟨extendPacket2 0x8500e5, extendPacket2 0x330003, extendPacket2 0x2d0000⟩,
      ⟨extendPacket2 0x8200e5, extendPacket2 0x380003, extendPacket2 0x660000⟩], [
      ⟨0, 1, extendPacket2 0x1b670888⟩,
      ⟨0, 2, extendPacket2 0x610318⟩,
      ⟨0, 3, extendPacket2 0x11122473⟩,
      ⟨0, 4, extendPacket2 0x610000⟩,
      ⟨0, 5, extendPacket2 0x5670000⟩,
      ⟨0, 6, extendPacket2 0x50026180⟩,
      ⟨1, 2, extendPacket2 0x210b0000⟩,
      ⟨1, 3, extendPacket2 0x79a0c15⟩,
      ⟨1, 4, extendPacket2 0xa750000⟩,
      ⟨1, 5, extendPacket2 0x49d0000⟩,
      ⟨1, 6, extendPacket2 0x31820000⟩,
      ⟨2, 3, extendPacket2 0x3070318⟩,
      ⟨3, 4, extendPacket2 0x610000⟩,
      ⟨3, 5, extendPacket2 0x3070000⟩,
      ⟨3, 6, extendPacket2 0x438c6180⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x110028, extendPacket2 0x10014, extendPacket2 0x41411980⟩,
      ⟨extendPacket2 0x80024, extendPacket2 0x40022, extendPacket2 0x61801818⟩,
      ⟨extendPacket2 0x1e002c, extendPacket2 0xe0026, extendPacket2 0x208a0198⟩,
      ⟨extendPacket2 0xf0028, extendPacket2 0xf0014, extendPacket2 0x4b0000⟩], [
      ⟨0, 1, extendPacket2 0x2fd1414⟩,
      ⟨0, 2, extendPacket2 0x4171170c⟩,
      ⟨0, 3, extendPacket2 0x5670000⟩,
      ⟨0, 4, extendPacket2 0x1414⟩,
      ⟨0, 5, extendPacket2 0x1688⟩,
      ⟨0, 6, extendPacket2 0x438c1590⟩,
      ⟨1, 2, extendPacket2 0x20900e89⟩,
      ⟨1, 3, extendPacket2 0x6010000⟩,
      ⟨1, 4, extendPacket2 0xc15⟩,
      ⟨1, 5, extendPacket2 0x601⟩,
      ⟨1, 6, extendPacket2 0x1590⟩,
      ⟨2, 3, extendPacket2 0x20900000⟩,
      ⟨2, 4, extendPacket2 0x184⟩,
      ⟨2, 5, extendPacket2 0xb90⟩,
      ⟨3, 6, extendPacket2 0x438c0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xe50004, extendPacket2 0x30032, extendPacket2 0xa410078⟩,
      ⟨extendPacket2 0x16000c, extendPacket2 0xa0036, extendPacket2 0xa0a0078⟩,
      ⟨extendPacket2 0x70004, extendPacket2 0xb0032, extendPacket2 0x4b0000⟩], [
      ⟨0, 1, extendPacket2 0x8880000⟩,
      ⟨0, 2, extendPacket2 0x318⟩,
      ⟨0, 3, extendPacket2 0x5670000⟩,
      ⟨0, 5, extendPacket2 0x1688⟩,
      ⟨0, 6, extendPacket2 0x438c1590⟩,
      ⟨1, 2, extendPacket2 0x318⟩,
      ⟨1, 3, extendPacket2 0xc150000⟩,
      ⟨1, 5, extendPacket2 0x1e00⟩,
      ⟨1, 6, extendPacket2 0x1590⟩,
      ⟨2, 4, extendPacket2 0x61⟩,
      ⟨2, 5, extendPacket2 0xa14⟩,
      ⟨3, 6, extendPacket2 0x438c0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3305
