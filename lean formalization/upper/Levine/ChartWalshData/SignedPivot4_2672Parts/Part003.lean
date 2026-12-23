import Levine.ChartWalshData.SignedPivot4_2672Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2672

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2672


namespace Levine.ChartWalshPrice.SignedPivot4_2672

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2672 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2672


namespace Levine.ChartWalshPrice.SignedPivot4_2672

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2672 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x360036006300720056001200710071, 0x18001800740024002800240012002e], 6, ![
    ⟨extendPacket0 0x79007900c500d1007900c100640062, extendPacket0 0x2c812c81382940452c8140517e386026⟩,
    ⟨extendPacket0 0x220022008800880042008800880034, extendPacket0 0x662266226c806c8060626c806c807828⟩,
    ⟨extendPacket0 0x4000400074004200a8001200a10079, extendPacket0 0x60406047e2c60626cc4667246112c81⟩,
    ⟨extendPacket0 0xb800b80046003400bc004000320050, extendPacket0 0x6cd06cd0181a782814a8060466360610⟩,
    ⟨extendPacket0 0xdc00dc0060005000500064006000e8, extendPacket0 0x12e812e80640061006107e3806406ac0⟩,
    ⟨extendPacket0 0x800080008000800080008000800080, extendPacket0 0x13001300130013001300130013001300⟩], [
    ⟨16, [
      ⟨extendPacket0 0x22002200fc0088004200880088001b, extendPacket0 0x20002000600020002000200020005, extendPacket0 0x22222222120c4c8060604c804c800483⟩,
      ⟨extendPacket0 0x3900390039001b003b00120029002f, extendPacket0 0x50005000700070003000400060007, extendPacket0 0x285028502854422442266002a800483⟩,
      ⟨extendPacket0 0x6200620046003400fe00090032001b, extendPacket0 0x6000600080008000a000b00080005, extendPacket0 0x600660061818282824422a8066000000⟩,
      ⟨extendPacket0 0x1b001b000b00fe004200880088001b, extendPacket0 0x70007000b000e0002000200020005, extendPacket0 0x40a140a10891208a0000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x40a140a11d44445840062c8c63512802⟩,
      ⟨0, 2, extendPacket0 0x30e030e1e0f002a000007802f822828⟩,
      ⟨0, 3, extendPacket0 0x199d00002430000067810000⟩,
      ⟨1, 2, extendPacket0 0x23372337088864f80000600104d024b1⟩,
      ⟨1, 3, extendPacket0 0x895088800462f8200000000⟩,
      ⟨2, 3, extendPacket0 0x2a0000078000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2672


namespace Levine.ChartWalshPrice.SignedPivot4_2672

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2672 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2672 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2672
