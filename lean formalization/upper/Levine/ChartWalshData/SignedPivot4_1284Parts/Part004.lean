import Levine.ChartWalshData.SignedPivot4_1284Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_1284

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 1284 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1284 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1284


namespace Levine.ChartWalshPrice.SignedPivot4_1284

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1284


namespace Levine.ChartWalshPrice.SignedPivot4_1284

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1284 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1284


namespace Levine.ChartWalshPrice.SignedPivot4_1284

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1284 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0xd100d1, 0x280024], 6, ![
    ⟨extendPacket0 0x520052, extendPacket0 0x60426042⟩,
    ⟨extendPacket0 0xec00c8, extendPacket0 0x42a83a80⟩,
    ⟨extendPacket0 0x3900d1, extendPacket0 0x2a811051⟩,
    ⟨extendPacket0 0xe80024, extendPacket0 0x3ad07828⟩,
    ⟨extendPacket0 0x500050, extendPacket0 0x6240624⟩,
    ⟨extendPacket0 0xc000c0, extendPacket0 0x45004500⟩], [
    ⟨16, [
      ⟨extendPacket0 0x390019, extendPacket0 0x40006, extendPacket0 0x2a802850⟩,
      ⟨extendPacket0 0xf90024, extendPacket0 0x240008, extendPacket0 0x61802828⟩,
      ⟨extendPacket0 0x1500f5, extendPacket0 0x26000c, extendPacket0 0x9096018⟩,
      ⟨extendPacket0 0x110002, extendPacket0 0x2c0011, extendPacket0 0x41416060⟩,
      ⟨extendPacket0 0x170019, extendPacket0 0x370006, extendPacket0 0x4b0000⟩,
      ⟨extendPacket0 0x130019, extendPacket0 0x3d0006, extendPacket0 0x3030000⟩], [
      ⟨0, 1, extendPacket0 0x438e7109⟩,
      ⟨0, 2, extendPacket0 0x51c0⟩,
      ⟨0, 3, extendPacket0 0xcb4165⟩,
      ⟨0, 4, extendPacket0 0x41584149⟩,
      ⟨0, 5, extendPacket0 0x61190000⟩,
      ⟨1, 2, extendPacket0 0xa200052⟩,
      ⟨1, 3, extendPacket0 0x43454b06⟩,
      ⟨1, 4, extendPacket0 0x992802⟩,
      ⟨1, 5, extendPacket0 0x43170000⟩,
      ⟨2, 3, extendPacket0 0x8da⟩,
      ⟨2, 4, extendPacket0 0x2a80000⟩,
      ⟨2, 5, extendPacket0 0x8880000⟩,
      ⟨3, 4, extendPacket0 0xa20⟩,
      ⟨4, 5, extendPacket0 0x410a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xec00ec, extendPacket0 0x2000a, extendPacket0 0x2a802a8⟩,
      ⟨extendPacket0 0x6001b, extendPacket0 0x1b0017, extendPacket0 0x60604b0⟩,
      ⟨extendPacket0 0x2c0026, extendPacket0 0x220019, extendPacket0 0x5280606⟩,
      ⟨extendPacket0 0xfb00f7, extendPacket0 0x35001d, extendPacket0 0x186001e⟩], [
      ⟨0, 1, extendPacket0 0x63e32ac5⟩,
      ⟨0, 2, extendPacket0 0x410a208a⟩,
      ⟨0, 3, extendPacket0 0x410a286d⟩,
      ⟨0, 4, extendPacket0 0x5280000⟩,
      ⟨0, 5, extendPacket0 0x410a0000⟩,
      ⟨1, 2, extendPacket0 0x618020d8⟩,
      ⟨1, 3, extendPacket0 0x4345208a⟩,
      ⟨1, 4, extendPacket0 0x2840780⟩,
      ⟨1, 5, extendPacket0 0x41bf0000⟩,
      ⟨2, 3, extendPacket0 0x7e⟩,
      ⟨2, 4, extendPacket0 0x5040504⟩,
      ⟨2, 5, extendPacket0 0x5040000⟩,
      ⟨3, 4, extendPacket0 0x5040528⟩,
      ⟨4, 5, extendPacket0 0x5040000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x400c8, extendPacket0 0xa0002, extendPacket0 0x60602a80⟩,
      ⟨extendPacket0 0x20008, extendPacket0 0x110022, extendPacket0 0x60607f80⟩,
      ⟨extendPacket0 0x40011, extendPacket0 0xa0024, extendPacket0 0x5500⟩], [
      ⟨0, 1, extendPacket0 0x41744149⟩,
      ⟨0, 2, extendPacket0 0x6180⟩,
      ⟨0, 3, extendPacket0 0x20410000⟩,
      ⟨0, 4, extendPacket0 0x20410000⟩,
      ⟨1, 2, extendPacket0 0x22223040⟩,
      ⟨1, 3, extendPacket0 0x41260000⟩,
      ⟨1, 4, extendPacket0 0x43a20000⟩,
      ⟨1, 5, extendPacket0 0x2f82⟩,
      ⟨2, 4, extendPacket0 0x2a80000⟩,
      ⟨2, 5, extendPacket0 0x504⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2e00fd, extendPacket0 0x33002e, extendPacket0 0x18601e0⟩,
      ⟨extendPacket0 0x2a000a, extendPacket0 0x390033, extendPacket0 0x18601e0⟩], [
      ⟨0, 1, extendPacket0 0x527981⟩,
      ⟨0, 2, extendPacket0 0x3040⟩,
      ⟨0, 3, extendPacket0 0x410a2841⟩,
      ⟨0, 4, extendPacket0 0x4461⟩,
      ⟨0, 5, extendPacket0 0x504⟩,
      ⟨1, 2, extendPacket0 0x208a⟩,
      ⟨1, 3, extendPacket0 0x41c16180⟩,
      ⟨1, 4, extendPacket0 0x5040888⟩,
      ⟨1, 5, extendPacket0 0x5040000⟩,
      ⟨2, 4, extendPacket0 0x528⟩,
      ⟨2, 5, extendPacket0 0x504⟩,
      ⟨3, 4, extendPacket0 0x5040da0⟩,
      ⟨3, 5, extendPacket0 0x5040504⟩,
      ⟨4, 5, extendPacket0 0x410a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1284
