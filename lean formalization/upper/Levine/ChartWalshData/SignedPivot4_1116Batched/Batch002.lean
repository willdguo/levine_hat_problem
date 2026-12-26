import Levine.ChartWalshData.SignedPivot4_1116Batched.Batch001

namespace Levine.ChartWalshPrice.SignedPivot4_1116

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 1116 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 1116 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1116

namespace Levine.ChartWalshPrice.SignedPivot4_1116

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1116

namespace Levine.ChartWalshPrice.SignedPivot4_1116

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1116 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1116

namespace Levine.ChartWalshPrice.SignedPivot4_1116

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1116 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 5 0

def packet0 : Section.Packet :=
  ⟨5, masks 8 5 [0x820082008200820082008200820082008200820082008200820082008200b400b30082008200b10082008300f300b200c500f500c600f600b600c6009500f4, 0x7d007d007d007d007d007d007d007d007d007d007d007d007d007d007d00cb008d00bc003c003c00fd00bd007d003c00fb00cb00f800c800cb009b00c800c8], 3, ![
    ⟨extendPacket0 0x500050005000500050005000500050005000500050005000500050005000300070001000100020005000700070001000700070001000100070007004a0001, extendPacket0 0x2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d2d33334b4b5555555566662d2d4b4b4b4b55554b4b4b4b555555554b4b4b4b1cc65555⟩,
    ⟨extendPacket0 0x41004100410041004100410041004100410041004100410041004100410009000b00c700c3000c00c7000b0041000c000a000a000600060009004300e60002, extendPacket0 0x5075507550755075507550755075507550755075507550755075507550752ad54cb3476b3f1307f8476b4cb3507507f819e619e61e1e1e1e2ad53613126e6666⟩,
    ⟨extendPacket0 0x82008200820082008200820082008200820082008200820082008200820014001200e300e7001500e6001300820016001200130018001200130082008e0014, extendPacket0 0x6f666f666f666f666f666f666f666f666f666f666f666f666f666f666f66787c66623f43473b2d29126e33376f661e1a666233377f84666233376f66689e787c⟩], [
    ⟨16, [
      ⟨extendPacket0 0x5000500050005000500050005000500050005000500050005000500050017000c00010001000e000500180082001a001800140019001300140082008e0015, extendPacket0 0x10001000100010001000100010001000100010001000100010001000100050003000100010003000100060004000600060005000500050005000400040005, extendPacket0 0x2424242424242424242424242424242424242424242424242424242424240303061850055005601828283480242408a23480601820c121215028242460060909⟩,
      ⟨extendPacket0 0x8200820082008200820082008200820082008200820082008200820082001d00150024002400170024001f0085001b001f001e001f0015001d008500220017, extendPacket0 0x40004000400040004000400040004000400040004000400040004000400060005000600060005000700070005000700070007000700070007000500070007, extendPacket0 0x6666666666666666666666666666666666666666666666666666666666664209240978007800484828283480242408a23480601820c121215028242460060909⟩,
      ⟨extendPacket0 0x8700870087008700870087008700870087008700870087008700870087001e0019002500250019000500180082001a001800140019001300140082008e0015, extendPacket0 0x50005000500050005000500050005000500050005000500050005000500070006000700070006000100060004000600060005000500050005000400040005, extendPacket0 0x424242424242424242424242424242424242424242424242424242424242410a2211280528052850000000000000000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x4122412241224122412241224122412241224122412241224122412241222f6f101d48c7381f4470383626a1442234aa16a2401f23454523623e0522208a59e5⟩,
      ⟨0, 2, extendPacket0 0x36c736c736c736c736c736c736c736c736c736c736c736c736c736c736c768cd2208384f48977c2069223c2164150d8a352200c602161c022a9430a7702c44e6⟩,
      ⟨1, 2, extendPacket0 0x1a901a901a901a901a901a901a901a901a901a901a901a901a901a901a92423351c505050500c3e099c0a09408b1501030a6053219574211a2a018b74855c4d⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1116

namespace Levine.ChartWalshPrice.SignedPivot4_1116

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 1116 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1116 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1116

namespace Levine.ChartWalshPrice.SignedPivot4_1116

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 1116 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1116
