import Levine.ChartWalshData.SignedPivot4_1591Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_1591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 1591 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1591


namespace Levine.ChartWalshPrice.SignedPivot4_1591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 1591 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1591


namespace Levine.ChartWalshPrice.SignedPivot4_1591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 5 0

def blocks := masks 8 5 [
  0xcb00cb00cb00cb00cb00cb00cb00cb00cb00cb00ab006b002b00aa006a004a002a006900490029006800e7006700e600a5002500c400a4002400e200420041]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x39003900390039003900390039003900390039003100310031003900390031003900f200a400fa00390031003100b100f2009200310051005100b100310092, fill 0x2a812a812a812a812a812a812a812a812a812a815501550155012a812a8155012a815f024b0820822a815501550166215f02554255015f415f41662155015542⟩,
  ⟨fill 0xac00ac00ac00ac00ac00ac00ac00ac00ac00ac00a400ac00ac00a400ac00a400ac00ac003900ac00f200f2000800f200c4000800f200f2009200a400a400a4, fill 0x34883488348834883488348834883488348834884b08348834884b0834884b08348834882a8134885f025f027f805f0241487f805f025f0255424b084b084b08⟩,
  ⟨fill 0x8800880088008800880088008800880088008800680080008000680048008000f20080004800310080002400a4002400e000a400a400080008000800800080, fill 0x4ca04ca04ca04ca04ca04ca04ca04ca04ca04ca075c03320332075c0759033205f02332075905501332078284b08782839604b084b087f807f807f8033203320⟩,
  ⟨fill 0x88000000000088008000000080000000800080000000c0008000000000008000e000c400a400c000000000, fill 0x4ca0000000004ca0332000003320000033203320000039303320000000003320396041484b08393000000000⟩,
  ⟨fill 0xe00080000000000000, fill 0x39603320000000000000⟩], [
  ⟨0, 1, fill 0xca20ca20ca20ca20ca20ca20ca20ca20ca20ca24c303132316009922642132226103130038200002368110800004868097100000a2000000000036013a213a1⟩,
  ⟨0, 2, fill 0x24d824d824d824d824d824d824d824d824d824d80000341a344805280528430a0528341810a320a00b12113013e04a92414813b0138221622148225a438a4389⟩,
  ⟨0, 3, fill 0x4918000000000e402190000021c200001a5000000000412007c00000000007900d82000010e023c000000000⟩,
  ⟨0, 4, fill 0x23982992000000000000⟩,
  ⟨1, 2, fill 0x288128812881288128812881288128812881288104831511154300000000515303511513000011c22a1918410000427149920000000000000351035151835183⟩,
  ⟨1, 3, fill 0x41c2000000000ac322c1000021c200000b581541000009490c4b000000000c1b060903510351036000000000⟩,
  ⟨1, 4, fill 0x3510000000000000000⟩,
  ⟨2, 3, fill 0x344a000049c219c0000000001990138203510000210b00000000⟩,
  ⟨3, 4, fill 0x1991000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1591


namespace Levine.ChartWalshPrice.SignedPivot4_1591

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 1591 5 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1591
