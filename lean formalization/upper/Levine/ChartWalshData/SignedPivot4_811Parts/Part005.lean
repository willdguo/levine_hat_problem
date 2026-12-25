import Levine.ChartWalshData.SignedPivot4_811Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_811

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_1_ok : Section.Common.valid 4 811 exterior0 rate0_1 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 811 exterior0 rate0_1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_811


namespace Levine.ChartWalshPrice.SignedPivot4_811

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0, rate0_1]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_811


namespace Levine.ChartWalshPrice.SignedPivot4_811

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 811 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  refine Pivot.valid_cons rate0_1_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_811


namespace Levine.ChartWalshPrice.SignedPivot4_811

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 811 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x34003400340034007100f200b30062, 0xa800a800a800a8009e0045009c00fc], 6, ![
    ⟨extendPacket0 0x3900390039003900da00f100f10091, extendPacket0 0x2a812a812a812a8148c2042104210541⟩,
    ⟨extendPacket0 0x7a007a007a007a00e4000800e400e4, extendPacket0 0x188218821882188229087f8029082908⟩,
    ⟨extendPacket0 0xb000b000b000b0009100b200b20018, extendPacket0 0x50445044504450440541362236227f84⟩,
    ⟨extendPacket0 0xe400e400e400e400b0009000d000da, extendPacket0 0x290829082908290850445014512448c2⟩,
    ⟨extendPacket0 0x880088008800880060006400400060, extendPacket0 0x2f902f902f902f900160791801300160⟩,
    ⟨extendPacket0 0xc800c800c800c8008800a000a80088, extendPacket0 0x2ea02ea02ea02ea02f9050402fc02f90⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1000100010001006a00430021000d, extendPacket0 0x150015001500150009000500090017, extendPacket0 0x14141414141414141806300305050285⟩,
      ⟨extendPacket0 0x6c006c006c006c0021000500030019, extendPacket0 0x18001800180018000c001900150021, extendPacket0 0x6180618061806180505002d030302d0⟩,
      ⟨extendPacket0 0x16001600160016001f000d00220001, extendPacket0 0x1a001a001a001a000f001b001c0025, extendPacket0 0x140a140a140a140a140a120c06060055⟩,
      ⟨extendPacket0 0x2000200020002001500120021000d, extendPacket0 0x260026002600260016002400090017, extendPacket0 0x6060606060606060909222200000000⟩], [
      ⟨0, 1, extendPacket0 0x2208220822082208081a220821160415⟩,
      ⟨0, 2, extendPacket0 0x12841284128412844c6a0023264b01c8⟩,
      ⟨0, 3, extendPacket0 0x282028202820282087d0023051f0000⟩,
      ⟨0, 4, extendPacket0 0x6b206b206b206b20888002304430415⟩,
      ⟨0, 5, extendPacket0 0x28202820282028200000000000001ab⟩,
      ⟨1, 2, extendPacket0 0x10061006100610060411124c00000697⟩,
      ⟨1, 3, extendPacket0 0x303f303f303f303f115a124c21210000⟩,
      ⟨1, 4, extendPacket0 0x1006100610061006015e124c21210000⟩,
      ⟨1, 5, extendPacket0 0x10061006100610060000220800000000⟩,
      ⟨2, 3, extendPacket0 0x5065000027170000⟩,
      ⟨2, 4, extendPacket0 0x10b510b510b510b504110000304c0697⟩,
      ⟨2, 5, extendPacket0 0x100610061006100600000023000003bf⟩,
      ⟨3, 4, extendPacket0 0xb300b300b300b30000000010060000⟩,
      ⟨4, 5, extendPacket0 0x4830483048304830483000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x390039003900390084002a00430018, extendPacket0 0x10001000100010012000e00050004, extendPacket0 0x2a802a802a802a802828198030031e00⟩,
      ⟨extendPacket0 0x2e002e002e002e0019002700160026, extendPacket0 0xe000e000e000e002400150016000e, extendPacket0 0x61806180618061802850090912121e00⟩,
      ⟨extendPacket0 0x17001700170017000c002f00190018, extendPacket0 0xf000f000f000f0032001700310004, extendPacket0 0x4b004b004b004b000078108922110000⟩], [
      ⟨0, 1, extendPacket0 0x1284128412841284094419ed00000476⟩,
      ⟨0, 2, extendPacket0 0x7a827a827a827a8201cc000012730000⟩,
      ⟨0, 3, extendPacket0 0x2310231023102310000004a000000528⟩,
      ⟨0, 4, extendPacket0 0x1cc000000370000⟩,
      ⟨0, 5, extendPacket0 0x944000000370000⟩,
      ⟨1, 2, extendPacket0 0x2802502112731210⟩,
      ⟨1, 3, extendPacket0 0x28b128b128b128b100000d8300000940⟩,
      ⟨1, 4, extendPacket0 0x280219ce00370000⟩,
      ⟨1, 5, extendPacket0 0x2018000000000000⟩,
      ⟨2, 3, extendPacket0 0x502100001210⟩,
      ⟨2, 4, extendPacket0 0x307b0000⟩,
      ⟨2, 5, extendPacket0 0x92000022080000⟩,
      ⟨4, 5, extendPacket0 0xf5000000370000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2f002f002f002f002b000800150084, extendPacket0 0x1b001b001b001b0015000200030012, extendPacket0 0x48304830483048308a2660028282828⟩,
      ⟨extendPacket0 0x2c002c002c002c000a002200a40015, extendPacket0 0x280028002800280019000c00120013, extendPacket0 0x78007800780078008a2660028282828⟩,
      ⟨extendPacket0 0x3000300030003002b000800150084, extendPacket0 0x330033003300330015000200030012, extendPacket0 0x3030303030303030000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x295e201c⟩,
      ⟨0, 2, extendPacket0 0x9d6000000000940⟩,
      ⟨0, 3, extendPacket0 0xba10ba10ba10ba1009204a005280000⟩,
      ⟨0, 4, extendPacket0 0xa0a0a0a0a0a0a0a01cc000000000528⟩,
      ⟨0, 5, extendPacket0 0x4830483048304830000000000000000⟩,
      ⟨1, 2, extendPacket0 0x364500000000⟩,
      ⟨1, 3, extendPacket0 0xb300b300b300b30923720a00000000⟩,
      ⟨1, 4, extendPacket0 0x5280528052805280000000008480000⟩,
      ⟨1, 5, extendPacket0 0x2820282028202820000000000000000⟩,
      ⟨2, 3, extendPacket0 0x502105280000⟩,
      ⟨2, 4, extendPacket0 0x47600002121054b⟩,
      ⟨3, 4, extendPacket0 0x9230923092309230139000000000000⟩,
      ⟨4, 5, extendPacket0 0x4830483048304830483000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_811
