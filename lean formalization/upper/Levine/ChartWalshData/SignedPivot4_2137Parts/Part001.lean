import Levine.ChartWalshData.SignedPivot4_2137Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_2137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 2137 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2137


namespace Levine.ChartWalshPrice.SignedPivot4_2137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 2137 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2137


namespace Levine.ChartWalshPrice.SignedPivot4_2137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 5 0

def blocks := masks 8 5 [
  0xcf00bf006f006e003e00cb00ab007b007a003a001a00c90099001800c70097001600c300a3005300520032001200c100910061]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0xe200e200e200e200e200e2006200620019006a001900f400f400fc00190019001900e2006200190062001100a100f4009100740074007400a100e2006200e2, fill 0x730273027302730273027302670267022ac118822ac16d086d0812882ac12ac12ac1730267022ac16702554141116d0841417908790879084111730267027302⟩,
  ⟨fill 0x7400740074007400740074007400f4006a00fc00e200620062006a00fc007400fc00f400f400e2000800e200d2000800f4008800880088004400f400f40074, fill 0x79087908790879087908790879086d081882128873026702670218821288790812886d086d0873027f80730273527f806d086b806b806b8079586d086d087908⟩,
  ⟨fill 0x880088008800880088008800c0008800fc00a800fc0088008800a8006a00e2006a00c0008800fc0074000800880062000800e200e200e2008800c000080088, fill 0x6b806b806b806b806b806b8015206b8012886bc412886b806b806bc418827302188215206b80128879087f806b8067027f807302730273026b8015207f806b80⟩,
  ⟨fill 0xc00074007400c000a000000000000000d2000000110000, fill 0x152079087908152014440000000000007352000055410000⟩,
  ⟨fill 0x620000000000000000000000000000, fill 0x67020000000000000000000000000000⟩], [
  ⟨0, 1, fill 0xba10ba10ba10ba10ba10ba115a10ba116880ab416880ba10ba10aa41c8223261c8215a10ba11688182007b800001222056017131712172301b015a10ba10b94⟩,
  ⟨0, 2, fill 0x1d291d291d291d291d291d2931090d2c1c8216883602070307371c821688292c168825090d3836020d810a0a09300ba1061c0b910b900ba10000258918191d1c⟩,
  ⟨0, 3, fill 0x13810db209301983000000000000000001b0000031b00000⟩,
  ⟨0, 4, fill 0x37c0000000000000000000000000000⟩,
  ⟨1, 2, fill 0x172317231723172317231723250307260ab51c8222850d090d3d16880aa52a050a9131030732229100000c191419182812161d191d181d290332318312131716⟩,
  ⟨1, 3, fill 0xa0a0ba102910a0a10c10000000000000a11000031b00000⟩,
  ⟨1, 4, fill 0xba10000000000000000000000000000⟩,
  ⟨2, 3, fill 0xd8106131723138900000000000000000938000000000000⟩,
  ⟨2, 4, fill 0x181c0000000000000000000000000000⟩,
  ⟨3, 4, fill 0x10c10000000000000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2137


namespace Levine.ChartWalshPrice.SignedPivot4_2137

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 2137 5 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2137
