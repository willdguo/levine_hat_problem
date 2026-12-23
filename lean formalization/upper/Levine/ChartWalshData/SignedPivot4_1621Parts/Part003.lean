import Levine.ChartWalshData.SignedPivot4_1621Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_1621

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1621


namespace Levine.ChartWalshPrice.SignedPivot4_1621

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1621 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1621


namespace Levine.ChartWalshPrice.SignedPivot4_1621

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1621 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0xf600f600f600b2, 0x1b001b00b80044], 6, ![
    ⟨extendPacket0 0x31003100310031, extendPacket0 0x5501550155015501⟩,
    ⟨extendPacket0 0xd200d200d20008, extendPacket0 0xa420a420a427f80⟩,
    ⟨extendPacket0 0x98009800900012, extendPacket0 0x1984198466046662⟩,
    ⟨extendPacket0 0xe400e400e40090, extendPacket0 0x1408140814086604⟩,
    ⟨extendPacket0 0xa000a000a000e4, extendPacket0 0x6650665066501408⟩,
    ⟨extendPacket0 0xc000c000c800a0, extendPacket0 0x6c206c2013a06650⟩], [
    ⟨16, [
      ⟨extendPacket0 0x98009800900008, extendPacket0 0x4000400040002, extendPacket0 0x1980198066000780⟩,
      ⟨extendPacket0 0x4a004a00420023, extendPacket0 0x6000600060005, extendPacket0 0x186018624420303⟩,
      ⟨extendPacket0 0x700070007002b, extendPacket0 0xb000b000b0007, extendPacket0 0x4803480342420483⟩,
      ⟨extendPacket0 0x4d004d00900008, extendPacket0 0xd000d00040002, extendPacket0 0x5005500500000000⟩], [
      ⟨0, 1, extendPacket0 0x4817481743020181⟩,
      ⟨0, 2, extendPacket0 0x5405540544080788⟩,
      ⟨0, 4, extendPacket0 0x56e0000⟩,
      ⟨1, 2, extendPacket0 0x9a709a7245b0296⟩,
      ⟨1, 3, extendPacket0 0x826082600520000⟩,
      ⟨1, 5, extendPacket0 0x3450000⟩,
      ⟨2, 3, extendPacket0 0x1434143442230000⟩,
      ⟨2, 4, extendPacket0 0x62b0000⟩,
      ⟨4, 5, extendPacket0 0x3450000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1621


namespace Levine.ChartWalshPrice.SignedPivot4_1621

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 1621 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1621 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1621
