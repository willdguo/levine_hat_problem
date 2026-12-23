import Levine.ChartWalshData.SignedPivot4_2874Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_2874

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 2874 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 2874 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2874


namespace Levine.ChartWalshPrice.SignedPivot4_2874

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2874


namespace Levine.ChartWalshPrice.SignedPivot4_2874

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2874 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2874


namespace Levine.ChartWalshPrice.SignedPivot4_2874

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2874 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x630072, 0xb500ac], 6, ![
    ⟨extendPacket0 0x4500d9, extendPacket0 0x2c096fc1⟩,
    ⟨extendPacket0 0x8005c, extendPacket0 0x7f8006c8⟩,
    ⟨extendPacket0 0xf40042, extendPacket0 0x3d0c6742⟩,
    ⟨extendPacket0 0x420068, extendPacket0 0x67427ec4⟩,
    ⟨extendPacket0 0x7000b0, extendPacket0 0x1504450⟩,
    ⟨extendPacket0 0xe000e0, extendPacket0 0x45604560⟩], [
    ⟨16, [
      ⟨extendPacket0 0x45005c, extendPacket0 0x10002, extendPacket0 0x240904c8⟩,
      ⟨extendPacket0 0x4a002a, extendPacket0 0xa000c, extendPacket0 0x10c20186⟩,
      ⟨extendPacket0 0xf0001, extendPacket0 0xb0019, extendPacket0 0x4c80505⟩,
      ⟨extendPacket0 0x14001f, extendPacket0 0x24001f, extendPacket0 0x7800004b⟩,
      ⟨extendPacket0 0x1b005c, extendPacket0 0x2f0002, extendPacket0 0x48030000⟩], [
      ⟨0, 1, extendPacket0 0x4c8d0deb⟩,
      ⟨0, 2, extendPacket0 0x21310123⟩,
      ⟨0, 3, extendPacket0 0x56305ee⟩,
      ⟨0, 4, extendPacket0 0x440⟩,
      ⟨0, 5, extendPacket0 0x20870000⟩,
      ⟨1, 2, extendPacket0 0x113201ae⟩,
      ⟨1, 3, extendPacket0 0x5915087a⟩,
      ⟨1, 4, extendPacket0 0x8d⟩,
      ⟨1, 5, extendPacket0 0x12060000⟩,
      ⟨2, 3, extendPacket0 0x1bb015c⟩,
      ⟨2, 4, extendPacket0 0x123⟩,
      ⟨3, 4, extendPacket0 0x8d⟩,
      ⟨3, 5, extendPacket0 0x2820000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xc100a2, extendPacket0 0x150024, extendPacket0 0x552222⟩,
      ⟨extendPacket0 0x1c0013, extendPacket0 0x26002d, extendPacket0 0x6603300⟩,
      ⟨extendPacket0 0xa2000c, extendPacket0 0x280032, extendPacket0 0x22220330⟩,
      ⟨extendPacket0 0x130026, extendPacket0 0x2d003e, extendPacket0 0x30031212⟩,
      ⟨extendPacket0 0x2100a2, extendPacket0 0x350024, extendPacket0 0x14140000⟩], [
      ⟨0, 1, extendPacket0 0x51c0926⟩,
      ⟨0, 2, extendPacket0 0x2420032c⟩,
      ⟨0, 3, extendPacket0 0x5633120⟩,
      ⟨0, 4, extendPacket0 0x4a70000⟩,
      ⟨0, 5, extendPacket0 0xd0282⟩,
      ⟨1, 2, extendPacket0 0x62800f2⟩,
      ⟨1, 3, extendPacket0 0x17651801⟩,
      ⟨1, 4, extendPacket0 0x14230000⟩,
      ⟨1, 5, extendPacket0 0x33400f2⟩,
      ⟨2, 3, extendPacket0 0x7200f2⟩,
      ⟨2, 4, extendPacket0 0x7f⟩,
      ⟨2, 5, extendPacket0 0x7f0270⟩,
      ⟨3, 4, extendPacket0 0x107b⟩,
      ⟨3, 5, extendPacket0 0x3340000⟩,
      ⟨4, 5, extendPacket0 0x4d50123⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8001e, extendPacket0 0x20006, extendPacket0 0x4b006180⟩,
      ⟨extendPacket0 0x700f2, extendPacket0 0x90014, extendPacket0 0x4b002112⟩,
      ⟨extendPacket0 0x8002b, extendPacket0 0x20015, extendPacket0 0x4092⟩], [
      ⟨0, 1, extendPacket0 0x4e0260c2⟩,
      ⟨0, 2, extendPacket0 0xf2⟩,
      ⟨0, 3, extendPacket0 0xd940000⟩,
      ⟨0, 4, extendPacket0 0x619e⟩,
      ⟨1, 2, extendPacket0 0x1d1⟩,
      ⟨1, 3, extendPacket0 0x47310000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x290027, extendPacket0 0x370027, extendPacket0 0xa144209⟩,
      ⟨extendPacket0 0x26000d, extendPacket0 0x3c002b, extendPacket0 0xa144209⟩], [
      ⟨0, 1, extendPacket0 0xa0a0926⟩,
      ⟨0, 2, extendPacket0 0x1b642b5⟩,
      ⟨0, 3, extendPacket0 0x94c431b⟩,
      ⟨0, 4, extendPacket0 0x720000⟩,
      ⟨1, 2, extendPacket0 0xd015c⟩,
      ⟨1, 3, extendPacket0 0x334087a⟩,
      ⟨1, 4, extendPacket0 0x3340000⟩,
      ⟨2, 3, extendPacket0 0xd01d1⟩,
      ⟨3, 4, extendPacket0 0x3340000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2874
