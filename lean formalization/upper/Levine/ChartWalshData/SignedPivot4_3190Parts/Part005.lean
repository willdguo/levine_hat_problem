import Levine.ChartWalshData.SignedPivot4_3190Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_3190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3190 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3190


namespace Levine.ChartWalshPrice.SignedPivot4_3190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3190 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0xd200a2002200e1, 0x2d009500950022], 6, ![
    ⟨extendPacket0 0xb10011001100d4, extendPacket0 0x2d01554155410548⟩,
    ⟨extendPacket0 0x74000800080008, extendPacket0 0x7d087f807f807f80⟩,
    ⟨extendPacket0 0x6a0040004000c0, extendPacket0 0x1c82050405047d24⟩,
    ⟨extendPacket0 0x28006200620091, extendPacket0 0x7fe0630263022d61⟩,
    ⟨extendPacket0 0x50005400540062, extendPacket0 0x5107d687d686302⟩,
    ⟨extendPacket0 0xe800f000d000d0, extendPacket0 0x2c47d507d307d30⟩], [
    ⟨16, [
      ⟨extendPacket0 0xb1001100110091, extendPacket0 0x1000100010008, extendPacket0 0x2d00414141412121⟩,
      ⟨extendPacket0 0x99001900190045, extendPacket0 0x9000300030009, extendPacket0 0x40a120c120c12828⟩,
      ⟨extendPacket0 0x5c002a002a0004, extendPacket0 0xa000e000e0021, extendPacket0 0x2a8198019801818⟩,
      ⟨extendPacket0 0x24004500450095, extendPacket0 0x12001100110029, extendPacket0 0x1818282828281111⟩,
      ⟨extendPacket0 0x95001400140091, extendPacket0 0x13001400140008, extendPacket0 0x1111502850280000⟩,
      ⟨extendPacket0 0x12001100110091, extendPacket0 0x1c000100010008, extendPacket0 0x6600000000000000⟩], [
      ⟨0, 1, extendPacket0 0x480319c719d72141⟩,
      ⟨0, 2, extendPacket0 0x319c500250020000⟩,
      ⟨0, 3, extendPacket0 0x252b14041404019f⟩,
      ⟨0, 4, extendPacket0 0x293b502a503a0000⟩,
      ⟨0, 5, extendPacket0 0x1aa⟩,
      ⟨1, 2, extendPacket0 0x41111a831a830000⟩,
      ⟨1, 3, extendPacket0 0x3bb089808981848⟩,
      ⟨1, 4, extendPacket0 0x4028280228020000⟩,
      ⟨1, 5, extendPacket0 0x90a⟩,
      ⟨2, 3, extendPacket0 0x31d0780078001aa⟩,
      ⟨2, 4, extendPacket0 0x5a4002800380000⟩,
      ⟨2, 5, extendPacket0 0x1aa⟩,
      ⟨3, 4, extendPacket0 0x282000000000000⟩,
      ⟨3, 5, extendPacket0 0x35⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x9c005100510014, extendPacket0 0x22000500050005, extendPacket0 0x5280500550053048⟩,
      ⟨extendPacket0 0x2d005c005c001c, extendPacket0 0x23001200120007, extendPacket0 0x28502a802a804c8⟩,
      ⟨extendPacket0 0x7100050005002f, extendPacket0 0x2900150015001b, extendPacket0 0x5005092409243480⟩,
      ⟨extendPacket0 0x9c000d000d0014, extendPacket0 0x22001700170005, extendPacket0 0x108910890000⟩,
      ⟨extendPacket0 0x9c002700270014, extendPacket0 0x22001900190005, extendPacket0 0x4b004b000000⟩], [
      ⟨0, 1, extendPacket0 0x441319c719d7031d⟩,
      ⟨0, 2, extendPacket0 0x108c40c240d20502⟩,
      ⟨0, 3, extendPacket0 0x61f468446840502⟩,
      ⟨0, 4, extendPacket0 0x592d593d0780⟩,
      ⟨0, 5, extendPacket0 0x502000000000000⟩,
      ⟨1, 2, extendPacket0 0x5a40898089831a9⟩,
      ⟨1, 3, extendPacket0 0x50c00f180f1831e0⟩,
      ⟨1, 4, extendPacket0 0x710071319c⟩,
      ⟨1, 5, extendPacket0 0x64000000000000⟩,
      ⟨2, 3, extendPacket0 0x5c0000000000000⟩,
      ⟨2, 4, extendPacket0 0x1ee01ee0000⟩,
      ⟨2, 5, extendPacket0 0x4f9000000000000⟩,
      ⟨3, 5, extendPacket0 0x19f000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1e000800080008, extendPacket0 0x6000200020002, extendPacket0 0x6180660066004b00⟩,
      ⟨extendPacket0 0x28002200220027, extendPacket0 0x8000c000c0019, extendPacket0 0x6180660066004b00⟩], [
      ⟨0, 1, extendPacket0 0x2412440644064803⟩,
      ⟨0, 2, extendPacket0 0x2110550055000000⟩,
      ⟨0, 3, extendPacket0 0x2412410441040000⟩,
      ⟨0, 4, extendPacket0 0x780⟩,
      ⟨1, 2, extendPacket0 0x44b5300330030000⟩,
      ⟨1, 3, extendPacket0 0x4111221822184b1e⟩,
      ⟨1, 4, extendPacket0 0x4e1c⟩,
      ⟨2, 3, extendPacket0 0x49d078007800000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3190


namespace Levine.ChartWalshPrice.SignedPivot4_3190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3190 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3190 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3190


namespace Levine.ChartWalshPrice.SignedPivot4_3190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 3190 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3190
