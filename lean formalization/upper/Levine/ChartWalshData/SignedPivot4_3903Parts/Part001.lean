import Levine.ChartWalshData.SignedPivot4_3903Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_3903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 3903 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3903


namespace Levine.ChartWalshPrice.SignedPivot4_3903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 3903 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3903


namespace Levine.ChartWalshPrice.SignedPivot4_3903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0xcf00cf00cf009f007f00ad00ac00c900b9007900b800f400a300a2001200e1]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x19001900190011001100e20011002200e200e200d100e500d1001100810064, fill 0x2ac12ac12ac155415541790255416602790279024a4132494a4155414c517e18⟩,
  ⟨fill 0xea00ea00ea00e2002200d100e200340034003400e2001600f400f400640081, fill 0x68206820682790266024a41790278087808780879021e0a670867087e184c51⟩,
  ⟨fill 0xfc00fc00fc0034006000a000a000190011001100a000600008000800600060, fill 0x18881888188878080660196019602ac155415541196006607f807f8006600660⟩,
  ⟨fill 0xc000c000c000900000000000000000009000800000000000a000a000000000, fill 0x1f001f001f001910000000000000000019101904000000001960196000000000⟩], [
  ⟨0, 1, fill 0xc800c800c8011080660096809682a0118011801096806600356035606600660⟩,
  ⟨0, 2, fill 0x1280128012801912468a48c149826908110811084982060e0a3e0a3e061a0557⟩,
  ⟨0, 3, fill 0x143e143e143e4982000000000000000069086908000000000b960d9600000000⟩,
  ⟨1, 2, fill 0xa810a810a81180144d1498241c963361932190648d10359033700000557061e⟩,
  ⟨1, 3, fill 0x6908000000000000000029832983000000000356055700000000⟩,
  ⟨2, 3, fill 0x2983000000000000000049824982000000000909000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3903


namespace Levine.ChartWalshPrice.SignedPivot4_3903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 3903 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3903
