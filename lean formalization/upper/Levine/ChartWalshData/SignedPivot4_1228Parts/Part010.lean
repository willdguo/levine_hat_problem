import Levine.ChartWalshData.SignedPivot4_1228Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_1228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet7_ok : packet7.valid 4 1228 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1228 ledger0.rates packet7 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1228

namespace Levine.ChartWalshPrice.SignedPivot4_1228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block7 : Section.Block 4 1228 := ⟨ledger0, packet7, ⟨packet7_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1228

namespace Levine.ChartWalshPrice.SignedPivot4_1228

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

end Levine.ChartWalshPrice.SignedPivot4_1228

namespace Levine.ChartWalshPrice.SignedPivot4_1228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket8 := widen 8 3 0

def packet8 : Section.Packet :=
  ⟨3, masks 8 3 [0xed00ed00ed00ed004a009d00640092], 7, ![
    ⟨extendPacket8 0x72007200720072003100b200f100f1, extendPacket8 0x602260226022602255014c2279017901⟩,
    ⟨extendPacket8 0xf100f100f100f10024003100720024, extendPacket8 0x79017901790179017828550160227828⟩,
    ⟨extendPacket8 0x24002400240024007200e400080008, extendPacket8 0x7828782878287828602254287f807f80⟩,
    ⟨extendPacket8 0x10001000100010001000d000100072, extendPacket8 0x400040004000400042c0400046022⟩,
    ⟨extendPacket8 0x480048004800480080004000240040, extendPacket8 0x79907990799079902a10061078280610⟩,
    ⟨extendPacket8 0xa000a000a000a000a0006000600060, extendPacket8 0x2a402a402a402a402a40064006400640⟩,
    ⟨extendPacket8 0xc000c000c000c000c800c8008000d0, extendPacket8 0x2c002c002c002c00538053802a102c04⟩], [
    ⟨16, [
      ⟨extendPacket8 0x62006200620062003100b000080008, extendPacket8 0x90009000900090001002800040004, extendPacket8 0x6006600660066006550022442a802a80⟩,
      ⟨extendPacket8 0x4600460046004600240014002c002c, extendPacket8 0xd000d000d000d0002003c00140006, extendPacket8 0x18061806180618062828285002a802a8⟩,
      ⟨extendPacket8 0xe000e000e000e00210029001a001e, extendPacket8 0x1d001d001d001d0009004a0026001e, extendPacket8 0x208a208a208a208a0505028508a2208a⟩,
      ⟨extendPacket8 0x170017001700170005000b002e001a, extendPacket8 0x2f002f002f002f000b0053003e002c, extendPacket8 0x4b004b004b004b002d0033208a08a2⟩,
      ⟨extendPacket8 0x190019001900190062001a00080008, extendPacket8 0x32003200320032000c006100040004, extendPacket8 0x891089108910891600608a200000000⟩,
      ⟨extendPacket8 0x9000900090009004600b000080008, extendPacket8 0x3a003a003a003a000e002800040004, extendPacket8 0x550055005500551806000000000000⟩,
      ⟨extendPacket8 0x2d002d002d002d003100b000080008, extendPacket8 0x3e003e003e003e0001002800040004, extendPacket8 0x50055005500550050000000000000000⟩], [
      ⟨0, 1, extendPacket8 0x5113511351135113108910a328282124⟩,
      ⟨0, 2, extendPacket8 0x4c424c424c424c4250281cd000000000⟩,
      ⟨0, 3, extendPacket8 0x55824cf8211a2828⟩,
      ⟨0, 4, extendPacket8 0x65eb65eb65eb65eb000002fa2130210e⟩,
      ⟨0, 5, extendPacket8 0x245b245b245b245b0000002a2802090c⟩,
      ⟨0, 6, extendPacket8 0xe8900000000⟩,
      ⟨1, 2, extendPacket8 0x254a254a254a254a2802000000000351⟩,
      ⟨1, 3, extendPacket8 0xc590c590c590c5928284555002a002a⟩,
      ⟨1, 4, extendPacket8 0x108910891089108900000351002a002a⟩,
      ⟨1, 5, extendPacket8 0x78007800780078000000070e00000000⟩,
      ⟨1, 6, extendPacket8 0x2d000000000⟩,
      ⟨2, 3, extendPacket8 0x247101810000⟩,
      ⟨2, 4, extendPacket8 0x1ab01ab01ab01ab000002d003510181⟩,
      ⟨2, 5, extendPacket8 0xc590c590c590c59000002d000000181⟩,
      ⟨3, 4, extendPacket8 0x9000900090009000002ad2002a002a⟩,
      ⟨3, 5, extendPacket8 0x68f0000002a⟩,
      ⟨3, 6, extendPacket8 0x5de00000000⟩,
      ⟨4, 5, extendPacket8 0xcc90cc90cc90cc9000002d0002a0000⟩,
      ⟨4, 6, extendPacket8 0x35100000000⟩,
      ⟨5, 6, extendPacket8 0x18100000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xb200b200b200b20090001d00020029, extendPacket8 0x4100410041004100180046002a0045, extendPacket8 0x44224422442244220a1440a122222a80⟩,
      ⟨extendPacket8 0x3100310031003100b00018000a000d, extendPacket8 0x4200420042004200280048002e0047, extendPacket8 0x550055005500550022446180112210a4⟩,
      ⟨extendPacket8 0x96009600960096001e000e00110090, extendPacket8 0x450045004500450056005d00610050, extendPacket8 0x140a140a140a140a2112208a11110a14⟩,
      ⟨extendPacket8 0x15001500150015002a004c00190013, extendPacket8 0x46004600460046005c006400650059, extendPacket8 0x528052805280528092401e022113030⟩,
      ⟨extendPacket8 0xb200b200b200b2000a001f00020029, extendPacket8 0x41004100410041006c006f002a0045, extendPacket8 0x66004b00000000⟩], [
      ⟨0, 1, extendPacket8 0x502850285028502800004d5311083006⟩,
      ⟨0, 2, extendPacket8 0x2a002a002a002a000044d433433006⟩,
      ⟨0, 3, extendPacket8 0x1108247130121108⟩,
      ⟨0, 4, extendPacket8 0x1108002a000032d6⟩,
      ⟨0, 5, extendPacket8 0x1108045f00000000⟩,
      ⟨0, 6, extendPacket8 0x18150021804⟩,
      ⟨1, 2, extendPacket8 0x11081108110811082802002a002a08a7⟩,
      ⟨1, 3, extendPacket8 0x38a14d53000020a5⟩,
      ⟨1, 4, extendPacket8 0x30d3070e000008a7⟩,
      ⟨1, 5, extendPacket8 0x3203045f00000000⟩,
      ⟨1, 6, extendPacket8 0x2b5302d062c01804⟩,
      ⟨2, 3, extendPacket8 0x2a247103510351⟩,
      ⟨2, 4, extendPacket8 0x2fa002a00000604⟩,
      ⟨2, 5, extendPacket8 0x2fa002a00000000⟩,
      ⟨2, 6, extendPacket8 0x18103510604⟩,
      ⟨3, 4, extendPacket8 0x858268b000002d0⟩,
      ⟨3, 5, extendPacket8 0x2d000000000⟩,
      ⟨4, 6, extendPacket8 0x351018100000604⟩,
      ⟨5, 6, extendPacket8 0x351018100000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x24002400240024006c009000620024, extendPacket8 0x400040004000400520018000a0002, extendPacket8 0x282828282828282801980a1460062828⟩,
      ⟨extendPacket8 0x1e001e001e001e001b000700460016, extendPacket8 0x15001500150015005d0027001a001a, extendPacket8 0x208a208a208a208a0033094218060a0a⟩,
      ⟨extendPacket8 0x2a002a002a002a004c000200010012, extendPacket8 0x190019001900190062002900690028, extendPacket8 0x8a208a208a208a201e0060650052222⟩,
      ⟨extendPacket8 0x24002400240024000f001100250024, extendPacket8 0x40004000400040067003200790002, extendPacket8 0x4b055028050000⟩], [
      ⟨0, 1, extendPacket8 0x282828282828282801ab0df250282124⟩,
      ⟨0, 2, extendPacket8 0x2a002a002a002a0000080600000000⟩,
      ⟨0, 3, extendPacket8 0x2a002a002a002a1089080600002828⟩,
      ⟨0, 4, extendPacket8 0x125906a510a30000⟩,
      ⟨0, 5, extendPacket8 0x12590c5978002802⟩,
      ⟨0, 6, extendPacket8 0x78000000⟩,
      ⟨1, 2, extendPacket8 0xd620d620d620d62002a05f400000351⟩,
      ⟨1, 3, extendPacket8 0xd480d480d480d4818d100000000002a⟩,
      ⟨1, 4, extendPacket8 0x2802280228022802125905de2802002a⟩,
      ⟨1, 5, extendPacket8 0x1089000000000000⟩,
      ⟨1, 6, extendPacket8 0x351000000000000⟩,
      ⟨2, 3, extendPacket8 0x2a000000000000⟩,
      ⟨2, 4, extendPacket8 0x1ab01ab01ab01ab02fa06a500000604⟩,
      ⟨2, 5, extendPacket8 0x2fa02d000000604⟩,
      ⟨3, 4, extendPacket8 0x18101810181018108580ad60000002a⟩,
      ⟨3, 5, extendPacket8 0x68f0000002a⟩,
      ⟨4, 5, extendPacket8 0x2d000000000⟩,
      ⟨4, 6, extendPacket8 0x181000000000e89⟩,
      ⟨5, 6, extendPacket8 0x181000000000e89⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x6c006c006c006c000e00b20024006c, extendPacket8 0x14001400140014005e000100100016, extendPacket8 0x198019801980198410a442228280198⟩,
      ⟨extendPacket8 0x5000500050005001a00620012004c, extendPacket8 0x4e004e004e004e0064000900220026, extendPacket8 0x52805280528052809426006222201e0⟩,
      ⟨extendPacket8 0xb000b000b000b002b000500260004, extendPacket8 0x530053005300530065000e003a0032, extendPacket8 0x4b004b004b004b0480324240a0a0078⟩,
      ⟨extendPacket8 0x6c006c006c006c001f00b20024006c, extendPacket8 0x14001400140014006f000100100016, extendPacket8 0x4b000000000000⟩], [
      ⟨0, 1, extendPacket8 0x2828282828282828408b082c28280000⟩,
      ⟨0, 2, extendPacket8 0x24712471247124710000047500000000⟩,
      ⟨0, 3, extendPacket8 0x5183202e09180000⟩,
      ⟨0, 4, extendPacket8 0x900090009000904b8200002130090c⟩,
      ⟨0, 5, extendPacket8 0x43da00002802090c⟩,
      ⟨0, 6, extendPacket8 0xc590c590c590c590000000000000000⟩,
      ⟨1, 2, extendPacket8 0x2828282828282828000000000000002a⟩,
      ⟨1, 3, extendPacket8 0xd480d480d480d4818d16cd6002a0000⟩,
      ⟨1, 4, extendPacket8 0xdd80dd80dd80dd8002a0000002a08a7⟩,
      ⟨1, 5, extendPacket8 0x2fa00000000088d⟩,
      ⟨1, 6, extendPacket8 0x351000000000000⟩,
      ⟨2, 3, extendPacket8 0x2a002a002a002a0000200403510000⟩,
      ⟨2, 4, extendPacket8 0xba00ba00ba00ba002a0000035102d0⟩,
      ⟨2, 5, extendPacket8 0x2a0000000002d0⟩,
      ⟨2, 6, extendPacket8 0xc590c590c590c590000000000000000⟩,
      ⟨3, 4, extendPacket8 0xa880000002a0000⟩,
      ⟨3, 5, extendPacket8 0x2d0000000000000⟩,
      ⟨3, 6, extendPacket8 0xc590c590c590c590000000000000000⟩,
      ⟨4, 5, extendPacket8 0x2a02d0⟩,
      ⟨4, 6, extendPacket8 0xdd80dd80dd80dd80000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x120012001200120015003100180028, extendPacket8 0x6100610061006100030002000c0034, extendPacket8 0x6600660066006600909550007805500⟩,
      ⟨extendPacket8 0x280028002800280011002200270021, extendPacket8 0x700070007000700031001900530041, extendPacket8 0x7800780078007801111442203035500⟩,
      ⟨extendPacket8 0xc000c000c000c00040013002f0028, extendPacket8 0x740074007400740032001b00570034, extendPacket8 0x1e001e001e001e01818112204830000⟩], [
      ⟨0, 1, extendPacket8 0xd480d480d480d481089582e00000000⟩,
      ⟨0, 2, extendPacket8 0x2471247124712471000000002f93590e⟩,
      ⟨0, 4, extendPacket8 0x256025602560256009d946040000590e⟩,
      ⟨0, 5, extendPacket8 0x2a682a682a682a68018100000000590e⟩,
      ⟨0, 6, extendPacket8 0x64406440644064400000035169085dda⟩,
      ⟨1, 2, extendPacket8 0x28022802280228020000000025da0000⟩,
      ⟨1, 3, extendPacket8 0x5dda00000000⟩,
      ⟨1, 4, extendPacket8 0x28022802280228020858110800000000⟩,
      ⟨1, 5, extendPacket8 0x28022802280228020a88000000000000⟩,
      ⟨1, 6, extendPacket8 0x69086908690869080351000062c00000⟩,
      ⟨2, 3, extendPacket8 0x7910000⟩,
      ⟨2, 4, extendPacket8 0x1810181018101810000000007910000⟩,
      ⟨2, 5, extendPacket8 0xc730c730c730c730000000000000000⟩,
      ⟨2, 6, extendPacket8 0xe890c59⟩,
      ⟨4, 5, extendPacket8 0x2400240024002400000000000000000⟩,
      ⟨4, 6, extendPacket8 0xd480d480d480d480000000000000e89⟩,
      ⟨5, 6, extendPacket8 0xe89⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x23002300230023000100160003000c, extendPacket8 0x230023002300230039001500430036, extendPacket8 0x30303030303030311110a0a00330528⟩,
      ⟨extendPacket8 0x700070007000700140027000b0005, extendPacket8 0x27002700270027003a001700470043, extendPacket8 0x30303030303030318180a0a00330528⟩,
      ⟨extendPacket8 0x23002300230023002500160003000c, extendPacket8 0x23002300230023003b001500430036, extendPacket8 0x909000000000000⟩], [
      ⟨0, 1, extendPacket8 0x10890df20000002a⟩,
      ⟨0, 2, extendPacket8 0x2802280228022802000000000a49090c⟩,
      ⟨0, 4, extendPacket8 0x85846040000090c⟩,
      ⟨0, 5, extendPacket8 0x2828282828282828000000000000090c⟩,
      ⟨0, 6, extendPacket8 0x3510bc80dd8⟩,
      ⟨1, 2, extendPacket8 0x29132913291329130000002a002a002a⟩,
      ⟨1, 4, extendPacket8 0x2d046040000002a⟩,
      ⟨1, 5, extendPacket8 0x2802280228022802000000000000002a⟩,
      ⟨1, 6, extendPacket8 0x35100000000002a⟩,
      ⟨2, 5, extendPacket8 0xe330e330e330e330000000000000000⟩,
      ⟨2, 6, extendPacket8 0x9180c59⟩,
      ⟨4, 6, extendPacket8 0xe89⟩,
      ⟨5, 6, extendPacket8 0xe89⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x2f002f002f002f000b00250013001b, extendPacket8 0x570057005700570055003e004b005d, extendPacket8 0x4830483048304830483052800334803⟩,
      ⟨extendPacket8 0x1b001b001b001b002f002c001b0017, extendPacket8 0x5b005b005b005b00570044004f006b, extendPacket8 0x4830483048304830483052800334803⟩], [
      ⟨0, 1, extendPacket8 0x45210dd8000068a3⟩,
      ⟨0, 2, extendPacket8 0x2802280228022802502800000a49445f⟩,
      ⟨0, 3, extendPacket8 0x245b245b245b245b0000000000002828⟩,
      ⟨0, 4, extendPacket8 0x46040000408b⟩,
      ⟨0, 5, extendPacket8 0x408b⟩,
      ⟨0, 6, extendPacket8 0x2828282828282828000003510bc81cd0⟩,
      ⟨1, 2, extendPacket8 0x29132913291329135002002a002a0c73⟩,
      ⟨1, 3, extendPacket8 0x291329132913291300000dd800002802⟩,
      ⟨1, 4, extendPacket8 0x410a000008a7⟩,
      ⟨1, 5, extendPacket8 0x70e000008a7⟩,
      ⟨1, 6, extendPacket8 0x28022802280228020181070e00001cd0⟩,
      ⟨2, 3, extendPacket8 0x2a0000002a⟩,
      ⟨2, 4, extendPacket8 0x1810181018101810000002a00000000⟩,
      ⟨2, 5, extendPacket8 0x2a00000000⟩,
      ⟨2, 6, extendPacket8 0xc730c730c730c730000002a09180000⟩,
      ⟨3, 4, extendPacket8 0x181018101810181000000000000002a⟩,
      ⟨3, 5, extendPacket8 0x2a⟩,
      ⟨3, 6, extendPacket8 0xc590c590c590c590000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1228

namespace Levine.ChartWalshPrice.SignedPivot4_1228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet8_ok : packet8.valid 4 1228 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1228 ledger0.rates packet8 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1228

namespace Levine.ChartWalshPrice.SignedPivot4_1228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block8 : Section.Block 4 1228 := ⟨ledger0, packet8, ⟨packet8_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1228

namespace Levine.ChartWalshPrice.SignedPivot4_1228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid8 : Section.Scores.paid block8 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1228

namespace Levine.ChartWalshPrice.SignedPivot4_1228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket9 := widen 8 0 0

def packet9 : Section.Packet :=
  ⟨0, masks 8 0 [0x65], 7, ![
    ⟨extendPacket9 0x72, extendPacket9 0x6022⟩,
    ⟨extendPacket9 0x31, extendPacket9 0x5501⟩,
    ⟨extendPacket9 0x8, extendPacket9 0x7f80⟩,
    ⟨extendPacket9 0x10, extendPacket9 0x4⟩,
    ⟨extendPacket9 0x24, extendPacket9 0x7828⟩,
    ⟨extendPacket9 0x60, extendPacket9 0x640⟩,
    ⟨extendPacket9 0x80, extendPacket9 0x2a10⟩], [
    ⟨16, [
      ⟨extendPacket9 0x31, extendPacket9 0x2, extendPacket9 0x5500⟩,
      ⟨extendPacket9 0x62, extendPacket9 0x9, extendPacket9 0x6006⟩,
      ⟨extendPacket9 0x21, extendPacket9 0xa, extendPacket9 0x505⟩,
      ⟨extendPacket9 0x24, extendPacket9 0x10, extendPacket9 0x2828⟩,
      ⟨extendPacket9 0x46, extendPacket9 0x19, extendPacket9 0x1806⟩,
      ⟨extendPacket9 0x5, extendPacket9 0x1a, extendPacket9 0x2d⟩], [
      ⟨0, 1, extendPacket9 0x5028⟩,
      ⟨0, 3, extendPacket9 0x6011⟩,
      ⟨0, 4, extendPacket9 0x2802⟩,
      ⟨1, 3, extendPacket9 0x1448⟩,
      ⟨1, 4, extendPacket9 0x1089⟩,
      ⟨2, 3, extendPacket9 0x919⟩,
      ⟨3, 4, extendPacket9 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x39, extendPacket9 0x6, extendPacket9 0x2a80⟩,
      ⟨extendPacket9 0x18, extendPacket9 0xc, extendPacket9 0x1980⟩,
      ⟨extendPacket9 0x2c, extendPacket9 0x14, extendPacket9 0x2a8⟩,
      ⟨extendPacket9 0xd, extendPacket9 0x1e, extendPacket9 0x1089⟩,
      ⟨extendPacket9 0x12, extendPacket9 0x21, extendPacket9 0x2222⟩,
      ⟨extendPacket9 0x23, extendPacket9 0x23, extendPacket9 0x303⟩], [
      ⟨0, 1, extendPacket9 0x603b⟩,
      ⟨0, 2, extendPacket9 0x2131⟩,
      ⟨0, 3, extendPacket9 0x40a1⟩,
      ⟨0, 4, extendPacket9 0x40a1⟩,
      ⟨0, 5, extendPacket9 0x20b0⟩,
      ⟨1, 2, extendPacket9 0x919⟩,
      ⟨1, 3, extendPacket9 0x408b⟩,
      ⟨1, 4, extendPacket9 0x51a9⟩,
      ⟨1, 5, extendPacket9 0x181⟩,
      ⟨2, 3, extendPacket9 0x919⟩,
      ⟨2, 4, extendPacket9 0x351⟩,
      ⟨3, 4, extendPacket9 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x1a, extendPacket9 0x25, extendPacket9 0x8a2⟩,
      ⟨extendPacket9 0x2b, extendPacket9 0x27, extendPacket9 0x483⟩,
      ⟨extendPacket9 0x2, extendPacket9 0x29, extendPacket9 0x660⟩,
      ⟨extendPacket9 0x26, extendPacket9 0x39, extendPacket9 0xa0a⟩,
      ⟨extendPacket9 0x1f, extendPacket9 0x3f, extendPacket9 0x4b⟩], [
      ⟨0, 1, extendPacket9 0x20b0⟩,
      ⟨0, 2, extendPacket9 0x2a⟩,
      ⟨0, 3, extendPacket9 0x40a1⟩,
      ⟨1, 2, extendPacket9 0x209a⟩,
      ⟨1, 3, extendPacket9 0x45cb⟩,
      ⟨1, 4, extendPacket9 0x1ab⟩,
      ⟨1, 5, extendPacket9 0x540⟩,
      ⟨2, 3, extendPacket9 0x919⟩,
      ⟨2, 4, extendPacket9 0x919⟩,
      ⟨2, 5, extendPacket9 0x540⟩,
      ⟨4, 5, extendPacket9 0x2d0⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x8, extendPacket9 0x4, extendPacket9 0x1980⟩,
      ⟨extendPacket9 0x15, extendPacket9 0x12, extendPacket9 0x909⟩,
      ⟨extendPacket9 0x1d, extendPacket9 0x16, extendPacket9 0x1089⟩], [
      ⟨0, 1, extendPacket9 0x20b0⟩,
      ⟨1, 2, extendPacket9 0x2983⟩,
      ⟨1, 4, extendPacket9 0x1122⟩,
      ⟨2, 4, extendPacket9 0x898⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x7, extendPacket9 0x33, extendPacket9 0x4b⟩,
      ⟨extendPacket9 0xf, extendPacket9 0x37, extendPacket9 0x4b⟩], [
      ⟨0, 2, extendPacket9 0x2a⟩,
      ⟨1, 2, extendPacket9 0x611⟩,
      ⟨1, 5, extendPacket9 0x790⟩,
      ⟨2, 4, extendPacket9 0x2a⟩,
      ⟨2, 5, extendPacket9 0x540⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x7a, extendPacket9 0x5, extendPacket9 0x1980⟩,
      ⟨extendPacket9 0x6a, extendPacket9 0xd, extendPacket9 0x8a2⟩,
      ⟨extendPacket9 0x5b, extendPacket9 0xf, extendPacket9 0x40a1⟩,
      ⟨extendPacket9 0x5e, extendPacket9 0x15, extendPacket9 0x6180⟩,
      ⟨extendPacket9 0x6f, extendPacket9 0x17, extendPacket9 0x3003⟩], [
      ⟨0, 1, extendPacket9 0x410a⟩,
      ⟨0, 2, extendPacket9 0x919⟩,
      ⟨0, 3, extendPacket9 0x408b⟩,
      ⟨0, 4, extendPacket9 0x4813⟩,
      ⟨1, 2, extendPacket9 0x209a⟩,
      ⟨1, 3, extendPacket9 0x181⟩,
      ⟨1, 4, extendPacket9 0x10a3⟩,
      ⟨2, 3, extendPacket9 0x919⟩,
      ⟨2, 4, extendPacket9 0x181⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x29, extendPacket9 0xe, extendPacket9 0x2a80⟩,
      ⟨extendPacket9 0xa, extendPacket9 0x2d, extendPacket9 0x1980⟩,
      ⟨extendPacket9 0x17, extendPacket9 0x3b, extendPacket9 0x303⟩,
      ⟨extendPacket9 0x43, extendPacket9 0x3, extendPacket9 0x3003⟩], [
      ⟨0, 1, extendPacket9 0x20b0⟩,
      ⟨0, 2, extendPacket9 0x62c1⟩,
      ⟨0, 3, extendPacket9 0x209a⟩,
      ⟨0, 4, extendPacket9 0x4813⟩,
      ⟨0, 5, extendPacket9 0x408b⟩,
      ⟨1, 2, extendPacket9 0x7f90⟩,
      ⟨1, 3, extendPacket9 0x1089⟩,
      ⟨1, 4, extendPacket9 0x40a1⟩,
      ⟨1, 5, extendPacket9 0x5613⟩,
      ⟨2, 4, extendPacket9 0x351⟩,
      ⟨2, 5, extendPacket9 0xe89⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x67, extendPacket9 0x13, extendPacket9 0x909⟩,
      ⟨extendPacket9 0x34, extendPacket9 0x18, extendPacket9 0x7800⟩,
      ⟨extendPacket9 0x4e, extendPacket9 0x1d, extendPacket9 0x6180⟩,
      ⟨extendPacket9 0x7f, extendPacket9 0x1f, extendPacket9 0x1089⟩], [
      ⟨0, 1, extendPacket9 0x7098⟩,
      ⟨0, 2, extendPacket9 0x2828⟩,
      ⟨0, 3, extendPacket9 0x40a1⟩,
      ⟨1, 2, extendPacket9 0x7981⟩,
      ⟨1, 3, extendPacket9 0x408b⟩,
      ⟨2, 3, extendPacket9 0x919⟩,
      ⟨2, 4, extendPacket9 0x2a⟩,
      ⟨3, 4, extendPacket9 0x2a⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x2e, extendPacket9 0x3d, extendPacket9 0x6180⟩,
      ⟨extendPacket9 0x4b, extendPacket9 0x7, extendPacket9 0x40a1⟩,
      ⟨extendPacket9 0x53, extendPacket9 0xb, extendPacket9 0x2121⟩], [
      ⟨0, 1, extendPacket9 0x6190⟩,
      ⟨0, 2, extendPacket9 0x2131⟩,
      ⟨0, 3, extendPacket9 0x40a1⟩,
      ⟨0, 4, extendPacket9 0x6011⟩,
      ⟨0, 5, extendPacket9 0x6011⟩,
      ⟨1, 2, extendPacket9 0x181⟩,
      ⟨1, 3, extendPacket9 0x181⟩,
      ⟨2, 3, extendPacket9 0x181⟩,
      ⟨2, 4, extendPacket9 0x181⟩,
      ⟨2, 5, extendPacket9 0x181⟩]⟩,
    ⟨8, [
      ⟨extendPacket9 0x51, extendPacket9 0x22, extendPacket9 0x4141⟩,
      ⟨extendPacket9 0x68, extendPacket9 0x24, extendPacket9 0x6180⟩,
      ⟨extendPacket9 0x59, extendPacket9 0x26, extendPacket9 0x20c1⟩], [
      ⟨1, 2, extendPacket9 0x6781⟩,
      ⟨1, 5, extendPacket9 0x790⟩,
      ⟨2, 5, extendPacket9 0x540⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1228

namespace Levine.ChartWalshPrice.SignedPivot4_1228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet9_ok : packet9.valid 4 1228 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1228 ledger0.rates packet9 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1228

namespace Levine.ChartWalshPrice.SignedPivot4_1228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block9 : Section.Block 4 1228 := ⟨ledger0, packet9, ⟨packet9_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1228
