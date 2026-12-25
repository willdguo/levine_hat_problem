import Levine.ChartWalshData.SignedPivot4_3973Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 3973 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3973 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973


namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 3973 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973


namespace Levine.ChartWalshPrice.SignedPivot4_3973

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

end Levine.ChartWalshPrice.SignedPivot4_3973


namespace Levine.ChartWalshPrice.SignedPivot4_3973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 2 0

def packet4 : Section.Packet :=
  ⟨2, masks 8 2 [0xb100b100510094], 7, ![
    ⟨extendPacket4 0xe200e2002200b1, extendPacket4 0x2006200666021421⟩,
    ⟨extendPacket4 0x34003400740022, extendPacket4 0x780878087f086602⟩,
    ⟨extendPacket4 0x48004800080048, extendPacket4 0x788078807f807880⟩,
    ⟨extendPacket4 0x51005100110020, extendPacket4 0x5241524155410064⟩,
    ⟨extendPacket4 0xd000d000800034, extendPacket4 0x4610461041047808⟩,
    ⟨extendPacket4 0x40004000d00040, extendPacket4 0x700070046100700⟩,
    ⟨extendPacket4 0xe000e000a000d0, extendPacket4 0x4660466041604610⟩], [
    ⟨16, [
      ⟨extendPacket4 0x9e009e002200f1, extendPacket4 0x7000700010021, extendPacket4 0x208a208a66001221⟩,
      ⟨extendPacket4 0x19001900080074, extendPacket4 0xc000c00040030, extendPacket4 0xa410a4107804b00⟩,
      ⟨extendPacket4 0x6000600fc0076, extendPacket4 0x1300130016003a, extendPacket4 0x6060606408c1144⟩,
      ⟨extendPacket4 0x1f001f00720077, extendPacket4 0x1f001f00310053, extendPacket4 0x4b004b21124830⟩,
      ⟨extendPacket4 0x74007400060075, extendPacket4 0x22002200330059, extendPacket4 0x4b004b00001e0055⟩,
      ⟨extendPacket4 0x3c003c002200f1, extendPacket4 0x26002600010021, extendPacket4 0x780078000000000⟩,
      ⟨extendPacket4 0x720072002200f1, extendPacket4 0x31003100010021, extendPacket4 0x6006600600000000⟩], [
      ⟨0, 1, extendPacket4 0x4837483740bf45ac⟩,
      ⟨0, 2, extendPacket4 0x888088844240000⟩,
      ⟨0, 3, extendPacket4 0x20eb20eb07ac10cd⟩,
      ⟨0, 4, extendPacket4 0x268b268b60351d37⟩,
      ⟨0, 5, extendPacket4 0x60006060116ad⟩,
      ⟨0, 6, extendPacket4 0x25⟩,
      ⟨1, 2, extendPacket4 0x28022802029a1801⟩,
      ⟨1, 3, extendPacket4 0x6beb6beb00000044⟩,
      ⟨1, 4, extendPacket4 0x1089108900000601⟩,
      ⟨1, 5, extendPacket4 0x3003300323bd4589⟩,
      ⟨1, 6, extendPacket4 0x6010⟩,
      ⟨2, 4, extendPacket4 0x601060101ad0000⟩,
      ⟨2, 5, extendPacket4 0xbb90bb900001801⟩,
      ⟨2, 6, extendPacket4 0x2802⟩,
      ⟨3, 4, extendPacket4 0x5561556100000000⟩,
      ⟨3, 5, extendPacket4 0x1688168807ac0356⟩,
      ⟨3, 6, extendPacket4 0x356⟩,
      ⟨4, 5, extendPacket4 0x601060101ad0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x7a007a002a0022, extendPacket4 0x15001500050002, extendPacket4 0x1e001e0019806600⟩,
      ⟨extendPacket4 0x81008100110048, extendPacket4 0x18001800080004, extendPacket4 0x1441144114417800⟩,
      ⟨extendPacket4 0x8000800190008, extendPacket4 0x240024000c0024, extendPacket4 0x2d002d002a800780⟩,
      ⟨extendPacket4 0x1700170017002a, extendPacket4 0x3b003b003b0026, extendPacket4 0x303030303031980⟩,
      ⟨extendPacket4 0xe000e000020022, extendPacket4 0x40004000510002, extendPacket4 0x660066024420000⟩,
      ⟨extendPacket4 0x20002002a0022, extendPacket4 0x41004100050002, extendPacket4 0x2222222200000000⟩], [
      ⟨0, 1, extendPacket4 0x280228025f121688⟩,
      ⟨0, 2, extendPacket4 0x23bd0000⟩,
      ⟨0, 3, extendPacket4 0x3353335327470000⟩,
      ⟨0, 4, extendPacket4 0x268b268b67990000⟩,
      ⟨0, 5, extendPacket4 0x23bb23bb268b1688⟩,
      ⟨0, 6, extendPacket4 0x20eb20eb268b0000⟩,
      ⟨1, 2, extendPacket4 0x3003300311246e99⟩,
      ⟨1, 3, extendPacket4 0x300330031e610000⟩,
      ⟨1, 4, extendPacket4 0x2802280241120000⟩,
      ⟨1, 5, extendPacket4 0x4b004b0021272398⟩,
      ⟨1, 6, extendPacket4 0x3560000⟩,
      ⟨2, 3, extendPacket4 0x29a0000⟩,
      ⟨2, 5, extendPacket4 0x331033100002802⟩,
      ⟨3, 4, extendPacket4 0x660066000610000⟩,
      ⟨3, 5, extendPacket4 0x331033106010000⟩,
      ⟨3, 6, extendPacket4 0x350035001cc0000⟩,
      ⟨4, 5, extendPacket4 0x4589458900000000⟩,
      ⟨4, 6, extendPacket4 0x601060100000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xec00ec00740091, extendPacket4 0x36003600020009, extendPacket4 0x198019833001441⟩,
      ⟨extendPacket4 0xe000e008e000a, extendPacket4 0x3700370027002e, extendPacket4 0x408c408c208a10a4⟩,
      ⟨extendPacket4 0x780078007a000b, extendPacket4 0x54005400350047, extendPacket4 0x50505050121204b0⟩,
      ⟨extendPacket4 0x760076000e0009, extendPacket4 0x6300630037004d, extendPacket4 0x66006601980055⟩,
      ⟨extendPacket4 0xf100f100740091, extendPacket4 0x68006800020009, extendPacket4 0x1221122100000000⟩,
      ⟨extendPacket4 0x13001300740091, extendPacket4 0x69006900020009, extendPacket4 0x303030300000000⟩], [
      ⟨0, 1, extendPacket4 0x70ba70ba503610ac⟩,
      ⟨0, 2, extendPacket4 0x208c208c221015bf⟩,
      ⟨0, 3, extendPacket4 0x30033003000010ac⟩,
      ⟨0, 4, extendPacket4 0x208c208c41120000⟩,
      ⟨0, 5, extendPacket4 0x331033100000000⟩,
      ⟨0, 6, extendPacket4 0x20ed20ed00000025⟩,
      ⟨1, 2, extendPacket4 0x3003300311240000⟩,
      ⟨1, 3, extendPacket4 0x3062306200000624⟩,
      ⟨1, 4, extendPacket4 0x33323332519b0000⟩,
      ⟨1, 5, extendPacket4 0x5301530133340000⟩,
      ⟨1, 6, extendPacket4 0x6033603300002599⟩,
      ⟨2, 3, extendPacket4 0x3500350000010e8⟩,
      ⟨2, 4, extendPacket4 0x29a0000⟩,
      ⟨2, 5, extendPacket4 0x331033100001089⟩,
      ⟨2, 6, extendPacket4 0x208a⟩,
      ⟨3, 5, extendPacket4 0x530053000000025⟩,
      ⟨3, 6, extendPacket4 0x530053000000356⟩,
      ⟨4, 5, extendPacket4 0x331033100000000⟩,
      ⟨4, 6, extendPacket4 0x350035000000000⟩,
      ⟨5, 6, extendPacket4 0x350035000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x340034001f001c, extendPacket4 0x20002003f003c, extendPacket4 0x78007800208a01e0⟩,
      ⟨extendPacket4 0x1100110013001d, extendPacket4 0x28002800590055, extendPacket4 0x14411441222202a8⟩,
      ⟨extendPacket4 0x7e007e0070001f, extendPacket4 0x4700470060005f, extendPacket4 0x244224420330004b⟩,
      ⟨extendPacket4 0x1b001b000c0003, extendPacket4 0x4d004d00660063, extendPacket4 0x4803480301980303⟩], [
      ⟨0, 1, extendPacket4 0x78327832208a3334⟩,
      ⟨0, 2, extendPacket4 0x208a2599⟩,
      ⟨0, 3, extendPacket4 0x3353335306600061⟩,
      ⟨0, 4, extendPacket4 0x601060106010513⟩,
      ⟨0, 5, extendPacket4 0x268b0513⟩,
      ⟨0, 6, extendPacket4 0x26ea1688⟩,
      ⟨1, 2, extendPacket4 0x7832783203371d12⟩,
      ⟨1, 3, extendPacket4 0x63026302029a0373⟩,
      ⟨1, 4, extendPacket4 0x6010601029a0d9b⟩,
      ⟨1, 5, extendPacket4 0x3376503⟩,
      ⟨1, 6, extendPacket4 0x78537853029a0601⟩,
      ⟨2, 3, extendPacket4 0x1b511b5101cc0888⟩,
      ⟨2, 4, extendPacket4 0x6010601029a0000⟩,
      ⟨2, 5, extendPacket4 0x3372398⟩,
      ⟨2, 6, extendPacket4 0x1cc1089⟩,
      ⟨3, 4, extendPacket4 0x4fa0888⟩,
      ⟨3, 5, extendPacket4 0x16e916e906600373⟩,
      ⟨3, 6, extendPacket4 0x13d913d905360061⟩,
      ⟨4, 5, extendPacket4 0x601060100000312⟩,
      ⟨4, 6, extendPacket4 0x601060100610000⟩,
      ⟨5, 6, extendPacket4 0x614388⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x48004800910002, extendPacket4 0x400040018000a, extendPacket4 0x7800780014412222⟩,
      ⟨extendPacket4 0x40004000a0016, extendPacket4 0x52005200550012, extendPacket4 0x2850285010c20a0a⟩,
      ⟨extendPacket4 0x4c004c001b0014, extendPacket4 0x560056005d0018, extendPacket4 0x78007804832828⟩,
      ⟨extendPacket4 0x1d001d00910002, extendPacket4 0x5e005e0018000a, extendPacket4 0x5028502800000000⟩], [
      ⟨0, 1, extendPacket4 0x172510ac⟩,
      ⟨0, 2, extendPacket4 0x6010000⟩,
      ⟨0, 3, extendPacket4 0x5570000⟩,
      ⟨0, 4, extendPacket4 0x536⟩,
      ⟨1, 2, extendPacket4 0x2802280212131801⟩,
      ⟨1, 3, extendPacket4 0x10e810e817440312⟩,
      ⟨1, 4, extendPacket4 0x280228020000268b⟩,
      ⟨1, 6, extendPacket4 0x7853785311450000⟩,
      ⟨2, 3, extendPacket4 0x350035002fb0000⟩,
      ⟨2, 4, extendPacket4 0x331033100000000⟩,
      ⟨3, 4, extendPacket4 0x5500550000000888⟩,
      ⟨3, 6, extendPacket4 0x530053005570000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xa000a0076007e, extendPacket4 0x6500650053001e, extendPacket4 0x1e001e000666600⟩,
      ⟨extendPacket4 0x700070007e003c, extendPacket4 0x70007000570034, extendPacket4 0x550055000660780⟩,
      ⟨extendPacket4 0xc000c0076001e, extendPacket4 0x76007600530036, extendPacket4 0x198019800006180⟩,
      ⟨extendPacket4 0x1500150076007e, extendPacket4 0x7a007a0053001e, extendPacket4 0x528052800000000⟩], [
      ⟨0, 1, extendPacket4 0x1801180142251688⟩,
      ⟨0, 2, extendPacket4 0x888088803370000⟩,
      ⟨0, 3, extendPacket4 0x13b813b800000000⟩,
      ⟨0, 4, extendPacket4 0x43880000⟩,
      ⟨0, 5, extendPacket4 0x331033100001688⟩,
      ⟨0, 6, extendPacket4 0x61006100000000⟩,
      ⟨1, 2, extendPacket4 0x1089108903371089⟩,
      ⟨1, 3, extendPacket4 0x5be85be800006611⟩,
      ⟨1, 4, extendPacket4 0x4e304e3041120000⟩,
      ⟨1, 5, extendPacket4 0x5030503000004388⟩,
      ⟨1, 6, extendPacket4 0x61006100000000⟩,
      ⟨2, 3, extendPacket4 0x1b301b3000000000⟩,
      ⟨2, 4, extendPacket4 0xbb90bb903370000⟩,
      ⟨2, 5, extendPacket4 0x3003⟩,
      ⟨2, 6, extendPacket4 0x61006100610000⟩,
      ⟨3, 4, extendPacket4 0x4388438800000000⟩,
      ⟨3, 5, extendPacket4 0x13b813b800000000⟩,
      ⟨3, 6, extendPacket4 0x530053000000000⟩,
      ⟨4, 5, extendPacket4 0x4388438800000000⟩,
      ⟨4, 6, extendPacket4 0x61006100000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3973
