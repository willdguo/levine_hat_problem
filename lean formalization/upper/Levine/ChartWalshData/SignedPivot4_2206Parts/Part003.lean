import Levine.ChartWalshData.SignedPivot4_2206Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2206

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2206


namespace Levine.ChartWalshPrice.SignedPivot4_2206

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2206 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2206


namespace Levine.ChartWalshPrice.SignedPivot4_2206

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2206 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0xe100e100e10011, 0x56005600f200fa], 6, ![
    ⟨extendPacket0 0x62006200a400a4, extendPacket0 0x6702670218181818⟩,
    ⟨extendPacket0 0x800080008006a, extendPacket0 0x7f807f807f801882⟩,
    ⟨extendPacket0 0xb400b400b200f1, extendPacket0 0x180c180c06123401⟩,
    ⟨extendPacket0 0xf100f100f100c0, extendPacket0 0x3401340134016104⟩,
    ⟨extendPacket0 0xd000d000c00048, extendPacket0 0x6110611061047ea0⟩,
    ⟨extendPacket0 0xa000a000a000e8, extendPacket0 0x6060606060601ec0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x2700270008003f, extendPacket0 0xd000d00020007, extendPacket0 0x420942097800208a⟩,
      ⟨extendPacket0 0x2f002f0043000e, extendPacket0 0xf000f000c000b, extendPacket0 0x240924093003208a⟩,
      ⟨extendPacket0 0x60006004b003f, extendPacket0 0x150015000e0007, extendPacket0 0x606060648030000⟩,
      ⟨extendPacket0 0xe000e0008003f, extendPacket0 0x17001700020007, extendPacket0 0x6006600600000000⟩], [
      ⟨0, 1, extendPacket0 0x5037503714100000⟩,
      ⟨0, 2, extendPacket0 0x1801086a⟩,
      ⟨0, 3, extendPacket0 0x739473941c82106b⟩,
      ⟨0, 4, extendPacket0 0x6600660000000000⟩,
      ⟨1, 2, extendPacket0 0xc000c601b086a⟩,
      ⟨1, 3, extendPacket0 0x5110511600100e2⟩,
      ⟨2, 3, extendPacket0 0x706a⟩,
      ⟨2, 4, extendPacket0 0x40c6⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8000800160048, extendPacket0 0x2000200050010, extendPacket0 0x780078000a0a5280⟩,
      ⟨extendPacket0 0x450045001e001d, extendPacket0 0xc000c00070015, extendPacket0 0x28052805208a5280⟩,
      ⟨extendPacket0 0x4d004d00390048, extendPacket0 0xe000e001a0010, extendPacket0 0x500550052a800000⟩], [
      ⟨0, 1, extendPacket0 0x243024302aaf0000⟩,
      ⟨0, 2, extendPacket0 0x6510651000003824⟩,
      ⟨0, 3, extendPacket0 0x6510651000006001⟩,
      ⟨0, 4, extendPacket0 0x282⟩,
      ⟨1, 2, extendPacket0 0x91609162aaf0888⟩,
      ⟨1, 3, extendPacket0 0x51105110b8e0000⟩,
      ⟨1, 4, extendPacket0 0xe890000⟩,
      ⟨2, 3, extendPacket0 0x1c821c8200000000⟩,
      ⟨2, 4, extendPacket0 0x4244⟩,
      ⟨3, 4, extendPacket0 0x25a20000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2206


namespace Levine.ChartWalshPrice.SignedPivot4_2206

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2206 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2206 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2206
