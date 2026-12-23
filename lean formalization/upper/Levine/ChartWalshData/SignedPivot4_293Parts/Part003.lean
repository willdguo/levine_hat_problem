import Levine.ChartWalshData.SignedPivot4_293Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_293

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_293


namespace Levine.ChartWalshPrice.SignedPivot4_293

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 293 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_293


namespace Levine.ChartWalshPrice.SignedPivot4_293

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 293 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x120012001200f100220056001100e2, 0x24002400240056001400a9002600b4], 6, ![
    ⟨extendPacket0 0x4100410041009200d5009a00a20071, extendPacket0 0x50155015501574223a290ba274365001⟩,
    ⟨extendPacket0 0xc800c800c8000800c8007100c80008, extendPacket0 0x6880688068807f806880500168807f80⟩,
    ⟨extendPacket0 0x92009200920071009400d8005100d0, extendPacket0 0x74227422742250016a3c688450111704⟩,
    ⟨extendPacket0 0xa400a400a400500036002800a40092, extendPacket0 0x6a286a286a2805441e0a7f906a287422⟩,
    ⟨extendPacket0 0x800080008000640080006c00800064, extendPacket0 0x1240124012407d28124002a812407d28⟩,
    ⟨extendPacket0 0xc000c000c000a000c0008800c000a0, extendPacket0 0x170017001700125017006dc017001250⟩], [
    ⟨16, [
      ⟨extendPacket0 0x89008900890008001d003300060008, extendPacket0 0x30003000300020003000700090002, extendPacket0 0x20942094209407801089330006063300⟩,
      ⟨extendPacket0 0x1b001b001b00210089002800220033, extendPacket0 0x700070007000c000700080011000d, extendPacket0 0x330033003305050891330006063300⟩,
      ⟨extendPacket0 0x6c006c006c00290014003300060008, extendPacket0 0xa000a000a000e0014000700090002, extendPacket0 0x2a802a802a802851818000000000000⟩,
      ⟨extendPacket0 0x2d002d002d0008001d003300060008, extendPacket0 0xb000b000b00020003000700090002, extendPacket0 0x2d002d002d00000000000000000000⟩,
      ⟨extendPacket0 0x12001200120008001d003300060008, extendPacket0 0x140014001400020003000700090002, extendPacket0 0x22222222222200000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x208a208a208a1415114c530c0000221e⟩,
      ⟨0, 2, extendPacket0 0x51f351f351f300000bdb634900005198⟩,
      ⟨0, 3, extendPacket0 0x52af52af52af14410000034814470000⟩,
      ⟨0, 4, extendPacket0 0x52805280528000001a8c0000052e0000⟩,
      ⟨0, 5, extendPacket0 0x50440000000000000000⟩,
      ⟨1, 2, extendPacket0 0x602b602b602b16850893701000006319⟩,
      ⟨1, 3, extendPacket0 0x43c343c343c31387000050440000330d⟩,
      ⟨1, 4, extendPacket0 0x60016001600100000000000000000000⟩,
      ⟨2, 3, extendPacket0 0x1d80000600100000000⟩,
      ⟨2, 4, extendPacket0 0x120b120b120b00001210000000000000⟩,
      ⟨2, 5, extendPacket0 0x50440000000000000000⟩,
      ⟨3, 4, extendPacket0 0x12211221122100000000000012210000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_293


namespace Levine.ChartWalshPrice.SignedPivot4_293

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 293 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 293 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_293
