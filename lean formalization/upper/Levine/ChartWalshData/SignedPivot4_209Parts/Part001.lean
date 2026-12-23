import Levine.ChartWalshData.SignedPivot4_209Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_209

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 209 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_209


namespace Levine.ChartWalshPrice.SignedPivot4_209

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 209 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_209


namespace Levine.ChartWalshPrice.SignedPivot4_209

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 5 0

def blocks := masks 8 5 [
  0x9f006f009a006a00e9003900e600a600b500a500950065003500e30093005300330031]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x710071007100710071007100710071007100710071007100710071007100310039007100d2009a007100b100d2001200d2009200f2003100710031005100f2, fill 0x56415641564156415641564156415641564156415641564156415641564155412ac156416c4210c256415c616c4266626c426f426c5255415641554156516c52⟩,
  ⟨fill 0xd200d200d200d200d200d200d200d200d200d200d200d200d200d2009a00d200ac00e400a400ac009200d200b1007100710031005100a4002400a400c400c4, fill 0x6c426c426c426c426c426c426c426c426c426c426c426c426c426c4210c26c420ec8724871480ec86f426c425c61564156415541565171487868714872587258⟩,
  ⟨fill 0xe400e400e400e400e400e400e400e400e400e400e400e400e400e4005800a4005800d200310058000800480048004800480008004800080048000800480048, fill 0x724872487248724872487248724872487248724872487248724872487c8471487c846c4255417c847f807c807c807c807c807f807c807f807c807f807c807c80⟩], [
  ⟨0, 1, fill 0x23e823e823e823e823e823e823e823e823e823e823e823e823e823e814ac21f824a6244205d1149513a03480348034801c8c13a01ca825921c8625a634803480⟩,
  ⟨0, 2, fill 0x2442244224422442244224422442244224422442244224422442244210c2244204c822d821d804c8036224421441144114411179141d215a184e216e301e301c⟩,
  ⟨1, 2, fill 0x7e107e107e107e107e107e107e107e107e107e107e107e107e107e1144105f120c106d1244210c212791441244224420c4e03620c3605531441056714172416⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_209


namespace Levine.ChartWalshPrice.SignedPivot4_209

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 209 5 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_209
