import Levine.ChartWalshData.SignedPivot5_2224Batched.Batch002

namespace Levine.ChartWalshPrice.SignedPivot5_2224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 2224 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2224 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2224

namespace Levine.ChartWalshPrice.SignedPivot5_2224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 2224 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2224

namespace Levine.ChartWalshPrice.SignedPivot5_2224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2224

namespace Levine.ChartWalshPrice.SignedPivot5_2224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 4 0

def packet1 : Section.Packet :=
  ⟨4, masks 9 4 [0x1fb01fa01f9006600f3017600f500f20126012401240122, 0xd900d900d800d9], 3, ![
    ⟨extendPacket1 0x1000100010001000300010002000100030001000200b70006000200010004, extendPacket1 0x55555555555555553333555566665555333355556666551f1e1e666655557878⟩,
    ⟨extendPacket1 0x20002000200020021002200f6002200d10008004100e20081008100020009, extendPacket1 0x666666666666666655056636016a66364a717f80547579164b554b5566662ad5⟩,
    ⟨extendPacket1 0x40004000400040041004200b8004201d90012008100a10102010400180011, extendPacket1 0x78787878787878785475674661d4674675d166624b554b05264638587f845551⟩], [
    ⟨16, [
      ⟨extendPacket1 0x300030003000300220022000200220003001300020016000601040019000d, extendPacket1 0x3000300030003000300020001000200010005000100050001000400050003, extendPacket1 0x330033003300330600624242244442230030033444412120606181808915280⟩,
      ⟨extendPacket1 0x500050005000500410023004e00230108001b0041004301020106001b0018, extendPacket1 0x5000500050005000400030006000300060007000200060004000500070006, extendPacket1 0x528052805280528444422222094222234800033444412120606181808915280⟩,
      ⟨extendPacket1 0x600060006000600420042004c0042010b001300020016000601040019000d, extendPacket1 0x6000600060006000500040007000400070005000100050001000400050003, extendPacket1 0x6180618061806182442060602d0660004830000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x7ff87ff87ff87ff82cd328e62a806a60208a06530601185324e420d878114691⟩,
      ⟨0, 2, extendPacket1 0x61f861f861f861f869c7023422bd40b23e8a1e00506d2a80065358c960425891⟩,
      ⟨1, 2, extendPacket1 0x537953795379537943150653026526d9120b146642660601043c604258c94a9a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2224

namespace Levine.ChartWalshPrice.SignedPivot5_2224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 2224 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2224 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2224

namespace Levine.ChartWalshPrice.SignedPivot5_2224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 5 2224 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2224
