import Levine.ChartWalshData.SignedPivot4_5642Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_5642

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5642


namespace Levine.ChartWalshPrice.SignedPivot4_5642

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 5642 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5642


namespace Levine.ChartWalshPrice.SignedPivot4_5642

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5642 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0xc300c3005300d2, 0xa500a5003500b4], 6, ![
    ⟨extendPacket0 0x91009100910091, extendPacket0 0x4141414141414141⟩,
    ⟨extendPacket0 0xe800e8008800e8, extendPacket0 0x618061806b806180⟩,
    ⟨extendPacket0 0x10001000c200a2, extendPacket0 0x1400147b627162⟩,
    ⟨extendPacket0 0xd400d400700090, extendPacket0 0x656865680a141414⟩,
    ⟨extendPacket0 0xa200a200540054, extendPacket0 0x7162716271687168⟩,
    ⟨extendPacket0 0xe000e0008000e0, extendPacket0 0x1e001e0014001e00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x91009100880091, extendPacket0 0x1000100020001, extendPacket0 0x414141412a804141⟩,
      ⟨extendPacket0 0xe800e8005300e8, extendPacket0 0x2000200050002, extendPacket0 0x6180618022226180⟩,
      ⟨extendPacket0 0x45004500700054, extendPacket0 0x9000900080010, extendPacket0 0x240924090a146060⟩,
      ⟨extendPacket0 0x5500550023002d, extendPacket0 0xd000d000d0013, extendPacket0 0x2d002d003340a1⟩,
      ⟨extendPacket0 0x2c002c00ff0091, extendPacket0 0xe000e001f0001, extendPacket0 0x78007802850000⟩,
      ⟨extendPacket0 0xe000e000880091, extendPacket0 0x20002000020001, extendPacket0 0x1e001e0000000000⟩,
      ⟨extendPacket0 0x24002400880091, extendPacket0 0x2c002c00020001, extendPacket0 0x1818181800000000⟩,
      ⟨extendPacket0 0x5d005d00880091, extendPacket0 0x2f002f00020001, extendPacket0 0x285028500000000⟩], [
      ⟨0, 1, extendPacket0 0x61c161c12387018b⟩,
      ⟨0, 2, extendPacket0 0x1c001c002ac0000⟩,
      ⟨0, 3, extendPacket0 0x61006100140000⟩,
      ⟨0, 4, extendPacket0 0x1a10061⟩,
      ⟨0, 5, extendPacket0 0x783078300000000⟩,
      ⟨1, 2, extendPacket0 0x19f019f20a00000⟩,
      ⟨1, 3, extendPacket0 0x26a826a808860000⟩,
      ⟨1, 4, extendPacket0 0x1a120a0⟩,
      ⟨1, 5, extendPacket0 0x783078300000000⟩,
      ⟨2, 3, extendPacket0 0x2a002a003e0000⟩,
      ⟨2, 4, extendPacket0 0x1228122800000000⟩,
      ⟨2, 5, extendPacket0 0xa140a1400000000⟩,
      ⟨3, 4, extendPacket0 0x2860000⟩,
      ⟨3, 5, extendPacket0 0x1e0a1e0a00000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5642


namespace Levine.ChartWalshPrice.SignedPivot4_5642

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 5642 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5642 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5642
