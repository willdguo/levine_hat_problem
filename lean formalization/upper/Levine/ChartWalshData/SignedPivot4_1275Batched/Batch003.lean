import Levine.ChartWalshData.SignedPivot4_1275Batched.Batch002

namespace Levine.ChartWalshPrice.SignedPivot4_1275

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 1275 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1275 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1275

namespace Levine.ChartWalshPrice.SignedPivot4_1275

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 1275 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1275

namespace Levine.ChartWalshPrice.SignedPivot4_1275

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

end Levine.ChartWalshPrice.SignedPivot4_1275

namespace Levine.ChartWalshPrice.SignedPivot4_1275

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 8 3 [0x51005100510072005100a7005100f2, 0xf800f8007a00590078005900fa0059], 3, ![
    ⟨extendPacket1 0x20002000400040002000600040004, extendPacket1 0x666666667878787866661e1e78787878⟩,
    ⟨extendPacket1 0x67006700220022006700cc00220022, extendPacket1 0x4d3b4d3b663666364d3b2bc866366636⟩,
    ⟨extendPacket1 0x6000600430043000600d900430043, extendPacket1 0x1e1e1e1e351335131e1e06e135133513⟩], [
    ⟨16, [
      ⟨extendPacket1 0x20002002200220002001500220022, extendPacket1 0x10001000200020001000600020002, extendPacket1 0x60606060060606066060212106060606⟩,
      ⟨extendPacket1 0x60006002600260004001300260026, extendPacket1 0x40004000300030005000700030003, extendPacket1 0x18181818060606066060212106060606⟩,
      ⟨extendPacket1 0x40004002200220002001500220022, extendPacket1 0x50005000200020001000600020002, extendPacket1 0x78787878000000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x1e981e98129712171610678132873207⟩,
      ⟨0, 2, extendPacket1 0x346034604610461024710ba166006600⟩,
      ⟨1, 2, extendPacket1 0x464046405810581066001e0070407040⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x670067000400040067000600040004, extendPacket1 0x20002000100010002000100010001, extendPacket1 0xc120c12601860184830180648484848⟩,
      ⟨extendPacket1 0x65006500470047000600df00470047, extendPacket1 0x30003000500050004000500050005, extendPacket1 0x28502850484848480a14180648484848⟩,
      ⟨extendPacket1 0x630063006500650061000600040004, extendPacket1 0x70007000700070006000100010001, extendPacket1 0x24422442285028504224000000000000⟩], [
      ⟨0, 1, extendPacket1 0x1e001e0038433843140c064110131013⟩,
      ⟨0, 2, extendPacket1 0x60536053220e228e04a9524608da08da⟩,
      ⟨1, 2, extendPacket1 0x46404640581058106e101e0050985098⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1275

namespace Levine.ChartWalshPrice.SignedPivot4_1275

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 1275 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1275 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1275

namespace Levine.ChartWalshPrice.SignedPivot4_1275

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 1275 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1275
