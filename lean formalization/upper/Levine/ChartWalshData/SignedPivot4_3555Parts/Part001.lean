import Levine.ChartWalshData.SignedPivot4_3555Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_3555

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0x4e004e004e004e00ab00a8006800a600c50082004200b300d100b100210081,
  0x8800880088007800d4]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xb100b100b100b1007100b1007100b10022007100b100b9002200ea00820022, fill 0x710171017101710154017101540171016602540171010e8166023c8242426602⟩,
  ⟨fill 0xe200e200e200e200f400e200e2002200710034003400340054003400540008, fill 0x43024302430243025d0843024302660254017808780878087948780879487f80⟩,
  ⟨fill 0xf400f400f400f4002200f400f4000800c8000800080022001100b900c80034, fill 0x5d085d085d085d0866025d085d087f805a807f807f80660255410e815a807808⟩,
  ⟨fill 0xc800c800c800c800c800c800c80034000000e20080009800000098000000b1, fill 0x5a805a805a805a805a805a805a8078080000430224245bb000005bb000007101⟩], [
  ⟨0, 1, fill 0x528052805280528000005280461423dc52804c8229d6305244c548d04a810919⟩,
  ⟨0, 2, fill 0x5280000000000a0a5509095e0c5c228860cc1a5048492a81⟩,
  ⟨0, 3, fill 0x430243024302430246424316461429d6000051d4348016080000420900002398⟩,
  ⟨1, 2, fill 0x1801180118011801180118010c95091d4702055705570000648218d242433311⟩,
  ⟨1, 3, fill 0x49084908490849080000491c49492ac1000051d4348000000000000000003a08⟩,
  ⟨2, 3, fill 0x4c4800000557031700000000000006810000000000001990⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3555


namespace Levine.ChartWalshPrice.SignedPivot4_3555

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 3555 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3555


namespace Levine.ChartWalshPrice.SignedPivot4_3555

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def guard (a b : ℕ) := decide (a < 16) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3555


namespace Levine.ChartWalshPrice.SignedPivot4_3555

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 4 3555 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3555
