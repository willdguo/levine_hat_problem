import Levine.ChartWalshData.SignedPivot4_3533Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_3533

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3533 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3533


namespace Levine.ChartWalshPrice.SignedPivot4_3533

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3533 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x910091003200b7, 0x5c005c00e90079], 6, ![
    ⟨extendPacket0 0x220022003c002a, extendPacket0 0x6602660207881982⟩,
    ⟨extendPacket0 0xb400b400790011, extendPacket0 0x7e287e282b815541⟩,
    ⟨extendPacket0 0x710071002a00a8, extendPacket0 0x54015401198279c4⟩,
    ⟨extendPacket0 0x48004800b000d0, extendPacket0 0x7ea47ea406500710⟩,
    ⟨extendPacket0 0x68006800c00054, extendPacket0 0x7ec07ec007047948⟩,
    ⟨extendPacket0 0xd000d0008800e0, extendPacket0 0x710071079a00760⟩], [
    ⟨16, [
      ⟨extendPacket0 0x220022004500e0, extendPacket0 0x1000100030020, extendPacket0 0x6600660024090660⟩,
      ⟨extendPacket0 0x530053001600f1, extendPacket0 0x5000500050022, extendPacket0 0x300330030a0a1221⟩,
      ⟨extendPacket0 0x1b001b006f001a, extendPacket0 0xd000d00070029, extendPacket0 0x4830483048310c2⟩,
      ⟨extendPacket0 0x6800680009000b, extendPacket0 0x100010001a002b, extendPacket0 0x528052802a800483⟩], [
      ⟨0, 1, extendPacket0 0x6010601210e11db⟩,
      ⟨0, 2, extendPacket0 0x345c345c0e890000⟩,
      ⟨0, 3, extendPacket0 0x29a029a00001501⟩,
      ⟨0, 4, extendPacket0 0x4211421103320000⟩,
      ⟨1, 2, extendPacket0 0x1412141208230000⟩,
      ⟨1, 3, extendPacket0 0x2ea80563⟩,
      ⟨1, 4, extendPacket0 0x121312132d9a0000⟩,
      ⟨1, 5, extendPacket0 0x230⟩,
      ⟨2, 3, extendPacket0 0x49b049b00000000⟩,
      ⟨3, 4, extendPacket0 0x29a029a00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x6a006a00530069, extendPacket0 0x900090006000e, extendPacket0 0x1806180630032805⟩,
      ⟨extendPacket0 0x4a004a001f006f, extendPacket0 0x110011001f0013, extendPacket0 0x10c210c214413003⟩,
      ⟨extendPacket0 0x19001900040006, extendPacket0 0x1400140029001d, extendPacket0 0x2a802a8060601806⟩,
      ⟨extendPacket0 0x2000200120069, extendPacket0 0x190019002c000e, extendPacket0 0x2244224444220000⟩], [
      ⟨0, 1, extendPacket0 0x86008602e03100f⟩,
      ⟨0, 2, extendPacket0 0x221022101801306e⟩,
      ⟨0, 3, extendPacket0 0x206220620184100f⟩,
      ⟨0, 4, extendPacket0 0x29a029a060108e5⟩,
      ⟨0, 5, extendPacket0 0x46210000⟩,
      ⟨1, 2, extendPacket0 0x860086002b6006d⟩,
      ⟨1, 3, extendPacket0 0x1801180122c7006d⟩,
      ⟨1, 4, extendPacket0 0x1801180100ab0863⟩,
      ⟨1, 5, extendPacket0 0x208a0000⟩,
      ⟨2, 3, extendPacket0 0xe800e8126f2061⟩,
      ⟨2, 4, extendPacket0 0x108920e7⟩,
      ⟨2, 5, extendPacket0 0x60aa0000⟩,
      ⟨3, 4, extendPacket0 0x25e025e03620000⟩,
      ⟨3, 5, extendPacket0 0x24d0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x640064003c0011, extendPacket0 0x22002200010002, extendPacket0 0x1818181807804141⟩,
      ⟨extendPacket0 0xe000e008c0017, extendPacket0 0x2b002b0009001f, extendPacket0 0x1e001e01984141⟩,
      ⟨extendPacket0 0x66006600660011, extendPacket0 0x3b003b001d0002, extendPacket0 0x1806180606180000⟩], [
      ⟨0, 1, extendPacket0 0x182d182d03324cd9⟩,
      ⟨0, 2, extendPacket0 0x41c0000⟩,
      ⟨0, 3, extendPacket0 0xe800e806011501⟩,
      ⟨0, 4, extendPacket0 0x29a029a05980000⟩,
      ⟨0, 5, extendPacket0 0x2210221000000000⟩,
      ⟨1, 2, extendPacket0 0x41d9⟩,
      ⟨1, 3, extendPacket0 0x1a9b1a9b06aa506f⟩,
      ⟨1, 4, extendPacket0 0x1ab71ab705984951⟩,
      ⟨1, 5, extendPacket0 0x2062206200000000⟩,
      ⟨2, 3, extendPacket0 0x21d0000⟩,
      ⟨3, 4, extendPacket0 0x2c002c03320000⟩,
      ⟨3, 5, extendPacket0 0x272027200000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3533


namespace Levine.ChartWalshPrice.SignedPivot4_3533

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3533 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3533 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3533


namespace Levine.ChartWalshPrice.SignedPivot4_3533

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 3533 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3533
