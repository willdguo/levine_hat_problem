import Levine.ChartWalshData.SignedPivot4_2025Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2025

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 2025 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2025


namespace Levine.ChartWalshPrice.SignedPivot4_2025

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 2025 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2025


namespace Levine.ChartWalshPrice.SignedPivot4_2025

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 4 0

def blocks := masks 8 4 [
  0x9e005e009c00ba007a001900b800c5006500530092004200f100a10041]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xd100d100d100d100d100d100e200d100e200e2001100d10011006200e20022, fill 0x5801580158015801580158016b0258016b026b0255415801554167066b026642⟩,
  ⟨fill 0xe200e200e200ea00fc00fc00fc00e2007100d1000800f4003400f400f40034, fill 0x6b026b026b0214820a880a880a886b02542158017f8075087848750875087848⟩,
  ⟨fill 0xf400fc00fc00fc00ea00ea00d100fc0008000800e200080008000800d10008, fill 0x75080a880a880a881482148258010a887f807f806b027f807f807f8058017f80⟩,
  ⟨fill 0x8800980090009000800098008800540080008000e2000000d100000000, fill 0x738473900c100c100c047390738479280c040c046b020000580100000000⟩], [
  ⟨0, 1, fill 0x51c81a101a2404fc18b0188448e41a30000019b40f1249b619b4528058a12ab5⟩,
  ⟨0, 2, fill 0x49b64a124a26189004fc04fc1a644a324141141d07b40000187e1878519c287d⟩,
  ⟨0, 3, fill 0x1c6c1c4c1c781089000041414c800d9051ac000049b000000000⟩,
  ⟨1, 2, fill 0x58f5489048a41475147514754a6648b0417c0536093d0a1111430a7349b62242⟩,
  ⟨1, 3, fill 0x1089108910890cc50cf10000108945804c800c0b5280000049b000000000⟩,
  ⟨2, 3, fill 0xce51089108900000000053600000d9000000000000000000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2025


namespace Levine.ChartWalshPrice.SignedPivot4_2025

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 2025 4 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2025
