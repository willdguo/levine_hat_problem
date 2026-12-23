import Levine.ChartWalshData.SignedPivot3_993Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 7 2 0

def packet7 : Section.Packet :=
  ⟨2, masks 7 2 [0x590003002a0049], 6, ![
    ⟨extendPacket7 0x4a00730039004a, extendPacket7 0x1822e032f810182⟩,
    ⟨extendPacket7 0x5400540054005c, extendPacket7 0x6008600860081f88⟩,
    ⟨extendPacket7 0x310008004a0039, extendPacket7 0x50017f8001822f81⟩,
    ⟨extendPacket7 0x68006000680068, extendPacket7 0x62a41d2462a462a4⟩,
    ⟨extendPacket7 0x20002000280020, extendPacket7 0x54005407ac00540⟩,
    ⟨extendPacket7 0x70007000780078, extendPacket7 0x1d301d3062b062b0⟩], [
    ⟨16, [
      ⟨extendPacket7 0x3c0008001e0016, extendPacket7 0xa000400060003, extendPacket7 0x2a87f80410a140a⟩,
      ⟨extendPacket7 0x13003c0005000d, extendPacket7 0xd000e000b000e, extendPacket7 0x30302a8002d1089⟩,
      ⟨extendPacket7 0x1c004000110006, extendPacket7 0x1a00180011002b, extendPacket7 0x528186041410606⟩,
      ⟨extendPacket7 0x60044000a0009, extendPacket7 0x2b002a001c003c, extendPacket7 0x606601800660285⟩,
      ⟨extendPacket7 0x90030001e0016, extendPacket7 0x3c003800060003, extendPacket7 0x285055000000000⟩], [
      ⟨0, 1, extendPacket7 0x61536280415f1008⟩,
      ⟨0, 2, extendPacket7 0x415f694001d40000⟩,
      ⟨0, 3, extendPacket7 0x200c0a20697702b6⟩,
      ⟨0, 4, extendPacket7 0x78061d50000⟩,
      ⟨0, 5, extendPacket7 0x5022468000000ab⟩,
      ⟨1, 2, extendPacket7 0x4088408b329f⟩,
      ⟨1, 3, extendPacket7 0x86600120be34ff⟩,
      ⟨1, 4, extendPacket7 0x400d000060010282⟩,
      ⟨1, 5, extendPacket7 0x600140bc000004e2⟩,
      ⟨2, 3, extendPacket7 0x8615a101370034⟩,
      ⟨2, 4, extendPacket7 0x400d121500d7009f⟩,
      ⟨2, 5, extendPacket7 0x400d0000000000ab⟩,
      ⟨3, 4, extendPacket7 0x2b608a10875009f⟩,
      ⟨3, 5, extendPacket7 0x208a000000000000⟩,
      ⟨4, 5, extendPacket7 0x50201d400000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x1e0007000f0019, extendPacket7 0x3001300170014, extendPacket7 0x410a004b004b20c1⟩,
      ⟨extendPacket7 0xd0003000b0002, extendPacket7 0xe002100250019, extendPacket7 0x2d003300332442⟩,
      ⟨extendPacket7 0x1100040004001f, extendPacket7 0x1400320032003f, extendPacket7 0x4141007800780483⟩,
      ⟨extendPacket7 0x20007000f0019, extendPacket7 0x19001300170014, extendPacket7 0x66000000000000⟩], [
      ⟨0, 1, extendPacket7 0x415f408b205d0282⟩,
      ⟨0, 2, extendPacket7 0x415c22082343⟩,
      ⟨0, 3, extendPacket7 0x166078008a201e0⟩,
      ⟨0, 4, extendPacket7 0x1520c4300d701d4⟩,
      ⟨0, 5, extendPacket7 0x223f205d00ab⟩,
      ⟨1, 2, extendPacket7 0x301d0000208a24c3⟩,
      ⟨1, 3, extendPacket7 0x400d000000e32021⟩,
      ⟨1, 5, extendPacket7 0x102520bd205d04e2⟩,
      ⟨2, 3, extendPacket7 0x6035066002612021⟩,
      ⟨2, 4, extendPacket7 0x415f050100d701d4⟩,
      ⟨2, 5, extendPacket7 0x36100d700ab⟩,
      ⟨3, 4, extendPacket7 0x16608a108a2014b⟩,
      ⟨4, 5, extendPacket7 0x1d400d70000⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xf000f001b001b, extendPacket7 0x170017000d000d, extendPacket7 0x4b004b04830483⟩,
      ⟨extendPacket7 0xb000b005a000f, extendPacket7 0x250025002c0017, extendPacket7 0x33003301860483⟩,
      ⟨extendPacket7 0x4000c0001001b, extendPacket7 0x3200360039000d, extendPacket7 0x78007805050000⟩], [
      ⟨0, 1, extendPacket7 0x208a408b00000502⟩,
      ⟨0, 2, extendPacket7 0x1d4415c07570000⟩,
      ⟨0, 3, extendPacket7 0x20380780491e014b⟩,
      ⟨0, 4, extendPacket7 0x1520c4345890502⟩,
      ⟨0, 5, extendPacket7 0x152223f04010000⟩,
      ⟨1, 2, extendPacket7 0x301d000000002015⟩,
      ⟨1, 3, extendPacket7 0xb20000000024c3⟩,
      ⟨1, 4, extendPacket7 0x6001000000000502⟩,
      ⟨1, 5, extendPacket7 0x501c20bd00000000⟩,
      ⟨2, 3, extendPacket7 0x208a066003b5014b⟩,
      ⟨2, 4, extendPacket7 0x415f05010000009f⟩,
      ⟨2, 5, extendPacket7 0x4039036100e30000⟩,
      ⟨3, 4, extendPacket7 0x203808a108960000⟩,
      ⟨4, 5, extendPacket7 0x15201d400000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x500013003c001d, extendPacket7 0x300009000a0026, extendPacket7 0x1860212102a85280⟩,
      ⟨extendPacket7 0x1700140014005a, extendPacket7 0x3f001a001a0029, extendPacket7 0x4848282828280186⟩,
      ⟨extendPacket7 0x2f006000440012, extendPacket7 0x70008002a0031, extendPacket7 0x3003092460184242⟩,
      ⟨extendPacket7 0x220047000e0004, extendPacket7 0x9000b002e0032, extendPacket7 0x6006002d01981818⟩,
      ⟨extendPacket7 0x470013006d0030, extendPacket7 0xf000900030038, extendPacket7 0x2d00004b000550⟩,
      ⟨extendPacket7 0x500013003c0034, extendPacket7 0x300009000a000a, extendPacket7 0xc0c⟩], [
      ⟨0, 1, extendPacket7 0x61532a9d60d60780⟩,
      ⟨0, 2, extendPacket7 0x514e000023dc0000⟩,
      ⟨0, 3, extendPacket7 0x216a01d423e8415f⟩,
      ⟨0, 4, extendPacket7 0x4500000089604d6⟩,
      ⟨0, 5, extendPacket7 0xc40000001e00000⟩,
      ⟨1, 2, extendPacket7 0x355205d3200⟩,
      ⟨1, 3, extendPacket7 0x603501d4600169dc⟩,
      ⟨1, 4, extendPacket7 0x215e2089208a1f1e⟩,
      ⟨1, 5, extendPacket7 0x380d000060010cdf⟩,
      ⟨2, 3, extendPacket7 0x60350000026141c0⟩,
      ⟨2, 4, extendPacket7 0x514e000000000000⟩,
      ⟨2, 5, extendPacket7 0x580c000000340000⟩,
      ⟨3, 4, extendPacket7 0x216a08a108a241c0⟩,
      ⟨3, 5, extendPacket7 0x282800000000009f⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x15001c002c0014, extendPacket7 0x26001e0022001a, extendPacket7 0x212102a802a87800⟩,
      ⟨extendPacket7 0x1800180015000b, extendPacket7 0x28002c00230025, extendPacket7 0x6180618009094803⟩,
      ⟨extendPacket7 0x680034001a002f, extendPacket7 0x8000a00340007, extendPacket7 0x4224210c08a23003⟩,
      ⟨extendPacket7 0x59006700270014, extendPacket7 0xc001b0007001a, extendPacket7 0x285422448030000⟩,
      ⟨extendPacket7 0x15001c00620014, extendPacket7 0x26001e0014001a, extendPacket7 0x4b000000⟩], [
      ⟨0, 1, extendPacket7 0x1d4628023dc1a83⟩,
      ⟨0, 2, extendPacket7 0x1d422080b172208⟩,
      ⟨0, 3, extendPacket7 0x3448ca4020⟩,
      ⟨0, 4, extendPacket7 0xa1422080000⟩,
      ⟨0, 5, extendPacket7 0x38100ab⟩,
      ⟨1, 2, extendPacket7 0x600143dd00d71801⟩,
      ⟨1, 3, extendPacket7 0x60b3000000e35821⟩,
      ⟨1, 4, extendPacket7 0x408860011801⟩,
      ⟨1, 5, extendPacket7 0x6001000008a2⟩,
      ⟨2, 3, extendPacket7 0x423d0000000060aa⟩,
      ⟨2, 4, extendPacket7 0x2810103208a⟩,
      ⟨2, 5, extendPacket7 0x400d01e000e300ab⟩,
      ⟨3, 4, extendPacket7 0x89508a2408b⟩,
      ⟨3, 5, extendPacket7 0x1e000000000408b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993


namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet7_ok : packet7.valid 3 993 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 993 ledger0.rates packet7 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993


namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block7 : Section.Block 3 993 := ⟨ledger0, packet7, ⟨packet7_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993


namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid7 : Section.Scores.paid block7 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993
