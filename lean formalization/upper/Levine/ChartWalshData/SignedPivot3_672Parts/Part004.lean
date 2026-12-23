import Levine.ChartWalshData.SignedPivot3_672Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot3_672

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 3 672 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_672


namespace Levine.ChartWalshPrice.SignedPivot3_672

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 672 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 4 0

def packet0 : Section.Packet :=
  ⟨4, masks 7 4 [0x5000500050024001600720042007600240024005200120014004500120012, 0x1b001b001b003a0009006c005c00680038001800540014000a005900090018], 5, ![
    ⟨extendPacket0 0x75007500750059003200590019005900590059005100410075003a00240041, extendPacket0 0xe190e190e190881671208812ac1088108810881770177150e19189279187715⟩,
    ⟨extendPacket0 0x32003200320052007d006c002c0072005a005a00080008001e005900490024, extendPacket0 0x6712671267124432719924d8069845523bb23bb27f807f80618a088108957918⟩,
    ⟨extendPacket0 0x1800180018001800340072001800580018001800160016003400180032003a, extendPacket0 0x7f947f947f947f94790c45527f945dd47f947f941e0a1e0a790c7f9467121892⟩,
    ⟨extendPacket0 0x6000600060002c006000580020002c002c0024002000600060002000600060, extendPacket0 0x232023202320069823205dd40160069806987918016023202320016023202320⟩,
    ⟨extendPacket0 0x40004000400040004000600072006000400040005000400040006c00400040, extendPacket0 0x224022402240224022402320455223202240224022542240224024d822402240⟩], [
    ⟨16, [
      ⟨extendPacket0 0x180018001800520006001e002c0001000300030008000800150018000d0005, extendPacket0 0x40004000400020005000600020005000300030002000200090004000b000b, extendPacket0 0x7f807f807f804422001e61800618114400330033078007802828198002850505⟩,
      ⟨extendPacket0 0x2a002a002a000b000f00010018002a00010001001700170014001a00090001, extendPacket0 0x600060006000300130009000400060015001500150015001c000900120011, extendPacket0 0x1806180618060033004b55000780180600550055030303032828198002850505⟩,
      ⟨extendPacket0 0x150015001500180009001f000c000700020002001f001f00150018000d0005, extendPacket0 0x90009000900040016000f000a000b001600160017001700090004000b000b, extendPacket0 0x2121212121216180005534800198094200660066048304830000000000000000⟩,
      ⟨extendPacket0 0x520052005200190006001e002c0001000300030008000800150018000d0005, extendPacket0 0xa000a000a00110005000600020005000300030002000200090004000b000b, extendPacket0 0x44224422442220c1000000000000000000000000000000000000000000000000⟩,
      ⟨extendPacket0 0xd000d000d00010006001e002c0001000300030008000800150018000d0005, extendPacket0 0xd000d000d00150005000600020005000300030002000200090004000b000b, extendPacket0 0x285028502850550000000000000000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x27202720272004bf221b28a00a16001e02e302e301a101a12140000001b50665⟩,
      ⟨0, 2, extendPacket0 0x5a505a505a52140026f41200270188c008f008706042720080a18902b300000⟩,
      ⟨0, 3, extendPacket0 0x53605360536089600000000000008960000000000000000012619dc0353041f⟩,
      ⟨0, 4, extendPacket0 0x8d206700000000000002c102c100000000080a08712213052d⟩,
      ⟨1, 2, extendPacket0 0x7947794779474408000d44850da011f704bf40b7028702e32140000009380000⟩,
      ⟨1, 3, extendPacket0 0x633663366336409500003982008d01f3260462040000000003480000009f0353⟩,
      ⟨1, 4, extendPacket0 0x410221600000000000002e320eb01a101a123210000009f0000⟩,
      ⟨2, 3, extendPacket0 0x84008400844890000051a9015b00930000000001c500000129015203480000⟩,
      ⟨2, 4, extendPacket0 0x2140026f00000000000000000000066026810000087122080000⟩,
      ⟨3, 4, extendPacket0 0x22162216000000000126000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_672


namespace Levine.ChartWalshPrice.SignedPivot3_672

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 3 672 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 672 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_672


namespace Levine.ChartWalshPrice.SignedPivot3_672

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 3 672 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_672
