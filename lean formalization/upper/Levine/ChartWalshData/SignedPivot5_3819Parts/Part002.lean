import Levine.ChartWalshData.SignedPivot5_3819Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_3819

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 3819 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3819


namespace Levine.ChartWalshPrice.SignedPivot5_3819

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 3819 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3819


namespace Levine.ChartWalshPrice.SignedPivot5_3819

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 4 0

def blocks := masks 9 4 [
  0x1bd01bd01bd01bd01bd01bd01bd01bd015b0037002600e300d10086008600e6,
  0x1bb011b00cb]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0xe200e200e200e200e200e200e200e20134011101e2012101e201e201e2012a, fill 0x69226922692269226922692269226922292804413822041138223822382248a2⟩,
  ⟨fill 0x40004000400040004000400040004000e201e200c801640154015001500034, fill 0x50405040504050405040504050405046922382270802c382c68541054107828⟩,
  ⟨fill 0x1500150015001500150015001500150014000c8014000c800c801f401f401a8, fill 0x54105410541054105410541054105410540470805404708070802628262824c0⟩,
  ⟨fill 0xc800c800c800c800c800c800c800c80050014001c001e201500108010801c0, fill 0x70807080708070807080708070807080051054045e00382254102e802e805e00⟩,
  ⟨fill 0xc80154000001600000000000000000, fill 0x70802c68000054400000000000000000⟩], [
  ⟨0, 1, fill 0x5a0800003501000000002a80⟩,
  ⟨0, 2, fill 0x7088708870887088708870887088708820a0065470880000633018d018912608⟩,
  ⟨0, 3, fill 0x510d510d510d510d510d510d510d510d00000000000006544589107810390c60⟩,
  ⟨0, 4, fill 0x1310000000000000000000000000000⟩,
  ⟨1, 2, fill 0x50285028350133623332160616470682⟩,
  ⟨1, 3, fill 0x75b075b075b075b075b075b075b075b000070880c1f33550000160616470c60⟩,
  ⟨1, 4, fill 0x50280000000000000000000000000000⟩,
  ⟨2, 3, fill 0x640c640c640c640c640c640c640c640c000035010000636000000c740c740000⟩,
  ⟨2, 4, fill 0x64180073000000000000000000000000⟩,
  ⟨3, 4, fill 0x74f0000000045890000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3819


namespace Levine.ChartWalshPrice.SignedPivot5_3819

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 3819 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3819
