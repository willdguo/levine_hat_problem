import Levine.ChartWalshData.SignedPivot4_3636Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_3636

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 3636 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3636 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3636


namespace Levine.ChartWalshPrice.SignedPivot4_3636

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 3636 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3636


namespace Levine.ChartWalshPrice.SignedPivot4_3636

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3636


namespace Levine.ChartWalshPrice.SignedPivot4_3636

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x3b], 7, ![
    ⟨extendPacket2 0x91, extendPacket2 0x1041⟩,
    ⟨extendPacket2 0x34, extendPacket2 0x7808⟩,
    ⟨extendPacket2 0x22, extendPacket2 0x6602⟩,
    ⟨extendPacket2 0xc0, extendPacket2 0x4604⟩,
    ⟨extendPacket2 0x58, extendPacket2 0x7c90⟩,
    ⟨extendPacket2 0x68, extendPacket2 0x7ce0⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x4500⟩], [
    ⟨16, [
      ⟨extendPacket2 0x34, extendPacket2 0x2, extendPacket2 0x7800⟩,
      ⟨extendPacket2 0x22, extendPacket2 0x4, extendPacket2 0x6600⟩,
      ⟨extendPacket2 0x4, extendPacket2 0x32, extendPacket2 0x2850⟩,
      ⟨extendPacket2 0x12, extendPacket2 0x34, extendPacket2 0x2222⟩,
      ⟨extendPacket2 0x43, extendPacket2 0x3d, extendPacket2 0x33⟩,
      ⟨extendPacket2 0x11, extendPacket2 0x41, extendPacket2 0x1441⟩], [
      ⟨0, 1, extendPacket2 0x3062⟩,
      ⟨0, 2, extendPacket2 0x205b⟩,
      ⟨0, 3, extendPacket2 0x61⟩,
      ⟨0, 4, extendPacket2 0x557⟩,
      ⟨0, 5, extendPacket2 0x61⟩,
      ⟨0, 6, extendPacket2 0x61⟩,
      ⟨1, 2, extendPacket2 0x4b00⟩,
      ⟨1, 3, extendPacket2 0x6302⟩,
      ⟨1, 4, extendPacket2 0x2d34⟩,
      ⟨1, 5, extendPacket2 0x2802⟩,
      ⟨1, 6, extendPacket2 0x5431⟩,
      ⟨2, 3, extendPacket2 0x6432⟩,
      ⟨2, 4, extendPacket2 0x2d34⟩,
      ⟨2, 5, extendPacket2 0x225d⟩,
      ⟨2, 6, extendPacket2 0x4408⟩,
      ⟨3, 4, extendPacket2 0x730⟩,
      ⟨3, 5, extendPacket2 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x16, extendPacket2 0x6, extendPacket2 0xa0a⟩,
      ⟨extendPacket2 0x47, extendPacket2 0xf, extendPacket2 0x4848⟩,
      ⟨extendPacket2 0x4e, extendPacket2 0x16, extendPacket2 0x4092⟩,
      ⟨extendPacket2 0x9, extendPacket2 0x19, extendPacket2 0x2d0⟩], [
      ⟨0, 1, extendPacket2 0x595e⟩,
      ⟨0, 2, extendPacket2 0x1768⟩,
      ⟨0, 4, extendPacket2 0x15de⟩,
      ⟨1, 2, extendPacket2 0x5301⟩,
      ⟨1, 3, extendPacket2 0x838⟩,
      ⟨1, 4, extendPacket2 0x51b7⟩,
      ⟨2, 3, extendPacket2 0x4338⟩,
      ⟨2, 4, extendPacket2 0x2b6⟩,
      ⟨3, 4, extendPacket2 0xb0⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x18, extendPacket2 0x58, extendPacket2 0x5500⟩,
      ⟨extendPacket2 0x4d, extendPacket2 0x63, extendPacket2 0x5028⟩,
      ⟨extendPacket2 0x1c, extendPacket2 0x6a, extendPacket2 0x4c8⟩,
      ⟨extendPacket2 0xa, extendPacket2 0x6c, extendPacket2 0x1e0⟩], [
      ⟨0, 1, extendPacket2 0x715c⟩,
      ⟨0, 2, extendPacket2 0x250c⟩,
      ⟨0, 3, extendPacket2 0x1058⟩,
      ⟨0, 4, extendPacket2 0x586⟩,
      ⟨0, 5, extendPacket2 0xb0⟩,
      ⟨0, 6, extendPacket2 0x1058⟩,
      ⟨1, 2, extendPacket2 0x4b00⟩,
      ⟨1, 3, extendPacket2 0x4338⟩,
      ⟨1, 4, extendPacket2 0x5107⟩,
      ⟨1, 5, extendPacket2 0x51b7⟩,
      ⟨1, 6, extendPacket2 0x7c33⟩,
      ⟨2, 4, extendPacket2 0x888⟩,
      ⟨2, 5, extendPacket2 0x61⟩,
      ⟨2, 6, extendPacket2 0x6104⟩,
      ⟨3, 5, extendPacket2 0x61⟩,
      ⟨4, 6, extendPacket2 0xd0e⟩,
      ⟨5, 6, extendPacket2 0x557⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x4a, extendPacket2 0x24, extendPacket2 0x8a2⟩,
      ⟨extendPacket2 0xd, extendPacket2 0x2b, extendPacket2 0x40a1⟩,
      ⟨extendPacket2 0x1b, extendPacket2 0x2d, extendPacket2 0x4803⟩], [
      ⟨0, 1, extendPacket2 0x2863⟩,
      ⟨0, 2, extendPacket2 0x205b⟩,
      ⟨0, 3, extendPacket2 0x1058⟩,
      ⟨0, 5, extendPacket2 0xb0⟩,
      ⟨1, 2, extendPacket2 0x730⟩,
      ⟨1, 3, extendPacket2 0x7b03⟩,
      ⟨1, 4, extendPacket2 0x586⟩,
      ⟨1, 5, extendPacket2 0x61⟩,
      ⟨2, 3, extendPacket2 0x6432⟩,
      ⟨2, 4, extendPacket2 0x780⟩,
      ⟨2, 5, extendPacket2 0x61⟩,
      ⟨3, 4, extendPacket2 0x780⟩,
      ⟨3, 5, extendPacket2 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x7, extendPacket2 0x47, extendPacket2 0x4848⟩,
      ⟨extendPacket2 0x49, extendPacket2 0x51, extendPacket2 0x2850⟩,
      ⟨extendPacket2 0xe, extendPacket2 0x5e, extendPacket2 0x6018⟩], [
      ⟨0, 1, extendPacket2 0x715c⟩,
      ⟨0, 2, extendPacket2 0x1058⟩,
      ⟨0, 4, extendPacket2 0x1058⟩,
      ⟨1, 2, extendPacket2 0x7905⟩,
      ⟨1, 3, extendPacket2 0x203a⟩,
      ⟨1, 4, extendPacket2 0x593f⟩,
      ⟨2, 3, extendPacket2 0x4408⟩,
      ⟨2, 4, extendPacket2 0x730⟩,
      ⟨3, 4, extendPacket2 0x730⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1f, extendPacket2 0x1f, extendPacket2 0x4c8⟩,
      ⟨extendPacket2 0x5c, extendPacket2 0x22, extendPacket2 0x4c8⟩], [
      ⟨0, 1, extendPacket2 0x203a⟩,
      ⟨0, 2, extendPacket2 0x3554⟩,
      ⟨0, 3, extendPacket2 0x1058⟩,
      ⟨0, 4, extendPacket2 0x10e8⟩,
      ⟨0, 5, extendPacket2 0x1058⟩,
      ⟨1, 2, extendPacket2 0x1039⟩,
      ⟨1, 3, extendPacket2 0x1039⟩,
      ⟨1, 4, extendPacket2 0x1089⟩,
      ⟨1, 5, extendPacket2 0x1089⟩,
      ⟨2, 4, extendPacket2 0x780⟩,
      ⟨3, 4, extendPacket2 0x780⟩,
      ⟨4, 5, extendPacket2 0x586⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x3, extendPacket2 0x75, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0xb3, extendPacket2 0x5, extendPacket2 0x2442⟩,
      ⟨extendPacket2 0x87, extendPacket2 0x7, extendPacket2 0xa41⟩,
      ⟨extendPacket2 0xf4, extendPacket2 0xa, extendPacket2 0x1e00⟩], [
      ⟨0, 1, extendPacket2 0x1801⟩,
      ⟨0, 2, extendPacket2 0x1768⟩,
      ⟨0, 4, extendPacket2 0x1089⟩,
      ⟨0, 5, extendPacket2 0x1089⟩,
      ⟨0, 6, extendPacket2 0x1039⟩,
      ⟨1, 3, extendPacket2 0x1801⟩,
      ⟨1, 4, extendPacket2 0x586⟩,
      ⟨1, 5, extendPacket2 0xd1⟩,
      ⟨2, 3, extendPacket2 0x730⟩,
      ⟨2, 4, extendPacket2 0x2802⟩,
      ⟨2, 5, extendPacket2 0x205b⟩,
      ⟨2, 6, extendPacket2 0x203a⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x15, extendPacket2 0x73, extendPacket2 0x2828⟩,
      ⟨extendPacket2 0x44, extendPacket2 0x7a, extendPacket2 0x6060⟩,
      ⟨extendPacket2 0xa5, extendPacket2 0x3, extendPacket2 0x4848⟩], [
      ⟨0, 1, extendPacket2 0x6104⟩,
      ⟨0, 4, extendPacket2 0x10e8⟩,
      ⟨0, 5, extendPacket2 0x10e8⟩,
      ⟨0, 6, extendPacket2 0x1058⟩,
      ⟨1, 2, extendPacket2 0x730⟩,
      ⟨1, 3, extendPacket2 0x6302⟩,
      ⟨1, 4, extendPacket2 0x598f⟩,
      ⟨1, 5, extendPacket2 0x598f⟩,
      ⟨1, 6, extendPacket2 0x5c09⟩,
      ⟨3, 5, extendPacket2 0x61⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3636
