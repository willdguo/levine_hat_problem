import Levine.ChartWalshData.SignedPivot4_2875Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_2875

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 2875 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2875 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2875


namespace Levine.ChartWalshPrice.SignedPivot4_2875

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2875


namespace Levine.ChartWalshPrice.SignedPivot4_2875

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2875 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2875


namespace Levine.ChartWalshPrice.SignedPivot4_2875

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2875 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0xb500f3, 0xd9006c], 6, ![
    ⟨extendPacket0 0x4a0011, extendPacket0 0x18c25541⟩,
    ⟨extendPacket0 0x110054, extendPacket0 0x55417948⟩,
    ⟨extendPacket0 0xe0004a, extendPacket0 0x474418c2⟩,
    ⟨extendPacket0 0x540060, extendPacket0 0x79480144⟩,
    ⟨extendPacket0 0x7000f0, extendPacket0 0x1504750⟩,
    ⟨extendPacket0 0xa800a8, extendPacket0 0x39e039e0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x11004a, extendPacket0 0x20004, extendPacket0 0x550010c2⟩,
      ⟨extendPacket0 0x1e001e, extendPacket0 0x90006, extendPacket0 0x410a410a⟩,
      ⟨extendPacket0 0x61000f, extendPacket0 0x120007, extendPacket0 0x4411004b⟩,
      ⟨extendPacket0 0x2b001d, extendPacket0 0x130033, extendPacket0 0x480340a1⟩,
      ⟨extendPacket0 0x240003, extendPacket0 0x180035, extendPacket0 0x18181122⟩], [
      ⟨0, 1, extendPacket0 0x19430968⟩,
      ⟨0, 2, extendPacket0 0x4891⟩,
      ⟨0, 3, extendPacket0 0x187e0000⟩,
      ⟨0, 4, extendPacket0 0x102b510f⟩,
      ⟨0, 5, extendPacket0 0x510f⟩,
      ⟨1, 3, extendPacket0 0x41300000⟩,
      ⟨1, 4, extendPacket0 0x47a0000⟩,
      ⟨1, 5, extendPacket0 0xa2⟩,
      ⟨2, 4, extendPacket0 0xa2⟩,
      ⟨2, 5, extendPacket0 0xa2⟩,
      ⟨3, 4, extendPacket0 0x7f0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x450011, extendPacket0 0xa0001, extendPacket0 0x24095500⟩,
      ⟨extendPacket0 0xf0071, extendPacket0 0xb0009, extendPacket0 0x4b5005⟩,
      ⟨extendPacket0 0x20025, extendPacket0 0x25000b, extendPacket0 0x6600505⟩,
      ⟨extendPacket0 0x130011, extendPacket0 0x270001, extendPacket0 0x22220000⟩], [
      ⟨0, 1, extendPacket0 0x4050553⟩,
      ⟨0, 2, extendPacket0 0x102b0000⟩,
      ⟨0, 3, extendPacket0 0x216a454a⟩,
      ⟨0, 5, extendPacket0 0x1420000⟩,
      ⟨1, 2, extendPacket0 0x162a0000⟩,
      ⟨1, 3, extendPacket0 0x1054⟩,
      ⟨1, 5, extendPacket0 0x47a0000⟩,
      ⟨2, 3, extendPacket0 0x24520000⟩,
      ⟨3, 5, extendPacket0 0x20570000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1c002a, extendPacket0 0x2c000c, extendPacket0 0x2a80186⟩,
      ⟨extendPacket0 0xd0082, extendPacket0 0x2e002c, extendPacket0 0x2a80066⟩,
      ⟨extendPacket0 0x1c000c, extendPacket0 0x2c0032, extendPacket0 0x1e0⟩], [
      ⟨0, 1, extendPacket0 0x9680142⟩,
      ⟨0, 2, extendPacket0 0x11690000⟩,
      ⟨0, 3, extendPacket0 0x142⟩,
      ⟨0, 4, extendPacket0 0x142⟩,
      ⟨0, 5, extendPacket0 0x142⟩,
      ⟨1, 2, extendPacket0 0x12500000⟩,
      ⟨1, 3, extendPacket0 0x82a0000⟩,
      ⟨1, 5, extendPacket0 0xa200a2⟩,
      ⟨2, 3, extendPacket0 0x1e0⟩,
      ⟨2, 5, extendPacket0 0xa2⟩,
      ⟨3, 5, extendPacket0 0x7f⟩,
      ⟨4, 5, extendPacket0 0xa2⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x290029, extendPacket0 0x360039, extendPacket0 0xa140a14⟩,
      ⟨extendPacket0 0x260026, extendPacket0 0x3d003e, extendPacket0 0xa140a14⟩], [
      ⟨0, 1, extendPacket0 0x9680000⟩,
      ⟨0, 2, extendPacket0 0x2040968⟩,
      ⟨0, 3, extendPacket0 0x8551054⟩,
      ⟨0, 4, extendPacket0 0x193c0210⟩,
      ⟨1, 2, extendPacket0 0x2040855⟩,
      ⟨1, 3, extendPacket0 0x1054⟩,
      ⟨1, 4, extendPacket0 0x10540210⟩,
      ⟨2, 3, extendPacket0 0x204013d⟩,
      ⟨2, 4, extendPacket0 0x210⟩,
      ⟨3, 4, extendPacket0 0x8550000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2875
