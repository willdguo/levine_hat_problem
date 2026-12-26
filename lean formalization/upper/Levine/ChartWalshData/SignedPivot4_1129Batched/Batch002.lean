import Levine.ChartWalshData.SignedPivot4_1129Batched.Batch001

namespace Levine.ChartWalshPrice.SignedPivot4_1129

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 1129 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1129 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1129

namespace Levine.ChartWalshPrice.SignedPivot4_1129

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rate0_1 : Section.Common := Section.Common.byCols 4 16 ![0x20000002000008282a8aa2828, 0x84c4cccc4c4c, 0x10000000000000000000000000002000000200000064600006464, 0x9090f0f07060, 0x1000000000000000000010000000000000000000000005a1a5848, 0x10000000000000000000014142c3c3828, 0x96901000, 0x200d600fd006c00, 0x100000000000000000002548255a84528, 0x10000000000000000020012c421cc3148, 0x10000000000000000000000000000000000000002904699621960, 0x20020006d00ff00960, 0x100000000000000000000000000020000000000028452a5482148, 0x200200c214c32c412c, 0x2000000000002409669924904]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1129

namespace Levine.ChartWalshPrice.SignedPivot4_1129

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 1129 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1129 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1129

namespace Levine.ChartWalshPrice.SignedPivot4_1129

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1129

namespace Levine.ChartWalshPrice.SignedPivot4_1129

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1129 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1129

namespace Levine.ChartWalshPrice.SignedPivot4_1129

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1129 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 4 0

def packet0 : Section.Packet :=
  ⟨4, masks 8 4 [0x3700370037003700370037009100b1008600f100d20085000500d600060076, 0x280028002800280028002800be009e00f9008e00ad00fa007a00a900790009], 3, ![
    ⟨extendPacket0 0x3000300030003000300030006009c00060006000500050005000600060006, extendPacket0 0x3333333333333333333333331e1e14cc1e1e1e1e2d2d2d2d2d2d1e1e1e1e1e1e⟩,
    ⟨extendPacket0 0xc300c300c300c300c300c300dc00e8002100df006f00dc009800c700410042, extendPacket0 0x25232523252325232523252311ec69c0550522df31bb11ec6cb45d5b50756346⟩,
    ⟨extendPacket0 0xea00ea00ea00ea00ea00ea0064002b00410066000c006500ea00e600800080, extendPacket0 0xfa60fa60fa60fa60fa60fa67d084ce350751b6e07f8285d0fa6085e13301330⟩], [
    ⟨8, [
      ⟨extendPacket0 0x3000300030003000300030006007400210006006a0005000500c700c100c2, extendPacket0 0x1000100010001000100010001000300020001000300010001000200060006, extendPacket0 0x33003300330033003300330001e2d0050051806180628050924414141416060⟩,
      ⟨extendPacket0 0xe900e900e900e900e900e90062002b002700660066006500ea00c100c700c4, extendPacket0 0x5000500050005000500050005000400030004000700040004000300070007, extendPacket0 0x20942094209420942094209460060c2148031806180628050924414141416060⟩,
      ⟨extendPacket0 0x290029002900290029002900be00c300660006006a0005000500c700c100c2, extendPacket0 0x6000600060006000600060007000600070001000300010001000200060006, extendPacket0 0x2a802a802a802a802a802a806018212118060000000000000000000000000000⟩,
      ⟨extendPacket0 0x2a002a002a002a002a002a0006007400210006006a0005000500c700c100c2, extendPacket0 0x7000700070007000700070001000300020001000300010001000200060006, extendPacket0 0x924092409240924092409240000000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x21662166216621662166216638192d52403409440550005b01a2618d42516250⟩,
      ⟨0, 2, extendPacket0 0xbf30bf30bf30bf30bf30bf3101b05501d0318534917294d39c405c801142264⟩,
      ⟨1, 2, extendPacket0 0x2970297029702970297029778062969041c0c141d03050b2121060c06940615⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1129
