import Levine.ChartWalshData.SignedPivot4_2240Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2240

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 2240 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2240


namespace Levine.ChartWalshPrice.SignedPivot4_2240

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 2240 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2240


namespace Levine.ChartWalshPrice.SignedPivot4_2240

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 5 0

def blocks := masks 8 5 [
  0xcf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf00cf00af007f004f006e005e00ab005a00a9005700a600960036006300a2007200b100a10061]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0xb100b100b100b100b100b100b100b100b100b100b100b100b100b100b900ea00b900b900b900b900b900e200b100b100b100b100b100b100b100e200e200e2, fill 0x5f015f015f015f015f015f015f015f015f015f015f015f015f015f0120811282208120812081208120816d025f015f015f015f015f015f015f016d026d026d02⟩,
  ⟨fill 0xea00ea00ea00ea00ea00ea00ea00ea00ea00ea00ea00ea00ea00ea00ea00f400e200ea00e200f400f400f400e2002200e200e200f400f40054003400f400f4, fill 0x12821282128212821282128212821282128212821282128212821282128273086d0212826d027308730873086d0266226d026d02730873087948782873087308⟩,
  ⟨fill 0x88008800880088008800880088008800880088008800880088008800fc009800f400fc00fc00ea00e200b900340034005400540042004000420008004000b1, fill 0x758475847584758475847584758475847584758475847584758475840c88759073080c880c8812826d02208178287828794879486742012467427f8001245f01⟩,
  ⟨fill 0x88000000c800800098008800980088000000000000000000000022000000b100710000, fill 0x7584000074a00a04759075847590758400000000000000000000662200005f0154210000⟩,
  ⟨fill 0xc800000000000000000000000000000000000000000000000000000000, fill 0x74a000000000000000000000000000000000000000000000000000000000⟩], [
  ⟨0, 1, fill 0x11fc11fc11fc11fc11fc11fc11fc11fc11fc11fc11fc11fc11fc11fc30bc11d12180229c24b022c02190343538cc487c31a831a825a22594035619d5159407b5⟩,
  ⟨0, 2, fill 0x12aa12aa12aa12aa12aa12aa12aa12aa12aa12aa12aa12aa12aa12aa24b6132c2180289624b022c02190219429d6427625a225a231a80360095c1258212123bc⟩,
  ⟨0, 3, fill 0x140a000000000a0a208a208a000010890000000000000000000020bc00002a8010bc0000⟩,
  ⟨1, 2, fill 0x1301130113011301130113011301130113011301130113011301130114b51287342114e124b030b43431219419d54a8115a115a115a103600ba10000212125a2⟩,
  ⟨1, 3, fill 0x240900001089000024093003048304830000000000000000000004b5000029d604b60000⟩,
  ⟨1, 4, fill 0x240900000000000000000000000000000000000000000000000000000000⟩,
  ⟨2, 3, fill 0x300300000483000004831089108900000000000000000000000000000000000000000000⟩,
  ⟨2, 4, fill 0x300300000000000000000000000000000000000000000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2240


namespace Levine.ChartWalshPrice.SignedPivot4_2240

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 2240 5 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2240
