import Levine.ChartWalshData.SignedPivot3_681Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot3_681

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 7 5 0

def blocks := masks 7 5 [
  0x4f004f004f004f004f004f004f004f006c00490056004300520021002200330057000700420047000700570014001400470076001400110013006100510021,
  0x6e001d006c00280018002c006a006a003a00790049006b001a0048003a0018001800180066]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x1900190019001900190019001900190011006a0065004100510042001100110011006500110049006500190041006a004100390049002c0019007c00220042, fill 0x2ac12ac12ac12ac12ac12ac12ac12ac155413e820a497351734540625541554155410a4955410cd10a492ac173513e8273512ba10cd106982ac1208867064062⟩,
  ⟨fill 0x7400740074007400740074007400740048001900080024007400540054007c006a001e0024006a001e003400480041006a004a006a001900240060007c0008, fill 0x5f085f085f085f085f085f085f085f0859842ac17f8079185f085e685e6820883e82618a79183e82618a790c598473513e823fe23e822ac17918276420887f80⟩,
  ⟨fill 0x48004800480048004800480048004800280048003400080050004800580048003c00200028002800480058002800480074006000480040003a003900190061, fill 0x598459845984598459845984598459847ee05984790c7f802610598459905984068c01607ee07ee0598459907ee059845f0827645984260418922ba12ac17231⟩,
  ⟨fill 0x200000000000000039000000700050005800000074002800000000000000000058002000000000007800200054, fill 0x1600000000000002ba1000027702610599000005f087ee00000000000000000599001600000000058f001605e68⟩,
  ⟨fill 0x580000, fill 0x59900000⟩], [
  ⟨0, 1, fill 0x9b609b609b609b609b609b609b609b610e810e8092e0ba2269040351912209402900870186006600854099210e811ac0708105410e82624089220a121a04229⟩,
  ⟨0, 2, fill 0xb2a0b2a0b2a0b2a0b2a0b2a0b2a0b2a119e03a80bb2093e07aa40a0184801ca14b2000019080000006a2906118e1321262201ca148a22a1281c209421584248⟩,
  ⟨0, 3, fill 0x15500000000000000f40000310a1622006a000006a200000000000000000000112200000000000020a121580000⟩,
  ⟨0, 4, fill 0x21a00000⟩,
  ⟨1, 2, fill 0xa810a810a810a810a810a810a810a811143128a0a19033723a3480311430000361001c111434049088828a11143128a2301000005a806a82885203820924428⟩,
  ⟨1, 3, fill 0x18600000000016840928000044a001c10000000000000000000001450000000020a120920000⟩,
  ⟨1, 4, fill 0x21a00000⟩,
  ⟨2, 3, fill 0x182a0000114322a201c10000000001c1000000000000000001ab00000000000000ac000004c2⟩,
  ⟨2, 4, fill 0x1ca0000⟩,
  ⟨3, 4, fill 0x1ca0000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_681


namespace Levine.ChartWalshPrice.SignedPivot3_681

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 3 681 5 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_681


namespace Levine.ChartWalshPrice.SignedPivot3_681

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 32) && (lane 7 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_681


namespace Levine.ChartWalshPrice.SignedPivot3_681

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 3 681 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns3 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot3_681
