import Levine.ChartWalshData.SignedPivot4_5236Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet11_ok : packet11.valid 4 5236 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5236 ledger0.rates packet11 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block11 : Section.Block 4 5236 := ⟨ledger0, packet11, ⟨packet11_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid11 : Section.Scores.paid block11 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket12 := widen 8 3 0

def packet12 : Section.Packet :=
  ⟨3, masks 8 3 [0xb800b800b8009c0016008b000b00b4], 7, ![
    ⟨extendPacket12 0x190019001900190061001900190091, extendPacket12 0x2ac12ac12ac12ac140112ac12ac17361⟩,
    ⟨extendPacket12 0xa200a200a200ea009200bc00f400a2, extendPacket12 0x4102410241022a82405220884b084102⟩,
    ⟨extendPacket12 0xbc00bc00bc00bc004800a200ea0048, extendPacket12 0x20882088208820886b8041022a826b80⟩,
    ⟨extendPacket12 0x6800680068002000200020002000e0, extendPacket12 0x6ac46ac46ac401440144014401443364⟩,
    ⟨extendPacket12 0x3000300030007800f4003000300030, extendPacket12 0x150015001506ad04b08015001500150⟩,
    ⟨extendPacket12 0x400040004000400040004000400040, extendPacket12 0x14001400140014001400140014001400⟩,
    ⟨extendPacket12 0x8800880088008800c0008800c000f4, extendPacket12 0x59a059a059a059a0322059a032204b08⟩], [
    ⟨16, [
      ⟨extendPacket12 0xa500a500a50041004800ac002a0048, extendPacket12 0x50005000500190004001a00440004, extendPacket12 0xa410a410a4141146180209408a24b00⟩,
      ⟨extendPacket12 0x4700470047001700b200fc00140009, extendPacket12 0x2700270027001f000a0022004a001d, extendPacket12 0x4b004b004b0003034114348018600285⟩,
      ⟨extendPacket12 0x3100310031002100010060000d0008, extendPacket12 0x2900290029003100290028004b0024, extendPacket12 0x50055005500544110055114410a41980⟩,
      ⟨extendPacket12 0x18001800180018001a0070000a0031, extendPacket12 0x3800380038003800460030004c0029, extendPacket12 0x198019801980078010c2055000665005⟩,
      ⟨extendPacket12 0x2a002a002a004e001300ac002a0048, extendPacket12 0x4200420042003e004b001a00440004, extendPacket12 0x8a208a208a201863003000000000000⟩,
      ⟨extendPacket12 0x42004200420041004800ac002a0048, extendPacket12 0x4a004a004a00190004001a00440004, extendPacket12 0x660066006600000000000000000000⟩], [
      ⟨0, 1, extendPacket12 0x2a802a802a802130013000009940070⟩,
      ⟨0, 2, extendPacket12 0x5500550055021322080000088854db⟩,
      ⟨0, 3, extendPacket12 0x82508250825019f0046216a0b3c1688⟩,
      ⟨0, 4, extendPacket12 0x9420942094200000000216a00004223⟩,
      ⟨0, 5, extendPacket12 0x2fd02fd02fd16dd001320a000004131⟩,
      ⟨0, 6, extendPacket12 0x1c501c501c50370c169b000014200000⟩,
      ⟨1, 2, extendPacket12 0x411441144114000061a7000000000000⟩,
      ⟨1, 3, extendPacket12 0x40264026402601240046005500554131⟩,
      ⟨1, 4, extendPacket12 0x41414141414100000000005500004141⟩,
      ⟨1, 5, extendPacket12 0xbb0000142000000000⟩,
      ⟨1, 6, extendPacket12 0x38c0055000000000000⟩,
      ⟨2, 3, extendPacket12 0x1246349000000d6019f⟩,
      ⟨2, 4, extendPacket12 0x1ca⟩,
      ⟨2, 5, extendPacket12 0x888⟩,
      ⟨2, 6, extendPacket12 0x21843480000000000000⟩,
      ⟨3, 4, extendPacket12 0x41414141414140300000013600000025⟩,
      ⟨3, 5, extendPacket12 0x550055005514750046005500000025⟩,
      ⟨3, 6, extendPacket12 0xad00ad00ad149b16881489022b0000⟩,
      ⟨4, 5, extendPacket12 0x40300000147500000000⟩,
      ⟨4, 6, extendPacket12 0x148d148d148d00000000148900000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket12 0x1a001a001a00b2004600a500f40041, extendPacket12 0x5200520052001a001a000300020019, extendPacket12 0x10c210c210c241140a0a0a414b000055⟩,
      ⟨extendPacket12 0x30003000300fc007c00b200130049, extendPacket12 0x530053005300240054001c004d003d, extendPacket12 0x3300330033348002a8411421210a14⟩,
      ⟨extendPacket12 0x4000400040001001d004700040014, extendPacket12 0x540054005400390055002700520048, extendPacket12 0x7800780078555552804b4b28284848⟩,
      ⟨extendPacket12 0x1d001d001d00020014004e001d001d, extendPacket12 0x5500550055006a0058003e00530055, extendPacket12 0x10891089108924427800001e42094209⟩,
      ⟨extendPacket12 0x1a001a001a001b001200a500f40041, extendPacket12 0x5200520052006b0062000300020019, extendPacket12 0x4832222000000000000⟩], [
      ⟨0, 1, extendPacket12 0x19f019f019f201b000000fc63490070⟩,
      ⟨0, 2, extendPacket12 0xad00ad00ad20a040984a57225d4803⟩,
      ⟨0, 3, extendPacket12 0x2184409801ca20234399⟩,
      ⟨0, 4, extendPacket12 0x132013201320055000001ca2a0301ca⟩,
      ⟨0, 5, extendPacket12 0x40980a7500000362⟩,
      ⟨0, 6, extendPacket12 0x142014201420764d5610219602a8222d⟩,
      ⟨1, 2, extendPacket12 0x2b59411400000000⟩,
      ⟨1, 3, extendPacket12 0x550013019f03624131⟩,
      ⟨1, 4, extendPacket12 0x5500550055403001ca00fc42234141⟩,
      ⟨1, 5, extendPacket12 0x13000000000000⟩,
      ⟨1, 6, extendPacket12 0x142014201420038c02bb21964b340000⟩,
      ⟨2, 3, extendPacket12 0x216a402201494114⟩,
      ⟨2, 4, extendPacket12 0x55005500550000212c402200000917⟩,
      ⟨2, 5, extendPacket12 0x1420602b411400000917⟩,
      ⟨2, 6, extendPacket12 0x14201420142000005c23000002a8280d⟩,
      ⟨3, 4, extendPacket12 0x1ca016300000000⟩,
      ⟨3, 5, extendPacket12 0x15040000005500000025⟩,
      ⟨3, 6, extendPacket12 0x16880000022b01ba⟩,
      ⟨4, 5, extendPacket12 0x54100000005500000055⟩,
      ⟨4, 6, extendPacket12 0x2a80000022b01ca⟩,
      ⟨5, 6, extendPacket12 0x2a8000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket12 0x200020002000e0009002a00190042, extendPacket12 0x6a006a006a001e000d00440001000a, extendPacket12 0x606060606060186028508a220c10066⟩,
      ⟨extendPacket12 0x1b001b001b00b300070013001e000a, extendPacket12 0x6b006b006b00230013004d0006000e, extendPacket12 0x48304830483144103483003208a0066⟩,
      ⟨extendPacket12 0x1c001c001c000f004f000400070042, extendPacket12 0x6c006c006c0027001700520007000a, extendPacket12 0x2a802a802a80483004b2828004b0000⟩,
      ⟨extendPacket12 0x5000500050060000e001d00190042, extendPacket12 0x6d006d006d0028001e00530001000a, extendPacket12 0x2d002d002d11440186108900000000⟩], [
      ⟨0, 1, extendPacket12 0x42db42db42db00ee408b287d225d02a8⟩,
      ⟨0, 2, extendPacket12 0x2fd02fd02fd0055409829b7228b0070⟩,
      ⟨0, 3, extendPacket12 0x40264026402601ca019f200900000000⟩,
      ⟨0, 4, extendPacket12 0x13288100000000⟩,
      ⟨0, 5, extendPacket12 0x14201420142000000000000000000000⟩,
      ⟨0, 6, extendPacket12 0x14201420142015040000219600000000⟩,
      ⟨1, 2, extendPacket12 0x43bc000003b40312⟩,
      ⟨1, 3, extendPacket12 0x550055005500ee019f016300004131⟩,
      ⟨1, 4, extendPacket12 0xee0055000000000000⟩,
      ⟨1, 5, extendPacket12 0xbb0000000000000000⟩,
      ⟨1, 6, extendPacket12 0x1504000035b600000000⟩,
      ⟨2, 3, extendPacket12 0x550055005500550362402201494114⟩,
      ⟨2, 4, extendPacket12 0x2a8000000000000⟩,
      ⟨2, 5, extendPacket12 0x14200000000000000000⟩,
      ⟨2, 6, extendPacket12 0x15040000142000000000⟩,
      ⟨3, 4, extendPacket12 0x1240046000000000000⟩,
      ⟨3, 5, extendPacket12 0x1240000000000000000⟩,
      ⟨3, 6, extendPacket12 0x149b0000540200000000⟩,
      ⟨4, 6, extendPacket12 0x142000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket12 0x190019001900190008001900090003, extendPacket12 0x10001000100010024000100190013, extendPacket12 0x20c120c120c10a41078020c100550033⟩,
      ⟨extendPacket12 0x1e001e001e00560049001e000e004b, extendPacket12 0x6000600060006002d0006001e0017, extendPacket12 0x208a208a208a0a0a0285208a001e0033⟩,
      ⟨extendPacket12 0x70007000700420047000700170003, extendPacket12 0x700070007004a00330007001f0013, extendPacket12 0x4b004b004b00660303004b004b0000⟩,
      ⟨extendPacket12 0x1900190019000d0006001900090003, extendPacket12 0x100010001004d003a000100190013, extendPacket12 0x2d0606000000000000⟩], [
      ⟨0, 1, extendPacket12 0x21c721c721c70a20408b200902fd02a8⟩,
      ⟨0, 2, extendPacket12 0x200d200d200d0a9b408b21c3022b0055⟩,
      ⟨0, 3, extendPacket12 0x55019f0000011c0000⟩,
      ⟨0, 4, extendPacket12 0x130000011c0000⟩,
      ⟨0, 6, extendPacket12 0x21922192219220f50000219600000000⟩,
      ⟨1, 2, extendPacket12 0x41144114411400bb4265000003b40312⟩,
      ⟨1, 3, extendPacket12 0xee019f016300554131⟩,
      ⟨1, 4, extendPacket12 0x55000000550000⟩,
      ⟨1, 5, extendPacket12 0x1420000000000000⟩,
      ⟨1, 6, extendPacket12 0xbb1688219600000000⟩,
      ⟨2, 3, extendPacket12 0x407340734073019f02ee0000011c4131⟩,
      ⟨2, 4, extendPacket12 0x324000000550055⟩,
      ⟨2, 5, extendPacket12 0x1420000000000000⟩,
      ⟨2, 6, extendPacket12 0x219221922192213f1704000000000000⟩,
      ⟨3, 4, extendPacket12 0x46000000000000⟩,
      ⟨3, 5, extendPacket12 0x1420000000000000⟩,
      ⟨3, 6, extendPacket12 0x1688000000000000⟩,
      ⟨4, 5, extendPacket12 0x1420000000000000⟩,
      ⟨4, 6, extendPacket12 0x1704000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket12 0x410041004100a50041000900600002, extendPacket12 0x19001900190005000900190028002a, extendPacket12 0x55005500550a414114005511440066⟩,
      ⟨extendPacket12 0x460046004600160021000e0070004a, extendPacket12 0x1e001e001e00260021001e0030002e, extendPacket12 0x1e001e001e0a0a4411001e05500066⟩,
      ⟨extendPacket12 0x1f001f001f0003000f001700500002, extendPacket12 0x3f003f003f00530037001f0038002a, extendPacket12 0x4b004b004b00330483004b14140000⟩,
      ⟨extendPacket12 0x4100410041004c004e000900600002, extendPacket12 0x19001900190054003e00190028002a, extendPacket12 0x780186000000000000⟩], [
      ⟨0, 1, extendPacket12 0x4073407340730a9b408b00a9000002a8⟩,
      ⟨0, 2, extendPacket12 0xad00ad00ad0055408b016300000070⟩,
      ⟨0, 3, extendPacket12 0x4026402640260000018c013600000000⟩,
      ⟨0, 4, extendPacket12 0x1320132013200550013013600000000⟩,
      ⟨0, 5, extendPacket12 0xad00ad00ad0a200000000000000000⟩,
      ⟨0, 6, extendPacket12 0x21922192219220f50000219600000000⟩,
      ⟨1, 2, extendPacket12 0x41144114411400bb4265000000000312⟩,
      ⟨1, 3, extendPacket12 0x55005500550000019f013603624131⟩,
      ⟨1, 4, extendPacket12 0x550055005500bb0055005503620000⟩,
      ⟨1, 5, extendPacket12 0x40264026402600bb1475000000000000⟩,
      ⟨1, 6, extendPacket12 0xbb1688219600000000⟩,
      ⟨2, 3, extendPacket12 0x402640264026017140cd005500004114⟩,
      ⟨2, 4, extendPacket12 0x550055005500bb0324005500000000⟩,
      ⟨2, 5, extendPacket12 0xad00ad00ad00bb5527000000000000⟩,
      ⟨2, 6, extendPacket12 0x219221922192213f1704000000000000⟩,
      ⟨3, 4, extendPacket12 0x46000000550000⟩,
      ⟨3, 5, extendPacket12 0x40734073407300000046000014200000⟩,
      ⟨3, 6, extendPacket12 0x160b0000⟩,
      ⟨4, 5, extendPacket12 0x1420000000000000⟩,
      ⟨4, 6, extendPacket12 0x17040000160b0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket12 0x100010001004f001b004900470043, extendPacket12 0x39003900390007006f003900270033, extendPacket12 0x111111111111208a0c212a80004b0033⟩,
      ⟨extendPacket12 0x6000600060014001500140049000b, extendPacket12 0x3e003e003e004c0071004a00390037, extendPacket12 0x18181818181828280c21282800550033⟩,
      ⟨extendPacket12 0x4500450045001a001b000d004e0043, extendPacket12 0x4d004d004d0052006f004b003e0033, extendPacket12 0x9090909090908a2000002a8001e0000⟩], [
      ⟨0, 1, extendPacket12 0x8700870087028c640cd2a7c02fd02a8⟩,
      ⟨0, 2, extendPacket12 0xad00ad00ad088800130000022b0055⟩,
      ⟨0, 3, extendPacket12 0xf800f800f828284141000002fd0000⟩,
      ⟨0, 4, extendPacket12 0x8dd08dd08dd088841072a8002fd0000⟩,
      ⟨0, 5, extendPacket12 0x8dd08dd08dd000000002a8000000000⟩,
      ⟨0, 6, extendPacket12 0x1c051c051c05204e00000a2000000000⟩,
      ⟨1, 2, extendPacket12 0x41b941b941b900bb4810000003b40312⟩,
      ⟨1, 3, extendPacket12 0x414141414141000000000163027e4131⟩,
      ⟨1, 4, extendPacket12 0x41144114411400ee00000000027e0000⟩,
      ⟨1, 5, extendPacket12 0x41144114411400001420000000000000⟩,
      ⟨1, 6, extendPacket12 0x55995599559900bb1420219600000000⟩,
      ⟨2, 3, extendPacket12 0x40734073407300bb48030000019f4131⟩,
      ⟨2, 4, extendPacket12 0xf800f800f800004803000000d60055⟩,
      ⟨2, 5, extendPacket12 0xad00ad00ad00001420000000000000⟩,
      ⟨2, 6, extendPacket12 0x148d148d148d00bb1420000000000000⟩,
      ⟨3, 4, extendPacket12 0x41414141414100000000000000000000⟩,
      ⟨3, 5, extendPacket12 0x40734073407300001420000000000000⟩,
      ⟨3, 6, extendPacket12 0x408b408b408b00bb1420000000000000⟩,
      ⟨4, 5, extendPacket12 0x1420000000000000⟩,
      ⟨4, 6, extendPacket12 0xee1420000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet12_ok : packet12.valid 4 5236 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5236 ledger0.rates packet12 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block12 : Section.Block 4 5236 := ⟨ledger0, packet12, ⟨packet12_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid12 : Section.Scores.paid block12 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket13 := widen 8 0 0

def packet13 : Section.Packet :=
  ⟨0, masks 8 0 [0x6], 7, ![
    ⟨extendPacket13 0x51, extendPacket13 0x4141⟩,
    ⟨extendPacket13 0x56, extendPacket13 0xa0a⟩,
    ⟨extendPacket13 0x48, extendPacket13 0x6b80⟩,
    ⟨extendPacket13 0x20, extendPacket13 0x144⟩,
    ⟨extendPacket13 0x30, extendPacket13 0x150⟩,
    ⟨extendPacket13 0x40, extendPacket13 0x1400⟩,
    ⟨extendPacket13 0xc0, extendPacket13 0x3220⟩], [
    ⟨16, [
      ⟨extendPacket13 0x48, extendPacket13 0x4, extendPacket13 0x6180⟩,
      ⟨extendPacket13 0x19, extendPacket13 0x5, extendPacket13 0x20c1⟩,
      ⟨extendPacket13 0x70, extendPacket13 0x30, extendPacket13 0x550⟩,
      ⟨extendPacket13 0x21, extendPacket13 0x31, extendPacket13 0x4411⟩], [
      ⟨0, 2, extendPacket13 0x6283⟩,
      ⟨0, 4, extendPacket13 0x55⟩,
      ⟨0, 5, extendPacket13 0x5561⟩,
      ⟨0, 6, extendPacket13 0x1682⟩,
      ⟨2, 4, extendPacket13 0x4141⟩]⟩,
    ⟨16, [
      ⟨extendPacket13 0x7, extendPacket13 0x3, extendPacket13 0x303⟩,
      ⟨extendPacket13 0x9, extendPacket13 0x1d, extendPacket13 0x285⟩,
      ⟨extendPacket13 0xe, extendPacket13 0x1e, extendPacket13 0x186⟩], [
      ⟨0, 1, extendPacket13 0x2f7⟩,
      ⟨0, 2, extendPacket13 0x2f7⟩,
      ⟨0, 3, extendPacket13 0x195⟩,
      ⟨0, 4, extendPacket13 0x4081⟩,
      ⟨1, 2, extendPacket13 0x2a2⟩,
      ⟨1, 3, extendPacket13 0x2f7⟩,
      ⟨1, 4, extendPacket13 0x2a2⟩,
      ⟨2, 4, extendPacket13 0x4141⟩]⟩,
    ⟨16, [
      ⟨extendPacket13 0x51, extendPacket13 0x1, extendPacket13 0x4141⟩,
      ⟨extendPacket13 0x60, extendPacket13 0x28, extendPacket13 0x1144⟩,
      ⟨extendPacket13 0x31, extendPacket13 0x29, extendPacket13 0x5005⟩], [
      ⟨0, 2, extendPacket13 0x362⟩,
      ⟨0, 3, extendPacket13 0x55⟩,
      ⟨0, 5, extendPacket13 0x4141⟩,
      ⟨0, 6, extendPacket13 0x1682⟩,
      ⟨2, 3, extendPacket13 0x4141⟩]⟩,
    ⟨16, [
      ⟨extendPacket13 0x17, extendPacket13 0x1b, extendPacket13 0x303⟩,
      ⟨extendPacket13 0x1, extendPacket13 0x39, extendPacket13 0x505⟩,
      ⟨extendPacket13 0x6, extendPacket13 0x3a, extendPacket13 0x606⟩], [
      ⟨0, 1, extendPacket13 0x2f7⟩,
      ⟨0, 2, extendPacket13 0x362⟩,
      ⟨0, 3, extendPacket13 0x4114⟩,
      ⟨0, 5, extendPacket13 0x15b5⟩,
      ⟨0, 6, extendPacket13 0x1682⟩,
      ⟨1, 2, extendPacket13 0x2135⟩,
      ⟨1, 3, extendPacket13 0x55⟩,
      ⟨1, 5, extendPacket13 0x1682⟩,
      ⟨1, 6, extendPacket13 0x3480⟩,
      ⟨2, 3, extendPacket13 0x4141⟩]⟩,
    ⟨16, [
      ⟨extendPacket13 0x47, extendPacket13 0x23, extendPacket13 0x303⟩,
      ⟨extendPacket13 0x49, extendPacket13 0x3d, extendPacket13 0x285⟩,
      ⟨extendPacket13 0x4e, extendPacket13 0x3e, extendPacket13 0x186⟩], [
      ⟨0, 1, extendPacket13 0x2f7⟩,
      ⟨0, 2, extendPacket13 0x2f7⟩,
      ⟨0, 3, extendPacket13 0x195⟩,
      ⟨0, 4, extendPacket13 0x4081⟩,
      ⟨1, 2, extendPacket13 0x2a2⟩,
      ⟨1, 3, extendPacket13 0x2f7⟩,
      ⟨1, 4, extendPacket13 0x2a2⟩,
      ⟨2, 4, extendPacket13 0x4141⟩]⟩,
    ⟨8, [
      ⟨extendPacket13 0x56, extendPacket13 0x2, extendPacket13 0xa0a⟩,
      ⟨extendPacket13 0x4f, extendPacket13 0x7, extendPacket13 0x4b⟩,
      ⟨extendPacket13 0x68, extendPacket13 0xc, extendPacket13 0x8c4⟩,
      ⟨extendPacket13 0x39, extendPacket13 0xd, extendPacket13 0x285⟩], [
      ⟨0, 1, extendPacket13 0x5f⟩,
      ⟨0, 2, extendPacket13 0x2a2⟩,
      ⟨0, 3, extendPacket13 0x55⟩,
      ⟨1, 2, extendPacket13 0xa2a⟩,
      ⟨1, 3, extendPacket13 0xa20⟩]⟩,
    ⟨8, [
      ⟨extendPacket13 0x1e, extendPacket13 0x6, extendPacket13 0x6180⟩,
      ⟨extendPacket13 0x3e, extendPacket13 0xe, extendPacket13 0x6006⟩,
      ⟨extendPacket13 0x6f, extendPacket13 0xf, extendPacket13 0x186⟩], [
      ⟨0, 1, extendPacket13 0x2a2⟩,
      ⟨0, 2, extendPacket13 0x2a2⟩,
      ⟨0, 3, extendPacket13 0x4114⟩,
      ⟨2, 3, extendPacket13 0x20a0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet13_ok : packet13.valid 4 5236 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5236 ledger0.rates packet13 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236

namespace Levine.ChartWalshPrice.SignedPivot4_5236

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block13 : Section.Block 4 5236 := ⟨ledger0, packet13, ⟨packet13_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5236
