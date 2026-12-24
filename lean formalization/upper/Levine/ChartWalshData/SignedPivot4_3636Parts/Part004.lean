import Levine.ChartWalshData.SignedPivot4_3636Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_3636

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 3636 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 3636 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3636


namespace Levine.ChartWalshPrice.SignedPivot4_3636

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3636


namespace Levine.ChartWalshPrice.SignedPivot4_3636

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3636 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3636


namespace Levine.ChartWalshPrice.SignedPivot4_3636

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3636 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0xd700f2, 0xcb001c], 6, ![
    ⟨extendPacket0 0x190099, extendPacket0 0x2ac16fc1⟩,
    ⟨extendPacket0 0xa20034, extendPacket0 0x23027808⟩,
    ⟨extendPacket0 0xc00022, extendPacket0 0x46046602⟩,
    ⟨extendPacket0 0x340058, extendPacket0 0x78087c90⟩,
    ⟨extendPacket0 0x580060, extendPacket0 0x7c900360⟩,
    ⟨extendPacket0 0xe000c0, extendPacket0 0x46604604⟩], [
    ⟨16, [
      ⟨extendPacket0 0x340022, extendPacket0 0x80004, extendPacket0 0x78006600⟩,
      ⟨extendPacket0 0x42004e, extendPacket0 0x22000e, extendPacket0 0x6060208a⟩,
      ⟨extendPacket0 0x140042, extendPacket0 0x2c0014, extendPacket0 0x28284422⟩,
      ⟨extendPacket0 0x3000c, extendPacket0 0x33001a, extendPacket0 0x303002a8⟩,
      ⟨extendPacket0 0x4c0022, extendPacket0 0x3c0004, extendPacket0 0x780000⟩], [
      ⟨0, 1, extendPacket0 0x22cc3062⟩,
      ⟨0, 2, extendPacket0 0xf00888⟩,
      ⟨0, 3, extendPacket0 0x30623062⟩,
      ⟨0, 4, extendPacket0 0x207a4c80⟩,
      ⟨0, 5, extendPacket0 0x223c0000⟩,
      ⟨1, 2, extendPacket0 0x62000a3e⟩,
      ⟨1, 3, extendPacket0 0x32240000⟩,
      ⟨1, 4, extendPacket0 0x910878⟩,
      ⟨2, 3, extendPacket0 0x4a020227⟩,
      ⟨2, 4, extendPacket0 0x910227⟩,
      ⟨2, 5, extendPacket0 0x421b0000⟩,
      ⟨3, 4, extendPacket0 0x10180061⟩,
      ⟨3, 5, extendPacket0 0x18010000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x810016, extendPacket0 0x150006, extendPacket0 0x55140a⟩,
      ⟨extendPacket0 0xe0001, extendPacket0 0x1e0029, extendPacket0 0x1e1441⟩,
      ⟨extendPacket0 0x170017, extendPacket0 0x1f002f, extendPacket0 0x4b004b⟩], [
      ⟨0, 1, extendPacket0 0x2d746df⟩,
      ⟨0, 2, extendPacket0 0x66340c6f⟩,
      ⟨0, 3, extendPacket0 0x42eb1628⟩,
      ⟨0, 4, extendPacket0 0x4340000⟩,
      ⟨0, 5, extendPacket0 0x6c0a⟩,
      ⟨1, 2, extendPacket0 0x223c1801⟩,
      ⟨1, 3, extendPacket0 0x1089⟩,
      ⟨1, 4, extendPacket0 0x910000⟩,
      ⟨1, 5, extendPacket0 0x5a39⟩,
      ⟨2, 3, extendPacket0 0x2270227⟩,
      ⟨2, 5, extendPacket0 0x201b⟩,
      ⟨3, 4, extendPacket0 0x910000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x41001a, extendPacket0 0x11001c, extendPacket0 0x144110c2⟩,
      ⟨extendPacket0 0xe0004f, extendPacket0 0x200027, extendPacket0 0x66010c2⟩,
      ⟨extendPacket0 0xd001a, extendPacket0 0x2d001c, extendPacket0 0x12210000⟩], [
      ⟨0, 1, extendPacket0 0x1ad6⟩,
      ⟨0, 2, extendPacket0 0x4ce10246⟩,
      ⟨0, 3, extendPacket0 0x4a630ace⟩,
      ⟨0, 4, extendPacket0 0xe6b0ace⟩,
      ⟨0, 5, extendPacket0 0xe6b28f2⟩,
      ⟨1, 2, extendPacket0 0x227⟩,
      ⟨1, 3, extendPacket0 0x1801⟩,
      ⟨1, 4, extendPacket0 0x1801⟩,
      ⟨1, 5, extendPacket0 0x1801⟩,
      ⟨2, 3, extendPacket0 0x18010227⟩,
      ⟨2, 4, extendPacket0 0x6820246⟩,
      ⟨2, 5, extendPacket0 0x672201b⟩,
      ⟨3, 4, extendPacket0 0x18010000⟩,
      ⟨3, 5, extendPacket0 0x18600000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x19000d, extendPacket0 0x10033, extendPacket0 0x20c140a1⟩,
      ⟨extendPacket0 0x4f001b, extendPacket0 0xf0035, extendPacket0 0x20c140a1⟩], [
      ⟨0, 1, extendPacket0 0x8e962d3⟩,
      ⟨0, 2, extendPacket0 0x20eb68ed⟩,
      ⟨0, 3, extendPacket0 0x2d70000⟩,
      ⟨1, 2, extendPacket0 0x2a25⟩,
      ⟨1, 3, extendPacket0 0x2a250000⟩,
      ⟨1, 4, extendPacket0 0x61⟩,
      ⟨2, 4, extendPacket0 0x61⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3636
