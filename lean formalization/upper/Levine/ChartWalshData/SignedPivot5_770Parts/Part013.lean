import Levine.ChartWalshData.SignedPivot5_770Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot5_770

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 9 3 0

def packet3 : Section.Packet :=
  ⟨3, masks 9 3 [0x165016501650165003a003100330038], 8, ![
    ⟨extendPacket3 0x1520152015201520071013200510071, extendPacket3 0x41424142414241425401401254115401⟩,
    ⟨extendPacket3 0x31003100310031012c01840184019a, extendPacket3 0x55415541554155412188541854183582⟩,
    ⟨extendPacket3 0x88008800880088011200880088012c, extendPacket3 0x75807580758075804002758075802188⟩,
    ⟨extendPacket3 0x100010001000100098005101120098, extendPacket3 0x40004000400047584541140027584⟩,
    ⟨extendPacket3 0x1e401e401e401e400a80030003000a8, extendPacket3 0x55485548554855487590001400147590⟩,
    ⟨extendPacket3 0x600060006000600040004000400040, extendPacket3 0x1500150015001500140014001400140⟩,
    ⟨extendPacket3 0x800080008000800080008000800080, extendPacket3 0xa000a000a000a000a000a000a000a00⟩,
    ⟨extendPacket3 0x1c001c001c001c001c001c001c001c0, extendPacket3 0x2d202d202d202d202d202d202d202d20⟩], [
    ⟨16, [
      ⟨extendPacket3 0x88008800880088003e00b600a60041, extendPacket3 0x400040004000400060003001a0019, extendPacket3 0x6180618061806180410a140a140a5005⟩,
      ⟨extendPacket3 0x1da01da01da01da00960088002e011c, extendPacket3 0x500050005000500160004001e001c, extendPacket3 0x10c210c210c210c2140a34806006210c⟩,
      ⟨extendPacket3 0xb900b900b900b90041010c00870031, extendPacket3 0x600060006000600190006002b0021, extendPacket3 0x20c120c120c120c114140198410a4141⟩,
      ⟨extendPacket3 0xb600b600b600b6011c0086000f011d, extendPacket3 0x11001100110011001a0013002f0025, extendPacket3 0x140a140a140a140a2094001e30033048⟩,
      ⟨extendPacket3 0x410041004100410031013c00210041, extendPacket3 0x2a002a002a002a0021001600310019, extendPacket3 0x44114411441144114141210c05050000⟩,
      ⟨extendPacket3 0x10c010c010c010c011d00b600a60041, extendPacket3 0x3400340034003400230003001a0019, extendPacket3 0x19801980198019820c1000000000000⟩], [
      ⟨0, 1, extendPacket3 0x413041304130413074971420001d2140⟩,
      ⟨0, 2, extendPacket3 0x45c245c245c245c214200000740b14be⟩,
      ⟨0, 3, extendPacket3 0x40d040d040d040d014bc0000001d5435⟩,
      ⟨0, 4, extendPacket3 0x5b005b005b005b44be001f501f54ab⟩,
      ⟨0, 5, extendPacket3 0x4422000050025435⟩,
      ⟨0, 7, extendPacket3 0x155c000000000000⟩,
      ⟨1, 2, extendPacket3 0x31c931c931c931c901e0348005540000⟩,
      ⟨1, 3, extendPacket3 0x4a904a904a904a925750000000025e9⟩,
      ⟨1, 4, extendPacket3 0x1420142014201420203c0000001d25e9⟩,
      ⟨1, 5, extendPacket3 0x447944794479447921400000001d2409⟩,
      ⟨1, 7, extendPacket3 0x5d5000000000000⟩,
      ⟨2, 3, extendPacket3 0x549009e⟩,
      ⟨2, 4, extendPacket3 0x1bb01bb01bb01bb408b215f215d04a9⟩,
      ⟨2, 5, extendPacket3 0x1bb01bb01bb01bb000000002409017e⟩,
      ⟨3, 4, extendPacket3 0x4a90000001d0000⟩,
      ⟨3, 5, extendPacket3 0x5b005b005b005b04a9000000000000⟩,
      ⟨3, 7, extendPacket3 0x15c0000000000000⟩,
      ⟨4, 5, extendPacket3 0x5b005b005b005b00000000001d0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1fb01fb01fb01fb0099003e0051002e, extendPacket3 0xf000f000f000f003100070001000e, extendPacket3 0x618061806180618020c1208a44110186⟩,
      ⟨extendPacket3 0x8700870087008701fa00510088001e, extendPacket3 0x130013001300130034000800040016, extendPacket3 0x4b004b004b004b2442441155004092⟩,
      ⟨extendPacket3 0x3e003e003e003e003f000e010c01db, extendPacket3 0x15001500150015003f00170006001b, extendPacket3 0x208a208a208a208a0483001e01984114⟩,
      ⟨extendPacket3 0x1d201d201d201d200990061004f002e, extendPacket3 0x4100410041004100310018000f000e, extendPacket3 0x4b004b004b004b000000500510890000⟩,
      ⟨extendPacket3 0x49004900490049009901fa0051002e, extendPacket3 0x6e006e006e006e003100250001000e, extendPacket3 0x8910891089108910000348000000000⟩,
      ⟨extendPacket3 0x11b011b011b011b0099003e0051002e, extendPacket3 0x6f006f006f006f003100070001000e, extendPacket3 0x2d002d002d002d00000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x416b416b416b416b60b71420143d0000⟩,
      ⟨0, 2, extendPacket3 0x45c245c245c245c240170000408b4422⟩,
      ⟨0, 3, extendPacket3 0x4130413041304130408b0000143d44bc⟩,
      ⟨0, 4, extendPacket3 0x1f0000009e⟩,
      ⟨0, 5, extendPacket3 0x40d040d040d040d0017c000000000000⟩,
      ⟨0, 6, extendPacket3 0x41304130413041300000000000000000⟩,
      ⟨0, 7, extendPacket3 0xe890e890e890e89155c00000000155e⟩,
      ⟨1, 2, extendPacket3 0x20fb20fb20fb20fb6157348005540000⟩,
      ⟨1, 3, extendPacket3 0x5b005b005b005b01e01420001d4422⟩,
      ⟨1, 4, extendPacket3 0x5b005b005b005b0000501d0000416b⟩,
      ⟨1, 5, extendPacket3 0x408b408b408b408b0000142000000000⟩,
      ⟨1, 6, extendPacket3 0xa7b0a7b0a7b0a7b0000000000000000⟩,
      ⟨1, 7, extendPacket3 0x5d50000000015c0⟩,
      ⟨2, 3, extendPacket3 0x20a020a020a020a0408b000004a90437⟩,
      ⟨2, 4, extendPacket3 0x20fb20fb20fb20fb0000001f00000437⟩,
      ⟨2, 5, extendPacket3 0x17c20a000000000⟩,
      ⟨2, 6, extendPacket3 0xa200a200a200a200000000000000000⟩,
      ⟨2, 7, extendPacket3 0x5d7⟩,
      ⟨3, 4, extendPacket3 0x1f0000009e⟩,
      ⟨3, 6, extendPacket3 0xa200a200a200a200000000000000000⟩,
      ⟨3, 7, extendPacket3 0x15c0000000000000⟩,
      ⟨5, 6, extendPacket3 0xa200a200a200a200000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x2100210021002101fb0099009600b6, extendPacket3 0xa000a000a000a000d002c000a0006, extendPacket3 0x4141414141414141600620c1140a140a⟩,
      ⟨extendPacket3 0xa900a900a900a901dd002f001e0087, extendPacket3 0xe000e000e000e0043002f000e0027, extendPacket3 0x20c120c120c120c1660010c24092410a⟩,
      ⟨extendPacket3 0x11c011c011c011c0026004e001101f4, extendPacket3 0x3c003c003c003c004e00370021002c, extendPacket3 0x1980198019801980606600644115500⟩,
      ⟨extendPacket3 0x4e004e004e004e01fb0021011d00b6, extendPacket3 0x3d003d003d003d000d003800270006, extendPacket3 0x60186018601860180000550010890000⟩,
      ⟨extendPacket3 0x2100210021002101fb0113009600b6, extendPacket3 0xa000a000a000a000d0039000a0006, extendPacket3 0x50500000000⟩], [
      ⟨0, 1, extendPacket3 0x413041304130413001e01420443f51e2⟩,
      ⟨0, 2, extendPacket3 0x6539653965396539442220a01089009e⟩,
      ⟨0, 3, extendPacket3 0x44be408b14205002⟩,
      ⟨0, 4, extendPacket3 0x45994599459945990000408b00000000⟩,
      ⟨0, 5, extendPacket3 0x4130413041304130000001e050021420⟩,
      ⟨0, 6, extendPacket3 0xa20000000000000⟩,
      ⟨0, 7, extendPacket3 0xb5c000000000000⟩,
      ⟨1, 2, extendPacket3 0x20fb20fb20fb20fb615775f4001d0000⟩,
      ⟨1, 3, extendPacket3 0x257504b6001d0549⟩,
      ⟨1, 4, extendPacket3 0x54b400000000⟩,
      ⟨1, 5, extendPacket3 0x1e0001d009e⟩,
      ⟨1, 6, extendPacket3 0x20a0000000000000⟩,
      ⟨1, 7, extendPacket3 0x5d5000000000000⟩,
      ⟨2, 3, extendPacket3 0x2409408b0000⟩,
      ⟨2, 4, extendPacket3 0x20a020a020a020a00000241600000000⟩,
      ⟨2, 5, extendPacket3 0x20a020a020a020a00000000004a9009e⟩,
      ⟨2, 6, extendPacket3 0x4a37000000000000⟩,
      ⟨2, 7, extendPacket3 0xb5c000000000000⟩,
      ⟨3, 4, extendPacket3 0x1f00000000⟩,
      ⟨3, 6, extendPacket3 0xabc000000000000⟩,
      ⟨3, 7, extendPacket3 0xbc0000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x31003100310031004f001f006101da, extendPacket3 0x20002000200020007003f00110022, extendPacket3 0x4141414141414141140a004b50052442⟩,
      ⟨extendPacket3 0x5100510051005100a6003601fb00a9, extendPacket3 0x22002200220022000e0043001d0029, extendPacket3 0x4411441144114411140a0a0a600620c1⟩,
      ⟨extendPacket3 0x113011301130113004f00b00099001f, extendPacket3 0x2b002b002b002b000700500025002f, extendPacket3 0x55005500550055000000a1420c10483⟩,
      ⟨extendPacket3 0x31003100310031004f001901da01da, extendPacket3 0x20002000200020007006c002c0022, extendPacket3 0x89110c20000⟩,
      ⟨extendPacket3 0x31003100310031004f01fc006101da, extendPacket3 0x20002000200020007007600110022, extendPacket3 0x8c400000000⟩], [
      ⟨0, 1, extendPacket3 0x17c40940000602b⟩,
      ⟨0, 2, extendPacket3 0x5490549054905494422416b51ff0437⟩,
      ⟨0, 3, extendPacket3 0x1e001e001e001e05002001f54b60000⟩,
      ⟨0, 4, extendPacket3 0x408b54ab0000⟩,
      ⟨0, 5, extendPacket3 0x40d040d040d040d0000001ff554b017e⟩,
      ⟨0, 6, extendPacket3 0xa3f00000000⟩,
      ⟨0, 7, extendPacket3 0x155c00000000155e⟩,
      ⟨1, 2, extendPacket3 0x45dd000005d7⟩,
      ⟨1, 3, extendPacket3 0x4f204f204f204f2054904a900006562⟩,
      ⟨1, 4, extendPacket3 0x443d00000000⟩,
      ⟨1, 5, extendPacket3 0x4a904a904a904a90000001f000001e0⟩,
      ⟨1, 6, extendPacket3 0xe8900000000⟩,
      ⟨1, 7, extendPacket3 0x5d50bc0000015c0⟩,
      ⟨2, 3, extendPacket3 0x442204b625e90000⟩,
      ⟨2, 4, extendPacket3 0x1ff24140000⟩,
      ⟨2, 5, extendPacket3 0x5490549054905490000000024090000⟩,
      ⟨2, 6, extendPacket3 0x54900000000⟩,
      ⟨2, 7, extendPacket3 0x5d7⟩,
      ⟨3, 4, extendPacket3 0x4a940960000⟩,
      ⟨3, 5, extendPacket3 0x5b005b005b005b000001e0416b01e0⟩,
      ⟨3, 6, extendPacket3 0x1f00000000⟩,
      ⟨3, 7, extendPacket3 0x15c00bc000000000⟩,
      ⟨4, 5, extendPacket3 0x1f00000000⟩,
      ⟨4, 6, extendPacket3 0xa2000000000⟩,
      ⟨4, 7, extendPacket3 0xbc000000000⟩,
      ⟨5, 6, extendPacket3 0x1e000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x8000800080008000f01db013c0086, extendPacket3 0x440044004400440027001d0016001e, extendPacket3 0x1e001e001e001e0020c12094210c140a⟩,
      ⟨extendPacket3 0x11401140114011400a9001101f4002f, extendPacket3 0x780078007800780029002800320037, extendPacket3 0x181818181818181820c105501144140a⟩,
      ⟨extendPacket3 0x46004600460046000f011d00a90086, extendPacket3 0x790079007900790027002e0035001e, extendPacket3 0x6180618061806180000348020c10000⟩,
      ⟨extendPacket3 0x8000800080008000f01f4003f0086, extendPacket3 0x4400440044004400270032003f001e, extendPacket3 0x114410890000⟩], [
      ⟨0, 1, extendPacket3 0x5d5000004a945c2⟩,
      ⟨0, 2, extendPacket3 0x549054905490549043520a03560009e⟩,
      ⟨0, 3, extendPacket3 0x4a90000143d1420⟩,
      ⟨0, 4, extendPacket3 0x4a904a904a904a90000409400000000⟩,
      ⟨0, 5, extendPacket3 0x41304130413041300000000001e01420⟩,
      ⟨0, 6, extendPacket3 0xa200a200a200a200000000000000000⟩,
      ⟨0, 7, extendPacket3 0xe890e890e890e89155c00000000155e⟩,
      ⟨1, 2, extendPacket3 0x14201420142014202140348025f401e0⟩,
      ⟨1, 3, extendPacket3 0x142014201420142020a01096001d408b⟩,
      ⟨1, 4, extendPacket3 0x1420142014201420000054b400000000⟩,
      ⟨1, 5, extendPacket3 0x500250025002500201e001e001fd009e⟩,
      ⟨1, 7, extendPacket3 0x5d50000000015c0⟩,
      ⟨2, 3, extendPacket3 0x4a9000004a904a9⟩,
      ⟨2, 4, extendPacket3 0x20bf001d0000⟩,
      ⟨2, 5, extendPacket3 0x549054905490549017c20a02140009e⟩,
      ⟨2, 6, extendPacket3 0xa200a200a200a200000000000000000⟩,
      ⟨2, 7, extendPacket3 0x5d7⟩,
      ⟨3, 4, extendPacket3 0x4b600000000⟩,
      ⟨3, 5, extendPacket3 0x1e001e000000000⟩,
      ⟨3, 6, extendPacket3 0xa200a200a200a200000000000000000⟩,
      ⟨3, 7, extendPacket3 0x15c0000000000000⟩,
      ⟨4, 5, extendPacket3 0x1ff001d0000⟩,
      ⟨4, 6, extendPacket3 0xa200a200a200a200000000000000000⟩,
      ⟨5, 6, extendPacket3 0xa200a200a200a200000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_770

namespace Levine.ChartWalshPrice.SignedPivot5_770

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 5 770 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 770 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_770

namespace Levine.ChartWalshPrice.SignedPivot5_770

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 5 770 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_770
