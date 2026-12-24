import Levine.ChartWalshData.SignedPivot4_1289Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 1289 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1289 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289


namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 1289 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289


namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289


namespace Levine.ChartWalshPrice.SignedPivot4_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 2 0

def packet4 : Section.Packet :=
  ⟨2, masks 8 2 [0xb400b400720051], 7, ![
    ⟨extendPacket4 0x310031003100f2, extendPacket4 0x5501550155011802⟩,
    ⟨extendPacket4 0x72007200640024, extendPacket4 0x601260127e087828⟩,
    ⟨extendPacket4 0x8000800080008, extendPacket4 0x7f807f807f807f80⟩,
    ⟨extendPacket4 0x90009000f20031, extendPacket4 0x7814781418025501⟩,
    ⟨extendPacket4 0x64006400b00080, extendPacket4 0x7e087e0878447810⟩,
    ⟨extendPacket4 0x40004000800050, extendPacket4 0x620062078100624⟩,
    ⟨extendPacket4 0xa000a000e000a0, extendPacket4 0x784078407e607840⟩], [
    ⟨16, [
      ⟨extendPacket4 0x31003100420008, extendPacket4 0x1000100180004, extendPacket4 0x5500550060061980⟩,
      ⟨extendPacket4 0xe200e200800015, extendPacket4 0xa000a0020000a, extendPacket4 0x1806180678000909⟩,
      ⟨extendPacket4 0x2400240016001d, extendPacket4 0x300030002a000e, extendPacket4 0x5028502812121089⟩,
      ⟨extendPacket4 0x15001500090008, extendPacket4 0x31003100350004, extendPacket4 0x90909090a140000⟩,
      ⟨extendPacket4 0x2c002c00420008, extendPacket4 0x34003400180004, extendPacket4 0x2a802a800000000⟩,
      ⟨extendPacket4 0x1d001d00420008, extendPacket4 0x35003500180004, extendPacket4 0x1089108900000000⟩,
      ⟨extendPacket4 0x26002600420008, extendPacket4 0x5a005a00180004, extendPacket4 0x606060600000000⟩], [
      ⟨0, 1, extendPacket4 0x553c553c0a160000⟩,
      ⟨0, 2, extendPacket4 0x5ecf5ecf00000000⟩,
      ⟨0, 3, extendPacket4 0x1472147244140000⟩,
      ⟨0, 4, extendPacket4 0x43e643e65d940000⟩,
      ⟨0, 5, extendPacket4 0x414e414e5d940000⟩,
      ⟨0, 6, extendPacket4 0x528052800000000⟩,
      ⟨1, 2, extendPacket4 0x4b3c4b3c0a1608da⟩,
      ⟨1, 3, extendPacket4 0x36021980⟩,
      ⟨1, 4, extendPacket4 0x16001636020000⟩,
      ⟨1, 5, extendPacket4 0x3c140000⟩,
      ⟨1, 6, extendPacket4 0x16001600000000⟩,
      ⟨2, 3, extendPacket4 0xa720a7200000181⟩,
      ⟨2, 4, extendPacket4 0xc650c65093f0000⟩,
      ⟨2, 5, extendPacket4 0xa640a64093f0000⟩,
      ⟨2, 6, extendPacket4 0x329032900000000⟩,
      ⟨3, 4, extendPacket4 0x16001608be0000⟩,
      ⟨3, 5, extendPacket4 0x8be0000⟩,
      ⟨3, 6, extendPacket4 0x16001600000000⟩,
      ⟨4, 5, extendPacket4 0x8be0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xa000a0002e0022, extendPacket4 0x400040001e0031, extendPacket4 0x78007800410a0606⟩,
      ⟨extendPacket4 0x420042001e00f4, extendPacket4 0x4a004a002e0032, extendPacket4 0x6006600640920618⟩,
      ⟨extendPacket4 0x2000200e80006, extendPacket4 0x6a006a00440033, extendPacket4 0x2222222201e0001e⟩,
      ⟨extendPacket4 0x14001400040022, extendPacket4 0x78007800620031, extendPacket4 0x2828282800780000⟩,
      ⟨extendPacket4 0x1c001c002e0022, extendPacket4 0x7c007c001e0031, extendPacket4 0x2a802a800000000⟩,
      ⟨extendPacket4 0x2d002d002e0022, extendPacket4 0x7d007d001e0031, extendPacket4 0x10a410a400000000⟩], [
      ⟨0, 1, extendPacket4 0x198010db⟩,
      ⟨0, 2, extendPacket4 0x16cc16cc00002758⟩,
      ⟨0, 3, extendPacket4 0x114c114c00001980⟩,
      ⟨0, 4, extendPacket4 0x13e413e4498220d8⟩,
      ⟨0, 5, extendPacket4 0x1464146450020000⟩,
      ⟨1, 2, extendPacket4 0xa640a6408be0504⟩,
      ⟨1, 3, extendPacket4 0x68cd68cd20bc1980⟩,
      ⟨1, 4, extendPacket4 0x2270227008da0000⟩,
      ⟨1, 5, extendPacket4 0x2be02be1aa90284⟩,
      ⟨1, 6, extendPacket4 0x8be0000⟩,
      ⟨2, 3, extendPacket4 0x94d094d01810000⟩,
      ⟨2, 4, extendPacket4 0x94d094d00000000⟩,
      ⟨2, 5, extendPacket4 0x601060108be0000⟩,
      ⟨2, 6, extendPacket4 0x1e50000⟩,
      ⟨3, 4, extendPacket4 0x16001628020000⟩,
      ⟨3, 5, extendPacket4 0x16001608be0000⟩,
      ⟨4, 5, extendPacket4 0xa640a6400000000⟩,
      ⟨5, 6, extendPacket4 0xa720000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x39003900080028, extendPacket4 0x5000500040054, extendPacket4 0x2a802a8007801980⟩,
      ⟨extendPacket4 0x1e001e00270011, extendPacket4 0x160016002b0058, extendPacket4 0x208a208a03031111⟩,
      ⟨extendPacket4 0xf400f4002f0019, extendPacket4 0x180018002f005c, extendPacket4 0x618061804830891⟩,
      ⟨extendPacket4 0xb000b00080028, extendPacket4 0x27002700040054, extendPacket4 0xc120c1200000000⟩], [
      ⟨0, 1, extendPacket4 0x446644661e000000⟩,
      ⟨0, 2, extendPacket4 0x64a864a801811801⟩,
      ⟨0, 3, extendPacket4 0x4470447019800000⟩,
      ⟨0, 4, extendPacket4 0x4466446600001801⟩,
      ⟨0, 5, extendPacket4 0x780078000000000⟩,
      ⟨1, 2, extendPacket4 0x4abd4abd0b970000⟩,
      ⟨1, 3, extendPacket4 0x40d940d91e000000⟩,
      ⟨1, 4, extendPacket4 0x62bf62bf00000000⟩,
      ⟨1, 5, extendPacket4 0x16001606010000⟩,
      ⟨2, 3, extendPacket4 0x8be0181⟩,
      ⟨2, 4, extendPacket4 0x2a802a80000095b⟩,
      ⟨2, 5, extendPacket4 0x94d094d01810000⟩,
      ⟨3, 4, extendPacket4 0x2a802a800001980⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x80008002600f8, extendPacket4 0x40004001a0064, extendPacket4 0x7800780120c01e0⟩,
      ⟨extendPacket4 0x27002700e4000a, extendPacket4 0x13001300220065, extendPacket4 0x303030306180066⟩,
      ⟨extendPacket4 0x2f002f0001002e, extendPacket4 0x17001700310067, extendPacket4 0x483048314140186⟩], [
      ⟨0, 1, extendPacket4 0x64a864a8141610f7⟩,
      ⟨0, 2, extendPacket4 0x67816781000020d8⟩,
      ⟨0, 3, extendPacket4 0x1ca81980⟩,
      ⟨0, 4, extendPacket4 0x8be0000⟩,
      ⟨0, 5, extendPacket4 0x14160000⟩,
      ⟨0, 6, extendPacket4 0x20d8⟩,
      ⟨1, 2, extendPacket4 0x43e643e600000284⟩,
      ⟨1, 3, extendPacket4 0x26bd1980⟩,
      ⟨1, 4, extendPacket4 0xebf0000⟩,
      ⟨1, 5, extendPacket4 0xebf0284⟩,
      ⟨2, 4, extendPacket4 0x780078000000000⟩,
      ⟨3, 4, extendPacket4 0x20bc0000⟩,
      ⟨4, 5, extendPacket4 0x8be0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2e002e0088002a, extendPacket4 0x5e005e00240035, extendPacket4 0x186018607800186⟩,
      ⟨extendPacket4 0xa000a0023000e, extendPacket4 0x6e006e00490037, extendPacket4 0x8a208a203030186⟩,
      ⟨extendPacket4 0x250025002b002a, extendPacket4 0x790079004d0035, extendPacket4 0x924092404830000⟩], [
      ⟨0, 1, extendPacket4 0x20d820d81e003003⟩,
      ⟨0, 2, extendPacket4 0x694c694c01812159⟩,
      ⟨0, 3, extendPacket4 0x16001619801980⟩,
      ⟨0, 4, extendPacket4 0x43e643e600000000⟩,
      ⟨0, 5, extendPacket4 0x2a802a800000000⟩,
      ⟨1, 2, extendPacket4 0x415841580a160284⟩,
      ⟨1, 3, extendPacket4 0x8cc08cc1e001980⟩,
      ⟨1, 4, extendPacket4 0x4267426700000000⟩,
      ⟨1, 5, extendPacket4 0x2be02be06010284⟩,
      ⟨1, 6, extendPacket4 0x6010000⟩,
      ⟨2, 3, extendPacket4 0x16001608be0000⟩,
      ⟨2, 4, extendPacket4 0xbe50be500000000⟩,
      ⟨2, 5, extendPacket4 0xbe50be501810000⟩,
      ⟨2, 6, extendPacket4 0x1810000⟩,
      ⟨3, 5, extendPacket4 0x16001600000000⟩,
      ⟨4, 5, extendPacket4 0xa640a6400000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x16001600170013, extendPacket4 0x120012001b0039, extendPacket4 0x12121212004b0033⟩,
      ⟨extendPacket4 0x30003001f001b, extendPacket4 0x230023001f003d, extendPacket4 0x12121212004b0033⟩], [
      ⟨0, 1, extendPacket4 0x16001607801801⟩,
      ⟨0, 2, extendPacket4 0x601115a⟩,
      ⟨0, 3, extendPacket4 0x19801980⟩,
      ⟨0, 4, extendPacket4 0x1464146419801801⟩,
      ⟨0, 5, extendPacket4 0x16cc16cc00000000⟩,
      ⟨1, 2, extendPacket4 0x5280977⟩,
      ⟨1, 3, extendPacket4 0x18011980⟩,
      ⟨1, 4, extendPacket4 0x16001618010000⟩,
      ⟨1, 5, extendPacket4 0x16001600000000⟩,
      ⟨2, 3, extendPacket4 0x93f1801⟩,
      ⟨2, 4, extendPacket4 0x6010601095b095b⟩,
      ⟨2, 5, extendPacket4 0x601060100000000⟩,
      ⟨3, 4, extendPacket4 0x1980⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1000100050002, extendPacket4 0x49004900530061, extendPacket4 0x550055002d0606⟩,
      ⟨extendPacket4 0x90009000d0026, extendPacket4 0x4d004d00570063, extendPacket4 0x550055002d0606⟩], [
      ⟨0, 1, extendPacket4 0x7803003⟩,
      ⟨0, 2, extendPacket4 0x1801180106012159⟩,
      ⟨0, 3, extendPacket4 0x1980⟩,
      ⟨0, 6, extendPacket4 0x1980198000000000⟩,
      ⟨1, 2, extendPacket4 0x5280504⟩,
      ⟨1, 3, extendPacket4 0x1980⟩,
      ⟨1, 5, extendPacket4 0x284⟩,
      ⟨2, 3, extendPacket4 0x16001600000000⟩,
      ⟨2, 4, extendPacket4 0x640000⟩,
      ⟨2, 6, extendPacket4 0x114c114c00640000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x17001700130017, extendPacket4 0x5b005b0079006b, extendPacket4 0x4b004b0033004b⟩,
      ⟨extendPacket4 0x1f001f001b001f, extendPacket4 0x5f005f007d006f, extendPacket4 0x4b004b0033004b⟩], [
      ⟨0, 1, extendPacket4 0x618061801e001801⟩,
      ⟨0, 2, extendPacket4 0x7e017e010601115a⟩,
      ⟨0, 3, extendPacket4 0x19801980⟩,
      ⟨0, 4, extendPacket4 0x780078019800000⟩,
      ⟨0, 5, extendPacket4 0x19800000⟩,
      ⟨0, 6, extendPacket4 0x1980198000001801⟩,
      ⟨1, 2, extendPacket4 0x414e414e0c17095b⟩,
      ⟨1, 3, extendPacket4 0x18011980⟩,
      ⟨1, 4, extendPacket4 0x18010000⟩,
      ⟨1, 5, extendPacket4 0x18010000⟩,
      ⟨2, 3, extendPacket4 0x93f1801⟩,
      ⟨2, 4, extendPacket4 0x5280528095b0000⟩,
      ⟨2, 5, extendPacket4 0x93f0000⟩,
      ⟨2, 6, extendPacket4 0x114c114c0064095b⟩,
      ⟨3, 6, extendPacket4 0x1980⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1289
