import Levine.ChartWalshData.SignedPivot4_4718Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_4718

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4718 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4718 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4718


namespace Levine.ChartWalshPrice.SignedPivot4_4718

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 4718 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4718


namespace Levine.ChartWalshPrice.SignedPivot4_4718

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4718


namespace Levine.ChartWalshPrice.SignedPivot4_4718

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 8 3 [0xb300b300b300b3001200bd002e00d7], 7, ![
    ⟨extendPacket1 0x1100110011001100a100e200790031, extendPacket1 0x5541554155415541101135223d815401⟩,
    ⟨extendPacket1 0x940094009400940024007900e200a2, extendPacket1 0x3c683c683c683c6879383d8135222322⟩,
    ⟨extendPacket1 0x48004800480048004800b400b40008, extendPacket1 0x698069806980698069803d283d287f80⟩,
    ⟨extendPacket1 0xc200c200c200c2007200c8008000c0, extendPacket1 0x346234623462346271322d8444045204⟩,
    ⟨extendPacket1 0xa000a000a000a00020006800680020, extendPacket1 0x4544454445444544014068c068c00140⟩,
    ⟨extendPacket1 0x4000400040004000400040004000f4, extendPacket1 0x16001600160016001600160016002b28⟩,
    ⟨extendPacket1 0x900090009000900080009000900090, extendPacket1 0x44104410441044104404441044104410⟩], [
    ⟨16, [
      ⟨extendPacket1 0x48004800480048000c009b002f00a2, extendPacket1 0x40004000400040036000300070002, extendPacket1 0x618061806180618001e008a204832222⟩,
      ⟨extendPacket1 0x7c007c007c007c0012007c00110008, extendPacket1 0x160016001600160038000c00110004, extendPacket1 0x10a410a410a410a4442210a414414b00⟩,
      ⟨extendPacket1 0x82008200820082001b00a000910076, extendPacket1 0x28002800280028004d001800190032, extendPacket1 0x22222222222222220483444411440942⟩,
      ⟨extendPacket1 0x2d002d002d002d00a00014000a0014, extendPacket1 0x370037003700370050001c001a0038, extendPacket1 0x52ad52ad52ad52ad4444484801866060⟩,
      ⟨extendPacket1 0x8100810081008100010016002f00a2, extendPacket1 0x410041004100410051002500070002, extendPacket1 0x11111111111111110505140a00000000⟩,
      ⟨extendPacket1 0x4000400040004000c009b002f00a2, extendPacket1 0x420042004200420036000300070002, extendPacket1 0x18181818181818180000000000000000⟩,
      ⟨extendPacket1 0x1a001a001a001a000c009b002f00a2, extendPacket1 0x4c004c004c004c0036000300070002, extendPacket1 0x8a208a208a208a20000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x52fb52fb52fb52fb121029e228c31414⟩,
      ⟨0, 2, extendPacket1 0x7d507d507d507d513c1073a07d55010⟩,
      ⟨0, 3, extendPacket1 0x650065006500650001b14d114145010⟩,
      ⟨0, 4, extendPacket1 0x4095409540954095120b27b026954404⟩,
      ⟨0, 5, extendPacket1 0x531b531b531b531b1414143e00004404⟩,
      ⟨0, 6, extendPacket1 0x61f061f061f061f1414000000000000⟩,
      ⟨1, 2, extendPacket1 0x284d284d284d284d01e0094209420571⟩,
      ⟨1, 3, extendPacket1 0x20c520c520c520c541750888061f3361⟩,
      ⟨1, 4, extendPacket1 0x120b120b120b120b01d12802208a216a⟩,
      ⟨1, 5, extendPacket1 0x26da26da26da26da15c50000000029e2⟩,
      ⟨1, 6, extendPacket1 0x61f061f061f061f4740000000000000⟩,
      ⟨2, 3, extendPacket1 0x8a208a208a208a201ca00ef0000120b⟩,
      ⟨2, 4, extendPacket1 0x1ca407a00000c19⟩,
      ⟨2, 5, extendPacket1 0x79a079a079a079a15c5002a00000c33⟩,
      ⟨2, 6, extendPacket1 0x18501850185018501ca000000000000⟩,
      ⟨3, 4, extendPacket1 0x1b010f00c101ca⟩,
      ⟨3, 5, extendPacket1 0x61f061f061f061f001b000000000000⟩,
      ⟨3, 6, extendPacket1 0x2a002a002a002a001b000000000000⟩,
      ⟨4, 5, extendPacket1 0x124412441244124415c5000000000000⟩,
      ⟨4, 6, extendPacket1 0x1ca000000000000⟩,
      ⟨5, 6, extendPacket1 0x5481000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x110011001100110076005100a2009b, extendPacket1 0x1000100010001001a003200220007, extendPacket1 0x550055005500550009424141222208a2⟩,
      ⟨extendPacket1 0xf000f000f000f001f002400160082, extendPacket1 0xf000f000f000f005f004400260012, extendPacket1 0x4c804c804c804c820c150280a0a2222⟩,
      ⟨extendPacket1 0xa000a000a000a0000d001a000d0025, extendPacket1 0x1000100010001000670051002d0039, extendPacket1 0x44444444444444440285112202a82828⟩,
      ⟨extendPacket1 0x2a002a002a002a0013001f0028001c, extendPacket1 0x1c001c001c001c0069005f0030003c, extendPacket1 0x18061806180618060303004b2a8002a8⟩,
      ⟨extendPacket1 0x80008000800080009005100a2009b, extendPacket1 0x240024002400240075003200220007, extendPacket1 0x7800780078007802805000000000000⟩,
      ⟨extendPacket1 0x160016001600160076005100a2009b, extendPacket1 0x2a002a002a002a001a003200220007, extendPacket1 0xa0a0a0a0a0a0a0a0000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x1ca01ca01ca01ca1ab2010f2828357e⟩,
      ⟨0, 2, extendPacket1 0x15de15de15de15de001b132e088801ca⟩,
      ⟨0, 3, extendPacket1 0x1244124412441244123a13eb468a0000⟩,
      ⟨0, 4, extendPacket1 0x40da40da40da40da13da14d16e880000⟩,
      ⟨0, 5, extendPacket1 0x1b000006de002a⟩,
      ⟨1, 2, extendPacket1 0x8ed08ed08ed08ed4806010f002a0e97⟩,
      ⟨1, 3, extendPacket1 0x8c708c708c708c729d313c100003281⟩,
      ⟨1, 4, extendPacket1 0x9420942094209420000419a0000002a⟩,
      ⟨1, 5, extendPacket1 0xed80ed80ed80ed83a12010f00002204⟩,
      ⟨1, 6, extendPacket1 0x49d7010f00000000⟩,
      ⟨2, 3, extendPacket1 0x8a208a208a208a201d1002a002a0888⟩,
      ⟨2, 4, extendPacket1 0x4f004f004f004f01ca407a00000888⟩,
      ⟨2, 5, extendPacket1 0x79a079a079a079a07ce000000000888⟩,
      ⟨2, 6, extendPacket1 0x4740000000000000⟩,
      ⟨3, 4, extendPacket1 0x4f004f004f004f001b01ca00000000⟩,
      ⟨3, 5, extendPacket1 0x61f061f061f061f120b0000464b0000⟩,
      ⟨3, 6, extendPacket1 0x1b000000000000⟩,
      ⟨4, 5, extendPacket1 0x145b145b145b145b140f4050468a0000⟩,
      ⟨4, 6, extendPacket1 0x7ce464f00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2e002e002e002e0024002f00220019, extendPacket1 0x5e005e005e005e00020007002a0015, extendPacket1 0x209420942094209428283003442220c1⟩,
      ⟨extendPacket1 0x12001200120012009b002a00510003, extendPacket1 0x68006800680068000d000900310043, extendPacket1 0x222222222222222208a2180641412112⟩,
      ⟨extendPacket1 0x3000300030003001e00050007000b, extendPacket1 0x69006900690069000e000e00370047, extendPacket1 0x33003300330033208a280503030483⟩,
      ⟨extendPacket1 0x290029002900290024002f001c00b0, extendPacket1 0x7500750075007500020007003c0050, extendPacket1 0x2850285028502850000000006600550⟩], [
      ⟨0, 1, extendPacket1 0xf120f120f120f12094213eb2fd71085⟩,
      ⟨0, 2, extendPacket1 0x8c708c708c708c701ca1a4607d51414⟩,
      ⟨0, 3, extendPacket1 0x7ff07ff07ff07ff002a338e54405010⟩,
      ⟨0, 4, extendPacket1 0x4f004f004f004f000000002140055b⟩,
      ⟨0, 5, extendPacket1 0x79a079a079a079a0000000007140000⟩,
      ⟨0, 6, extendPacket1 0x14141414141414140000000000004095⟩,
      ⟨1, 2, extendPacket1 0x20c520c520c520c529f908a2086323ce⟩,
      ⟨1, 3, extendPacket1 0x216a010f464b13c1⟩,
      ⟨1, 4, extendPacket1 0x21252125212521250000000021ab2204⟩,
      ⟨1, 5, extendPacket1 0x20a020a020a020a00000000007140000⟩,
      ⟨1, 6, extendPacket1 0x6500650065006500000000000002695⟩,
      ⟨2, 3, extendPacket1 0x185018501850185095900c500001750⟩,
      ⟨2, 4, extendPacket1 0xc107d5⟩,
      ⟨2, 5, extendPacket1 0x79a079a079a079a0000000000000000⟩,
      ⟨2, 6, extendPacket1 0x61f061f061f061f00000000000001ca⟩,
      ⟨3, 4, extendPacket1 0x6500650065006500000000464b0000⟩,
      ⟨3, 5, extendPacket1 0x63506350635063500000000120b0000⟩,
      ⟨3, 6, extendPacket1 0x468a⟩,
      ⟨4, 5, extendPacket1 0x61f061f061f061f0000000000000000⟩,
      ⟨4, 6, extendPacket1 0x650065006500650000000000000055b⟩,
      ⟨5, 6, extendPacket1 0x14141414141414140000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x9b009b009b009b0048001100460011, extendPacket1 0xd000d000d000d00040012004e0011, extendPacket1 0x8a208a208a208a261805500001e1441⟩,
      ⟨extendPacket1 0x1e001e001e001e00040013001a001a, extendPacket1 0xe000e000e000e0012002b00520056, extendPacket1 0x208a208a208a208a7800330010c210c2⟩,
      ⟨extendPacket1 0x25002500250025000800280001002b, extendPacket1 0x130013001300130024003000590057, extendPacket1 0x28282828282828281980660050500483⟩,
      ⟨extendPacket1 0x9b009b009b009b00480011002e0011, extendPacket1 0xd000d000d000d00040012005e0011, extendPacket1 0x408c0000⟩], [
      ⟨0, 1, extendPacket1 0x29c829c829c829c8000000003b28055b⟩,
      ⟨0, 2, extendPacket1 0x8880888088808880000000001e00491⟩,
      ⟨0, 3, extendPacket1 0x1ca01ca01ca01ca0000214013005010⟩,
      ⟨0, 4, extendPacket1 0x12101414214001ca⟩,
      ⟨0, 5, extendPacket1 0x130400000000⟩,
      ⟨0, 6, extendPacket1 0x40545481⟩,
      ⟨1, 2, extendPacket1 0x29ad29ad29ad29ad2802000009420344⟩,
      ⟨1, 3, extendPacket1 0x20ef20ef20ef20ef00000000476a13c1⟩,
      ⟨1, 4, extendPacket1 0x282828282828282868976110216a0344⟩,
      ⟨1, 5, extendPacket1 0x1c8706da00000000⟩,
      ⟨1, 6, extendPacket1 0x4740000006350344⟩,
      ⟨2, 3, extendPacket1 0x90d090d090d090d0000000046611750⟩,
      ⟨2, 4, extendPacket1 0x2a0344⟩,
      ⟨2, 5, extendPacket1 0x15c5000000000000⟩,
      ⟨2, 6, extendPacket1 0x4740000006350000⟩,
      ⟨3, 4, extendPacket1 0x6de0000⟩,
      ⟨3, 5, extendPacket1 0x120b00000000⟩,
      ⟨3, 6, extendPacket1 0x468a⟩,
      ⟨4, 5, extendPacket1 0x468a00000000⟩,
      ⟨4, 6, extendPacket1 0x61f01ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x51005100510051001a0007009b0005, extendPacket1 0x21002100210021001c003700030029, extendPacket1 0x414141414141414108a2480308a2002d⟩,
      ⟨extendPacket1 0x19001900190019002c000b001b000d, extendPacket1 0x2500250025002500260043000b002d, extendPacket1 0xa410a410a410a4102a848030483002d⟩,
      ⟨extendPacket1 0x70007000700070016000700250005, extendPacket1 0x2b002b002b002b002a0037001d0029, extendPacket1 0x4b004b004b004b000a0a00000c210000⟩], [
      ⟨0, 1, extendPacket1 0x46a046a046a046a0121029c82ffd0344⟩,
      ⟨0, 2, extendPacket1 0x61f061f061f061f000009420f77114f⟩,
      ⟨0, 3, extendPacket1 0x46a046a046a046a0121000000888169a⟩,
      ⟨0, 4, extendPacket1 0x279a2e1d0000⟩,
      ⟨0, 5, extendPacket1 0x10f00000000⟩,
      ⟨0, 6, extendPacket1 0x10f00000000⟩,
      ⟨1, 2, extendPacket1 0x94209420942094249cc098701210000⟩,
      ⟨1, 3, extendPacket1 0x1fb0000002a0000⟩,
      ⟨1, 4, extendPacket1 0x31290d20a00000⟩,
      ⟨1, 5, extendPacket1 0x6350635063506351d67098700000000⟩,
      ⟨1, 6, extendPacket1 0x4740098700000000⟩,
      ⟨2, 3, extendPacket1 0x90d090d090d090d01ca000000001414⟩,
      ⟨2, 4, extendPacket1 0x888409500000000⟩,
      ⟨2, 5, extendPacket1 0x61f061f061f061f07ce00000000002a⟩,
      ⟨2, 6, extendPacket1 0x4740000000000000⟩,
      ⟨3, 4, extendPacket1 0x1b000000000000⟩,
      ⟨3, 5, extendPacket1 0x635063506350635120b000000000000⟩,
      ⟨4, 5, extendPacket1 0x409500000000⟩,
      ⟨4, 6, extendPacket1 0x468a00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x220022002200220028002d001d0028, extendPacket1 0x380038003800380034003e00650014, extendPacket1 0x44224422442244227800500510895280⟩,
      ⟨extendPacket1 0x15001500150015002100210029002d, extendPacket1 0x430043004300430041004a0069003d, extendPacket1 0xc210c210c210c215005500508915280⟩,
      ⟨extendPacket1 0xb000b000b000b0005002d00060028, extendPacket1 0x4d004d004d004d0043003e006e0014, extendPacket1 0x48034803480348032805000018180000⟩], [
      ⟨0, 1, extendPacket1 0xe970e970e970e977a8701e034b41750⟩,
      ⟨0, 2, extendPacket1 0x481d481d481d481d000013040ebd01ca⟩,
      ⟨0, 3, extendPacket1 0x7ff07ff07ff07ff000014d113c15010⟩,
      ⟨0, 4, extendPacket1 0x40da40da40da40da1210141461140000⟩,
      ⟨0, 5, extendPacket1 0x40da40da40da40da0000141400005010⟩,
      ⟨0, 6, extendPacket1 0x468a468a468a468a1210130440540000⟩,
      ⟨1, 2, extendPacket1 0x9270927092709272802012508490571⟩,
      ⟨1, 3, extendPacket1 0x6500650065006500000000012113c1⟩,
      ⟨1, 4, extendPacket1 0x13c113c113c113c16897010f21810000⟩,
      ⟨1, 5, extendPacket1 0x7c8300c500000344⟩,
      ⟨1, 6, extendPacket1 0x2fd7010f06350000⟩,
      ⟨2, 3, extendPacket1 0x927092709270927000000c5002a01ca⟩,
      ⟨2, 4, extendPacket1 0x409500000000⟩,
      ⟨2, 5, extendPacket1 0x140f0000000001e0⟩,
      ⟨2, 6, extendPacket1 0x4740000006350000⟩,
      ⟨3, 4, extendPacket1 0x2a002a002a002a0000010f00000000⟩,
      ⟨3, 5, extendPacket1 0x2a002a002a002a0000141400000000⟩,
      ⟨3, 6, extendPacket1 0x2a002a002a002a000000c500000000⟩,
      ⟨4, 5, extendPacket1 0x145b145b145b145b0000409500000000⟩,
      ⟨4, 6, extendPacket1 0x468a00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2100210021002100250002000b0006, extendPacket1 0x51005100510051005300390043006a, extendPacket1 0x4411441144114411280560064830001e⟩,
      ⟨extendPacket1 0xc000c000c000c0029000e0024000e, extendPacket1 0x660066006600660065004d0044006e, extendPacket1 0x618061806180618280560064830001e⟩,
      ⟨extendPacket1 0x1d001d001d001d00250002000b0006, extendPacket1 0x67006700670067005300390043006a, extendPacket1 0x42094209420942090000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x481d481d481d481d5285088809680000⟩,
      ⟨0, 2, extendPacket1 0x481d481d481d481d120b280209421414⟩,
      ⟨0, 3, extendPacket1 0x5010⟩,
      ⟨0, 4, extendPacket1 0x5481548154815481120b279a00000000⟩,
      ⟨0, 5, extendPacket1 0x46c546c546c546c5140f204f00000000⟩,
      ⟨0, 6, extendPacket1 0x1414141414141414468a204f40544404⟩,
      ⟨1, 2, extendPacket1 0x280200000121002a⟩,
      ⟨1, 3, extendPacket1 0x46610000⟩,
      ⟨1, 4, extendPacket1 0x2802000000000000⟩,
      ⟨1, 5, extendPacket1 0x7c83000000000000⟩,
      ⟨1, 6, extendPacket1 0x6500650065006500604000006350344⟩,
      ⟨2, 3, extendPacket1 0xc546611414⟩,
      ⟨2, 4, extendPacket1 0x409500000000⟩,
      ⟨2, 5, extendPacket1 0x140f00000000002a⟩,
      ⟨2, 6, extendPacket1 0x61f061f061f061f060400000635055b⟩,
      ⟨3, 4, extendPacket1 0x10f00000000⟩,
      ⟨3, 5, extendPacket1 0xc500000000⟩,
      ⟨3, 6, extendPacket1 0xc50000468a⟩,
      ⟨4, 5, extendPacket1 0x145b145b145b145b140f409500000000⟩,
      ⟨4, 6, extendPacket1 0x6500650065006500604468a00000000⟩,
      ⟨5, 6, extendPacket1 0x1414141414141414408e000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4718
