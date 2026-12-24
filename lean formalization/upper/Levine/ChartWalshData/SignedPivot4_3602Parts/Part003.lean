import Levine.ChartWalshData.SignedPivot4_3602Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_3602

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3602


namespace Levine.ChartWalshPrice.SignedPivot4_3602

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3602 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3602


namespace Levine.ChartWalshPrice.SignedPivot4_3602

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3602 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0xee00d6], 7, ![
    ⟨extendPacket0 0x1100b1, extendPacket0 0x55414421⟩,
    ⟨extendPacket0 0xe20042, extendPacket0 0x74026562⟩,
    ⟨extendPacket0 0x3400c8, extendPacket0 0x78086d80⟩,
    ⟨extendPacket0 0x480020, extendPacket0 0x7c840064⟩,
    ⟨extendPacket0 0x580034, extendPacket0 0x7c907808⟩,
    ⟨extendPacket0 0xa00090, extendPacket0 0x11601110⟩,
    ⟨extendPacket0 0xc000c0, extendPacket0 0x12001200⟩], [
    ⟨16, [
      ⟨extendPacket0 0xc700c8, extendPacket0 0x70004, extendPacket0 0x48036180⟩,
      ⟨extendPacket0 0x48008a, extendPacket0 0x80006, extendPacket0 0x4c8008a2⟩,
      ⟨extendPacket0 0x420034, extendPacket0 0x220010, extendPacket0 0x44227800⟩,
      ⟨extendPacket0 0x1b001a, extendPacket0 0x2b0026, extendPacket0 0x40a11122⟩], [
      ⟨0, 1, extendPacket0 0x56560000⟩,
      ⟨0, 2, extendPacket0 0x56374824⟩,
      ⟨0, 3, extendPacket0 0x1ec10000⟩,
      ⟨0, 4, extendPacket0 0x4824⟩,
      ⟨0, 5, extendPacket0 0x123f04a4⟩,
      ⟨1, 2, extendPacket0 0x41720ad⟩,
      ⟨1, 3, extendPacket0 0x8880000⟩,
      ⟨1, 4, extendPacket0 0x2825⟩,
      ⟨1, 5, extendPacket0 0x125e138a⟩,
      ⟨2, 3, extendPacket0 0x1a230000⟩,
      ⟨2, 4, extendPacket0 0x1b02⟩,
      ⟨2, 5, extendPacket0 0xc0b⟩,
      ⟨3, 5, extendPacket0 0x4e20000⟩,
      ⟨4, 5, extendPacket0 0x1b02⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xc60042, extendPacket0 0x1e0002, extendPacket0 0x1e4422⟩,
      ⟨extendPacket0 0xa001b, extendPacket0 0x2a000f, extendPacket0 0x1864422⟩,
      ⟨extendPacket0 0xcc0042, extendPacket0 0x340002, extendPacket0 0x1980000⟩], [
      ⟨0, 1, extendPacket0 0x17680046⟩,
      ⟨0, 2, extendPacket0 0x1404408⟩,
      ⟨0, 3, extendPacket0 0x138a40ea⟩,
      ⟨0, 4, extendPacket0 0x5a20000⟩,
      ⟨1, 2, extendPacket0 0xc0b0027⟩,
      ⟨1, 3, extendPacket0 0x8880483⟩,
      ⟨1, 4, extendPacket0 0x4170000⟩,
      ⟨1, 5, extendPacket0 0x125e0000⟩,
      ⟨2, 3, extendPacket0 0x16bc0000⟩,
      ⟨2, 5, extendPacket0 0x125e0000⟩,
      ⟨3, 4, extendPacket0 0x940000⟩,
      ⟨3, 5, extendPacket0 0x940000⟩,
      ⟨4, 5, extendPacket0 0x940000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x4900c7, extendPacket0 0x110013, extendPacket0 0x891004b⟩,
      ⟨extendPacket0 0xb000f, extendPacket0 0x330017, extendPacket0 0x891004b⟩], [
      ⟨0, 1, extendPacket0 0x610000⟩,
      ⟨0, 2, extendPacket0 0x4760027⟩,
      ⟨0, 5, extendPacket0 0x4170000⟩,
      ⟨1, 2, extendPacket0 0x1e342863⟩,
      ⟨1, 4, extendPacket0 0x942990⟩,
      ⟨1, 5, extendPacket0 0x16490000⟩,
      ⟨2, 4, extendPacket0 0x2118⟩,
      ⟨2, 5, extendPacket0 0x1a420000⟩,
      ⟨4, 5, extendPacket0 0x940000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x70001, extendPacket0 0x470029, extendPacket0 0x4b0055⟩,
      ⟨extendPacket0 0x4f00c9, extendPacket0 0x4f002d, extendPacket0 0x4b0055⟩], [
      ⟨0, 1, extendPacket0 0x16280000⟩,
      ⟨0, 2, extendPacket0 0x27⟩,
      ⟨0, 3, extendPacket0 0x16490000⟩,
      ⟨0, 5, extendPacket0 0x4a4⟩,
      ⟨1, 2, extendPacket0 0x1e34095c⟩,
      ⟨1, 3, extendPacket0 0xc0b0000⟩,
      ⟨1, 4, extendPacket0 0x1a90⟩,
      ⟨1, 5, extendPacket0 0x13ad⟩,
      ⟨2, 3, extendPacket0 0x16280027⟩,
      ⟨2, 5, extendPacket0 0x511⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3602


namespace Levine.ChartWalshPrice.SignedPivot4_3602

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3602 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3602 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3602
