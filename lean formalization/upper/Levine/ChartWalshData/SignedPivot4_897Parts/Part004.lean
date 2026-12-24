import Levine.ChartWalshData.SignedPivot4_897Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_897

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 897 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_897


namespace Levine.ChartWalshPrice.SignedPivot4_897

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 897 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x1d001d001d00910072009d007c003c], 7, ![
    ⟨extendPacket0 0xfa00fa00fa00f2003100f200310031, extendPacket0 0x282028202827d0255017d0255015501⟩,
    ⟨extendPacket0 0x3100310031002400e4003100fa00f2, extendPacket0 0x55015501550178286318550102827d02⟩,
    ⟨extendPacket0 0xac00ac00ac0008000800a400a400a4, extendPacket0 0x1f881f881f887f807f80600860086008⟩,
    ⟨extendPacket0 0x1800180018003100f2001800180018, extendPacket0 0x7f847f847f8455017d027f847f847f84⟩,
    ⟨extendPacket0 0x400040004000400050004000480040, extendPacket0 0x310031003100310031403107c900310⟩,
    ⟨extendPacket0 0x600060006000600060006000600068, extendPacket0 0x3400340034003400340034003407cc0⟩,
    ⟨extendPacket0 0x800080008000900080008800800080, extendPacket0 0x1820182018201824182067a018201820⟩], [
    ⟨16, [
      ⟨extendPacket0 0x110011001100f200f300f2003100f2, extendPacket0 0x320032003200010039000100010002, extendPacket0 0x505050505050550000552d0055002d00⟩,
      ⟨extendPacket0 0x90009000900240017002900f40029, extendPacket0 0x3a003a003a0002003b000a001c0009, extendPacket0 0x55005500552828004b280541142805⟩,
      ⟨extendPacket0 0x2c002c002c002c001f0027000e0027, extendPacket0 0x44004400440006003f0017001e0017, extendPacket0 0x2a802a802a802a804830909001e0909⟩,
      ⟨extendPacket0 0x1d001d001d000c006c00fc002600fc, extendPacket0 0x460046004600360046001c002e001c, extendPacket0 0x108910891089019804b00c0c140a0c0c⟩,
      ⟨extendPacket0 0xf100f100f100fe000500f2003100f2, extendPacket0 0x520052005200370053000100010002, extendPacket0 0x4411441144111818002d000000000000⟩,
      ⟨extendPacket0 0xb000b000b002200f300f2003100f2, extendPacket0 0x530053005300510039000100010002, extendPacket0 0x330033003366000000000000000000⟩,
      ⟨extendPacket0 0x220022002200f200f300f2003100f2, extendPacket0 0x590059005900010039000100010002, extendPacket0 0x6060606060600000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x65306530653215901d3097116f00c21⟩,
      ⟨0, 2, extendPacket0 0x9710971097118011acd240914202409⟩,
      ⟨0, 3, extendPacket0 0x25e025e025e115c0c21055050280e35⟩,
      ⟨0, 4, extendPacket0 0x15d015d015d7d504408000005c60303⟩,
      ⟨0, 5, extendPacket0 0x1f8103030000573e0000⟩,
      ⟨0, 6, extendPacket0 0x82c082c082c655115ef000000000000⟩,
      ⟨1, 2, extendPacket0 0x9ff09ff09ff032f0550215900002159⟩,
      ⟨1, 3, extendPacket0 0x40d040d040d19d2054c0b0503950000⟩,
      ⟨1, 4, extendPacket0 0x102d102d102d00004097030300960000⟩,
      ⟨1, 5, extendPacket0 0x532b532b532b000001cf000003030000⟩,
      ⟨1, 6, extendPacket0 0x482948294829000001cf000000000000⟩,
      ⟨2, 3, extendPacket0 0xa5e01cf202e01d3204e⟩,
      ⟨2, 4, extendPacket0 0xba10ba10ba1078008a20000408b0000⟩,
      ⟨2, 5, extendPacket0 0x48304830000401d0000⟩,
      ⟨2, 6, extendPacket0 0x10a310a310a3030310a3000000000000⟩,
      ⟨3, 4, extendPacket0 0x1d301d301d30780001c042704830447⟩,
      ⟨3, 5, extendPacket0 0x15d015d015d00000000000003030000⟩,
      ⟨3, 6, extendPacket0 0x8e008e008e00000000000000000000⟩,
      ⟨4, 5, extendPacket0 0x1c000000000000⟩,
      ⟨4, 6, extendPacket0 0x82c082c082c000008be000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x670067006700390031006700f50067, extendPacket0 0x700070007000c0001000700250007, extendPacket0 0x4803480348032a805500480324094803⟩,
      ⟨extendPacket0 0x270027002700f600f200aa000f00aa, extendPacket0 0x17001700170033000800190027001a, extendPacket0 0x9090909090905282d00018604830186⟩,
      ⟨extendPacket0 0xf400f400f400f40026000e0017000e, extendPacket0 0x1c001c001c0052003a001d002f001e, extendPacket0 0x411441144114210c1806408c0a0a408c⟩,
      ⟨extendPacket0 0xe000e000e0006002e0007002800fd, extendPacket0 0x1d001d001d0053003e002700300025, extendPacket0 0x1e001e001e0606600609092a800909⟩,
      ⟨extendPacket0 0x6700670067002a0031006700f50067, extendPacket0 0x70007000700550001000700250007, extendPacket0 0x8a20000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x43064306430631fa5034080642cd404f⟩,
      ⟨0, 2, extendPacket0 0x2d002d002d029d74144617600004158⟩,
      ⟨0, 3, extendPacket0 0x8e008e008e3958556463026c204158⟩,
      ⟨0, 4, extendPacket0 0x25e025e025e28041170630244084408⟩,
      ⟨0, 5, extendPacket0 0x7801420282800000117⟩,
      ⟨0, 6, extendPacket0 0x57c0000000000000000⟩,
      ⟨1, 2, extendPacket0 0x4158415841580a722d64415842cd404f⟩,
      ⟨1, 3, extendPacket0 0x41584158415819d207800a720a72225a⟩,
      ⟨1, 4, extendPacket0 0x470b470b470b00006001000006c5270a⟩,
      ⟨1, 5, extendPacket0 0x2c6001030300002828⟩,
      ⟨1, 6, extendPacket0 0x28280000000000000000⟩,
      ⟨2, 3, extendPacket0 0x408b408b408b088e030321fd4829204e⟩,
      ⟨2, 4, extendPacket0 0xf220f220f220780096d202e6001204e⟩,
      ⟨2, 5, extendPacket0 0xc21202e0000208a⟩,
      ⟨2, 6, extendPacket0 0x2d00000000000000000⟩,
      ⟨3, 4, extendPacket0 0x780000000000c210000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x290029002900310039003100290031, extendPacket0 0xa000a000a00080005000200090001, extendPacket0 0x2850285028555002a80550002855500⟩,
      ⟨extendPacket0 0x70007000700fc002700f500270017, extendPacket0 0x27002700270056000b00260017002f, extendPacket0 0x303030303030c0c0a0a240903034b00⟩,
      ⟨extendPacket0 0x2e002e002e000e001e001100aa0028, extendPacket0 0x2d002d002d0057000e0032001a0030, extendPacket0 0x18601860186619e208a111101861e00⟩,
      ⟨extendPacket0 0x290029002900130039008400290031, extendPacket0 0xa000a000a00590005003400090001, extendPacket0 0x30030000601800000000⟩,
      ⟨extendPacket0 0x2900290029001b0039003100290031, extendPacket0 0xa000a000a005d0005000200090001, extendPacket0 0x8910000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x1d301d301d36ddf208a282804836970⟩,
      ⟨0, 2, extendPacket0 0x2d002d002d0665208a2055001456116⟩,
      ⟨0, 3, extendPacket0 0x25e025e025e648208a2000001454388⟩,
      ⟨0, 4, extendPacket0 0x38d038d038d57840000570c01451420⟩,
      ⟨0, 5, extendPacket0 0x570c000055bc⟩,
      ⟨0, 6, extendPacket0 0x55540000000000000000⟩,
      ⟨1, 2, extendPacket0 0x40054005400501d30eed402f02460971⟩,
      ⟨1, 3, extendPacket0 0x15d015d015d000026c50a7202460971⟩,
      ⟨1, 4, extendPacket0 0x70e070e070e01d30000065306c50b65⟩,
      ⟨1, 5, extendPacket0 0x3030303030300000000000000000000⟩,
      ⟨2, 3, extendPacket0 0x4005400540050b8d08a2000000000303⟩,
      ⟨2, 4, extendPacket0 0x7800780078000000000215900000000⟩,
      ⟨2, 5, extendPacket0 0x3030303030300000000000000000000⟩,
      ⟨3, 4, extendPacket0 0x2d00000000001450303⟩,
      ⟨3, 5, extendPacket0 0x8e008e008e00000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x31003100310008002f008a00150018, extendPacket0 0x2000200020004000f002900450008, extendPacket0 0x55005500550019800483018609091e00⟩,
      ⟨extendPacket0 0xfd00fd00fd001500aa001f000d0016, extendPacket0 0x2600260026000a001c002f004d0016, extendPacket0 0x414141414141090901860483002d1e00⟩,
      ⟨extendPacket0 0x1f001f001f001d0001002c002a0018, extendPacket0 0x2f002f002f000e00310044005a0008, extendPacket0 0x14411441144110890505052809240000⟩,
      ⟨extendPacket0 0x31003100310008002f00f700150018, extendPacket0 0x2000200020004000f004f00450008, extendPacket0 0x2d00000000⟩], [
      ⟨0, 1, extendPacket0 0x157d157d157d00000653257e00001420⟩,
      ⟨0, 2, extendPacket0 0x483202e61441420⟩,
      ⟨0, 3, extendPacket0 0x48326d979451420⟩,
      ⟨0, 4, extendPacket0 0x38d038d038d0000049f072400001420⟩,
      ⟨0, 5, extendPacket0 0x2d002d002d00000470b000000000000⟩,
      ⟨0, 6, extendPacket0 0x5f411700000⟩,
      ⟨1, 2, extendPacket0 0x55f655f655f6088e0483202e00000971⟩,
      ⟨1, 3, extendPacket0 0x15f315f315f319d2048300a401450971⟩,
      ⟨1, 4, extendPacket0 0x70e070e070e00000000072400000b65⟩,
      ⟨1, 5, extendPacket0 0x57265726572600004097030300000000⟩,
      ⟨1, 6, extendPacket0 0x17708340000⟩,
      ⟨2, 3, extendPacket0 0x1d3000021fd401d0303⟩,
      ⟨2, 4, extendPacket0 0x78007800780000001cf000000000000⟩,
      ⟨2, 5, extendPacket0 0x3030303030300000000000000000000⟩,
      ⟨2, 6, extendPacket0 0x8340000⟩,
      ⟨3, 4, extendPacket0 0x1cf000001450303⟩,
      ⟨3, 5, extendPacket0 0x1d301d301d300000000042700000000⟩,
      ⟨3, 6, extendPacket0 0x17719d20000⟩,
      ⟨4, 5, extendPacket0 0x1c000000000000⟩,
      ⟨4, 6, extendPacket0 0x8a20000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xf300f300f3006c0043002e0018000f, extendPacket0 0x3b003b003b00160049002d00080027, extendPacket0 0x28052805280504b0300361801e00140a⟩,
      ⟨extendPacket0 0x500050005004c000d001d00160026, extendPacket0 0x4e004e004e0026005700460016002e, extendPacket0 0x9240924092404c8122140a11e00140a⟩,
      ⟨extendPacket0 0x13001300130004002200f90018000f, extendPacket0 0x5b005b005b00320058005200080027, extendPacket0 0x21212121212100782222212100000000⟩], [
      ⟨0, 1, extendPacket0 0x2d002d002d0000037b500001170493e⟩,
      ⟨0, 2, extendPacket0 0x1801600114204158⟩,
      ⟨0, 3, extendPacket0 0x15d015d015d000010a362d114201e52⟩,
      ⟨0, 4, extendPacket0 0x38d038d038d0c0d51fb240914200744⟩,
      ⟨0, 5, extendPacket0 0x38d038d038d0c0d0000672500000000⟩,
      ⟨0, 6, extendPacket0 0x82c082c082c000008a2600100000000⟩,
      ⟨1, 2, extendPacket0 0x41d641d641d6002c0f22600102d06001⟩,
      ⟨1, 3, extendPacket0 0x2d002d00ba1225a⟩,
      ⟨1, 4, extendPacket0 0x88e6001030306c50744⟩,
      ⟨1, 5, extendPacket0 0x3030303030308a20000000000000000⟩,
      ⟨1, 6, extendPacket0 0x15d015d015d000008a2000000000000⟩,
      ⟨2, 3, extendPacket0 0x4005400540050000096d01d308a22159⟩,
      ⟨2, 4, extendPacket0 0x3030303030301d30000000000000000⟩,
      ⟨2, 5, extendPacket0 0xba10ba10ba101d30000000000000000⟩,
      ⟨2, 6, extendPacket0 0x971097109710000096d00a400000000⟩,
      ⟨3, 4, extendPacket0 0x8e008e008e000001d3048308a20000⟩,
      ⟨3, 5, extendPacket0 0x20042004200400000000048300000000⟩,
      ⟨3, 6, extendPacket0 0x2004200420040000096d01d300000000⟩,
      ⟨4, 5, extendPacket0 0x1d30000000000000000⟩,
      ⟨4, 6, extendPacket0 0x82c082c082c0000000000a400000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xff00ff00ff00280008001800010001, extendPacket0 0x4f004f004f00340004000800390039, extendPacket0 0x5280528052819801e001e0011110055⟩,
      ⟨extendPacket0 0x1a001a001a00110016001600f900f3, extendPacket0 0x61006100610038000a00150051003b, extendPacket0 0x1e001e001e011111e001e0011110055⟩,
      ⟨extendPacket0 0x4c004c004c00190008001800010001, extendPacket0 0x6400640064003c0004000800390039, extendPacket0 0x4c804c804c808910000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x7800780078000001420000005500971⟩,
      ⟨0, 2, extendPacket0 0x38d038d038d115c14201d5100000000⟩,
      ⟨0, 3, extendPacket0 0x115c14201d5118010a72⟩,
      ⟨0, 4, extendPacket0 0x1f2500000744⟩,
      ⟨0, 5, extendPacket0 0x2d002d002d000000000000010350000⟩,
      ⟨0, 6, extendPacket0 0x18010000⟩,
      ⟨1, 2, extendPacket0 0x49fa49fa49fa00000f22000000000000⟩,
      ⟨1, 3, extendPacket0 0x5500550055000000780000002d000c4⟩,
      ⟨1, 4, extendPacket0 0x6c50550⟩,
      ⟨1, 5, extendPacket0 0x70e070e070e000000000000039500c4⟩,
      ⟨1, 6, extendPacket0 0x82c082c082c00000000000000000000⟩,
      ⟨2, 3, extendPacket0 0x4829482948290b8d096d030300000000⟩,
      ⟨2, 4, extendPacket0 0x5500000000000000000⟩,
      ⟨2, 5, extendPacket0 0xafc0afc0afc00000000000000000000⟩,
      ⟨2, 6, extendPacket0 0x8a208a208a200000000000000000000⟩,
      ⟨3, 4, extendPacket0 0x7800000030302d00000⟩,
      ⟨3, 5, extendPacket0 0x3030000⟩,
      ⟨3, 6, extendPacket0 0x8a208a208a200000000000001d30000⟩,
      ⟨4, 5, extendPacket0 0x960000⟩,
      ⟨4, 6, extendPacket0 0x960000⟩,
      ⟨5, 6, extendPacket0 0x82c082c082c00000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x180018001800020009000900fb000d, extendPacket0 0x80008000800610035003a003b004d, extendPacket0 0x1e001e001e000606005500551111002d⟩,
      ⟨extendPacket0 0x1600160016002600fb00fb000300ff, extendPacket0 0x15001500150063003d003b0053004f, extendPacket0 0x1e001e001e000606005500551111002d⟩], [
      ⟨0, 1, extendPacket0 0x1420142014200df20780097105507171⟩,
      ⟨0, 2, extendPacket0 0xba10ba10ba100000a6e000000006116⟩,
      ⟨0, 3, extendPacket0 0x2d002d002d00000096d027418010a72⟩,
      ⟨0, 4, extendPacket0 0x38d038d038d00000000055000000744⟩,
      ⟨0, 5, extendPacket0 0x27410350000⟩,
      ⟨0, 6, extendPacket0 0x28280000000018011916⟩,
      ⟨1, 2, extendPacket0 0x14201420142003030000000000004158⟩,
      ⟨1, 3, extendPacket0 0x142014201420000007800a7202d00214⟩,
      ⟨1, 4, extendPacket0 0x14201420142000000000072406c50744⟩,
      ⟨1, 5, extendPacket0 0x3950000⟩,
      ⟨1, 6, extendPacket0 0x28040000000000001170⟩,
      ⟨2, 3, extendPacket0 0x8a208a208a200000000000000000000⟩,
      ⟨2, 4, extendPacket0 0x8a208a208a200000000000000000000⟩,
      ⟨3, 4, extendPacket0 0x1c000002d00000⟩,
      ⟨3, 5, extendPacket0 0x2cc000003030000⟩,
      ⟨3, 6, extendPacket0 0x1d30000⟩,
      ⟨4, 5, extendPacket0 0x960000⟩,
      ⟨4, 6, extendPacket0 0x960000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_897


namespace Levine.ChartWalshPrice.SignedPivot4_897

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 897 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 897 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_897


namespace Levine.ChartWalshPrice.SignedPivot4_897

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 897 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_897
