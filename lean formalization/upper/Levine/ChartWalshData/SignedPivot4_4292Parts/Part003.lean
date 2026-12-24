import Levine.ChartWalshData.SignedPivot4_4292Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4292

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4292


namespace Levine.ChartWalshPrice.SignedPivot4_4292

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4292 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4292


namespace Levine.ChartWalshPrice.SignedPivot4_4292

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4292 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0xf200f200b400770031007a00ff00b9], 7, ![
    ⟨extendPacket0 0x310031003100910042003100990042, extendPacket0 0x5401540154015f016222540120816222⟩,
    ⟨extendPacket0 0x5400540042004200f40054004200fc, extendPacket0 0x7c287c286222622277287c28622208a8⟩,
    ⟨extendPacket0 0xa800a800a800080008004200fc0099, extendPacket0 0x7480748074807f807f80622208a82081⟩,
    ⟨extendPacket0 0x420042004000600091006000c00068, extendPacket0 0x62226222044405045f0105040e047a84⟩,
    ⟨extendPacket0 0xc000c0005400f400c0008000280028, extendPacket0 0xe040e047c2877280e040a407ec07ec0⟩,
    ⟨extendPacket0 0x50005000d000d0007000d0007800d0, extendPacket0 0x45004500e100e1005100e107a900e10⟩,
    ⟨extendPacket0 0xa000a000a00080008000a800a000a0, extendPacket0 0xb000b000b000a400a4074800b000b00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x230023004200080042001600960065, extendPacket0 0x290029000200040001000600160006, extendPacket0 0x12121212222266002222140a140a2828⟩,
      ⟨extendPacket0 0x900090007100220008002700710028, extendPacket0 0x3000300009000a0004000700190010, extendPacket0 0xa140a14500506062a80480350056600⟩,
      ⟨extendPacket0 0x9000900020065006500510021002c, extendPacket0 0x350035000a0011000a000900290022, extendPacket0 0x2d002d0060628282828500544110618⟩,
      ⟨extendPacket0 0x2e002e00650027002f00050006000b, extendPacket0 0x3e003e00110013000f000b002e0025, extendPacket0 0x1e001e2828480304830c0c001e4830⟩,
      ⟨extendPacket0 0x1f001f001600050015001600960065, extendPacket0 0x3f003f00120019002a000600160006, extendPacket0 0x4c804c8140a002d2409000000000000⟩,
      ⟨extendPacket0 0x80008002700080042001600960065, extendPacket0 0x440044001300040001000600160006, extendPacket0 0x1e001e00480300000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x2a002a743f6a0b01b3549f00002931⟩,
      ⟨0, 2, extendPacket0 0x1414141400004416208a549f000063b0⟩,
      ⟨0, 3, extendPacket0 0x143e143e549f018d01b3408b04440000⟩,
      ⟨0, 4, extendPacket0 0x549f4106067800001089649c⟩,
      ⟨0, 5, extendPacket0 0x474020a0000000d9443c⟩,
      ⟨0, 6, extendPacket0 0x14141414000000000000000000000000⟩,
      ⟨1, 2, extendPacket0 0xd910d91000022510e9708580000002a⟩,
      ⟨1, 3, extendPacket0 0xe970e97078f01a700001c4c046e0000⟩,
      ⟨1, 4, extendPacket0 0x926092629b8210707e1000050020706⟩,
      ⟨1, 5, extendPacket0 0x19d519d5000046cd002a00004052095c⟩,
      ⟨1, 6, extendPacket0 0xa200a20000000000000000000000000⟩,
      ⟨2, 3, extendPacket0 0x79b079b0000000008c50000046e0000⟩,
      ⟨2, 4, extendPacket0 0x3060306000000000000000010890000⟩,
      ⟨2, 5, extendPacket0 0xd90356⟩,
      ⟨3, 4, extendPacket0 0x4b704b70000018d0000000014140000⟩,
      ⟨3, 5, extendPacket0 0x4cd04cd000007cb02cf000004440000⟩,
      ⟨3, 6, extendPacket0 0xa200a20000000000000000000000000⟩,
      ⟨4, 5, extendPacket0 0x79b079b0000000007cb000000000706⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x6500650090002a0013006500420027, extendPacket0 0x300030028000e0019000300020007, extendPacket0 0x282828280a1410a42121282822224803⟩,
      ⟨extendPacket0 0xa800a80009002f000e0013000f002a, extendPacket0 0x40004002d00170037000d00170009, extendPacket0 0x34803480280510896006300324091806⟩,
      ⟨extendPacket0 0x160016001d0003001100a7001d000d, extendPacket0 0xa000a00350023004800170025000e, extendPacket0 0x140a140a420900334141004b42095005⟩,
      ⟨extendPacket0 0x270027002e00060002000400120027, extendPacket0 0xb000b003e003a0051003200320007, extendPacket0 0x480348036018001e0066186044220000⟩,
      ⟨extendPacket0 0xd000d0090002a0013006500420027, extendPacket0 0x1700170028000e0019000300020007, extendPacket0 0x40a140a1000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x349e349e67a4002a66535cc760012047⟩,
      ⟨0, 2, extendPacket0 0x549f549f441602db6a0b50280000039b⟩,
      ⟨0, 3, extendPacket0 0x549f549f549f1252637d1089279850cf⟩,
      ⟨0, 4, extendPacket0 0x408b408b49b9108946d912db23050000⟩,
      ⟨0, 5, extendPacket0 0x43dd62ce164623050000⟩,
      ⟨0, 6, extendPacket0 0x484e000000000000⟩,
      ⟨1, 2, extendPacket0 0x4b704b7443c037c000066ce695d29d6⟩,
      ⟨1, 3, extendPacket0 0x2e1d2e1d0338002a000020a02a5919d5⟩,
      ⟨1, 4, extendPacket0 0x7b107b1649c035603560ebd408b0000⟩,
      ⟨1, 5, extendPacket0 0x49d40a100000cc5208a0000⟩,
      ⟨1, 6, extendPacket0 0x1b3000000000000⟩,
      ⟨2, 3, extendPacket0 0x271127111414018d0000002a071213df⟩,
      ⟨2, 4, extendPacket0 0x79b079b0932018d03560252002a0000⟩,
      ⟨2, 5, extendPacket0 0x3120000000006e5002a0000⟩,
      ⟨3, 4, extendPacket0 0x2a018d0199000000000000⟩,
      ⟨3, 5, extendPacket0 0x3560000000007cb0000⟩,
      ⟨3, 6, extendPacket0 0x2cf000000000000⟩,
      ⟨4, 5, extendPacket0 0x31202db02cf06cf00000000⟩,
      ⟨4, 6, extendPacket0 0x2cf000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x42004200a80042005100420065000f, extendPacket0 0x80008000400020018000400050017, extendPacket0 0x2222222234802222500522222828004b⟩,
      ⟨extendPacket0 0x2a002a0014000d001d006100280002, extendPacket0 0x1c001c0018001d002e003100100019, extendPacket0 0x8a208a2780042244209505078000066⟩,
      ⟨extendPacket0 0x1b001b000b000e0006001200140025, extendPacket0 0x1d001d0027003e00330034001c001e, extendPacket0 0x4c804c804c806006120c42425028002d⟩,
      ⟨extendPacket0 0x4000400a80042005100230065000f, extendPacket0 0x220022000400020018003500050017, extendPacket0 0x60606060000000000000303000000000⟩,
      ⟨extendPacket0 0x12001200a80042005100420065000f, extendPacket0 0x280028000400020018000400050017, extendPacket0 0x6600660000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x6d906d9020a0443c52cd20a020a0233b⟩,
      ⟨0, 2, extendPacket0 0x649c649c349e000041385250095c039b⟩,
      ⟨0, 3, extendPacket0 0x471047105002064623dc0000208a0356⟩,
      ⟨0, 4, extendPacket0 0x4710471059300000424402520000049d⟩,
      ⟨0, 5, extendPacket0 0x500250020000064640a100000000072c⟩,
      ⟨1, 2, extendPacket0 0x67a4227b037c0000600120a0⟩,
      ⟨1, 3, extendPacket0 0x20a020a020a023f613df0000600100cd⟩,
      ⟨1, 4, extendPacket0 0x2a8023f602cf20a020a00356⟩,
      ⟨1, 5, extendPacket0 0x34e434e440a1664710a320a0000000e7⟩,
      ⟨2, 3, extendPacket0 0x2a002a0000000021130000002a00cd⟩,
      ⟨2, 4, extendPacket0 0x932000000000252190c0356⟩,
      ⟨2, 5, extendPacket0 0x78f00000000025200000000⟩,
      ⟨3, 4, extendPacket0 0x2a002a0932000002cf000010890450⟩,
      ⟨3, 5, extendPacket0 0x7e107e10000064602cf0000000007cb⟩,
      ⟨4, 5, extendPacket0 0xa20000002cf000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x870087002500410027000100270096, extendPacket0 0x4b004b00190021000b003900070013, extendPacket0 0x410a410a24091111480300554803140a⟩,
      ⟨extendPacket0 0x2f002f001f000b001b0026001b0006, extendPacket0 0x4f004f003f0027001d003e000b002b, extendPacket0 0x30033003240944114803001e4803140a⟩,
      ⟨extendPacket0 0x510051002500110027001700270096, extendPacket0 0x51005100190041000b003f00070013, extendPacket0 0x50055005000055000000004b00000000⟩,
      ⟨extendPacket0 0x50005002500410027000100270096, extendPacket0 0x53005300190021000b003900070013, extendPacket0 0x210c210c000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x74157415270560014416049d00000000⟩,
      ⟨0, 2, extendPacket0 0x3003300324176647426e06cf20530000⟩,
      ⟨0, 3, extendPacket0 0x579957990000000020a014142053039b⟩,
      ⟨0, 4, extendPacket0 0x579957990000000046f300000000039b⟩,
      ⟨0, 5, extendPacket0 0x78f5644000002520000002a⟩,
      ⟨0, 6, extendPacket0 0x55120000000000000000⟩,
      ⟨1, 2, extendPacket0 0x243d000009760cc563570000⟩,
      ⟨1, 3, extendPacket0 0x49d049d0000000001b31414602b039b⟩,
      ⟨1, 4, extendPacket0 0x243d243d049d000001b302520000039b⟩,
      ⟨1, 5, extendPacket0 0x20a0049d000002520000002a⟩,
      ⟨1, 6, extendPacket0 0x4b704b7000000000000000000000000⟩,
      ⟨2, 3, extendPacket0 0x24172417000000002113049d0a200000⟩,
      ⟨2, 4, extendPacket0 0x2a00000a0a085800000000⟩,
      ⟨2, 5, extendPacket0 0x3560000049d00000000⟩,
      ⟨3, 4, extendPacket0 0x7b107b1000000000199000000001089⟩,
      ⟨3, 5, extendPacket0 0x1742⟩,
      ⟨3, 6, extendPacket0 0x32c032c000000000000000000000000⟩,
      ⟨4, 5, extendPacket0 0x2a00000000000000000706⟩,
      ⟨4, 6, extendPacket0 0x79b079b000000000000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4292


namespace Levine.ChartWalshPrice.SignedPivot4_4292

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4292 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4292 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4292
