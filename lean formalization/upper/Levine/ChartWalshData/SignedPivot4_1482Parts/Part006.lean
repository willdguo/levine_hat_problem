import Levine.ChartWalshData.SignedPivot4_1482Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_1482

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 1482 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1482 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1482


namespace Levine.ChartWalshPrice.SignedPivot4_1482

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 1482 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1482


namespace Levine.ChartWalshPrice.SignedPivot4_1482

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

end Levine.ChartWalshPrice.SignedPivot4_1482


namespace Levine.ChartWalshPrice.SignedPivot4_1482

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 8 2 [0x31003100730054], 7, ![
    ⟨extendPacket2 0xf200f200710051, extendPacket2 0x1e221e225c115c41⟩,
    ⟨extendPacket2 0xc400c400e400f2, extendPacket2 0x68006800381e22⟩,
    ⟨extendPacket2 0x88008800880088, extendPacket2 0xe800e800e800e80⟩,
    ⟨extendPacket2 0x51005100f200f0, extendPacket2 0x5c415c411e227844⟩,
    ⟨extendPacket2 0xf000f000d00020, extendPacket2 0x7844784478140050⟩,
    ⟨extendPacket2 0xc000c000e000c4, extendPacket2 0x7810781078400068⟩,
    ⟨extendPacket2 0x80008000800080, extendPacket2 0x7100710071007100⟩], [
    ⟨16, [
      ⟨extendPacket2 0xbe00be00450009, extendPacket2 0x700070013001d, extendPacket2 0x10c210c224240285⟩,
      ⟨extendPacket2 0x29002900220067, extendPacket2 0x1c001c00180023, extendPacket2 0x285028506064209⟩,
      ⟨extendPacket2 0x4000400e0001d, extendPacket2 0x22002200200025, extendPacket2 0x2850285078001089⟩,
      ⟨extendPacket2 0x4800480004004e, extendPacket2 0x2400240022002e, extendPacket2 0x3480348018606006⟩,
      ⟨extendPacket2 0x1900190012001f, extendPacket2 0x2c002c0028002f, extendPacket2 0x891089142423003⟩,
      ⟨extendPacket2 0x6000600450009, extendPacket2 0x3300330013001d, extendPacket2 0x606060600000000⟩], [
      ⟨0, 1, extendPacket2 0x1980198015c41ff6⟩,
      ⟨0, 2, extendPacket2 0x28202820a585603⟩,
      ⟨0, 3, extendPacket2 0x4e404e44fb479dc⟩,
      ⟨0, 4, extendPacket2 0x273f273f21440887⟩,
      ⟨0, 5, extendPacket2 0x30033003049e0077⟩,
      ⟨1, 2, extendPacket2 0x28202820000172c⟩,
      ⟨1, 3, extendPacket2 0x4e404e4000008ad⟩,
      ⟨1, 4, extendPacket2 0x29e429e421440000⟩,
      ⟨1, 5, extendPacket2 0x897089708f0005d⟩,
      ⟨2, 3, extendPacket2 0x64c064c00000282⟩,
      ⟨2, 4, extendPacket2 0x239623960a580282⟩,
      ⟨2, 5, extendPacket2 0xa150a15060102a8⟩,
      ⟨3, 4, extendPacket2 0x4d004d00370887⟩,
      ⟨3, 5, extendPacket2 0x897089708c70077⟩,
      ⟨4, 5, extendPacket2 0x4d004d29830000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x4c004c00670047, extendPacket2 0x60006000b0033, extendPacket2 0x4c804c842094209⟩,
      ⟨extendPacket2 0x67006700290014, extendPacket2 0xb000b00150038, extendPacket2 0x4209420902857800⟩,
      ⟨extendPacket2 0x2b002b004e0045, extendPacket2 0xd000d001e0039, extendPacket2 0x483048360062409⟩,
      ⟨extendPacket2 0x20002000f0008, extendPacket2 0x110011002f0044, extendPacket2 0x42424242208a1e00⟩], [
      ⟨0, 1, extendPacket2 0x4d004d00374d01⟩,
      ⟨0, 2, extendPacket2 0x483048341451b02⟩,
      ⟨0, 3, extendPacket2 0x282028200375481⟩,
      ⟨0, 4, extendPacket2 0x2820282499f1980⟩,
      ⟨0, 5, extendPacket2 0x2d001980⟩,
      ⟨0, 6, extendPacket2 0x3884⟩,
      ⟨1, 2, extendPacket2 0x2cf02cf02a80601⟩,
      ⟨1, 3, extendPacket2 0x45db45db000008f0⟩,
      ⟨1, 4, extendPacket2 0x370601⟩,
      ⟨1, 5, extendPacket2 0x2a065c⟩,
      ⟨1, 6, extendPacket2 0x601⟩,
      ⟨2, 3, extendPacket2 0x483048302a80000⟩,
      ⟨2, 4, extendPacket2 0x2820000⟩,
      ⟨2, 5, extendPacket2 0x4830000⟩,
      ⟨3, 4, extendPacket2 0x4158415800370000⟩,
      ⟨3, 5, extendPacket2 0x2a002a⟩,
      ⟨4, 5, extendPacket2 0x29830000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x46004600210023, extendPacket2 0x53005300510043, extendPacket2 0x606060605050303⟩,
      ⟨extendPacket2 0x210021004d0021, extendPacket2 0x58005800570049, extendPacket2 0x505050502850505⟩,
      ⟨extendPacket2 0x1700170046000a, extendPacket2 0x5b005b005a004e, extendPacket2 0x4b004b06060186⟩,
      ⟨extendPacket2 0xc000c002a0028, extendPacket2 0x660066005c0054, extendPacket2 0x348034801860780⟩], [
      ⟨0, 1, extendPacket2 0x19cd19cd04830887⟩,
      ⟨0, 2, extendPacket2 0x173c173c13c5065c⟩,
      ⟨0, 3, extendPacket2 0x13bf13bf15c40887⟩,
      ⟨0, 4, extendPacket2 0x173c173c00001584⟩,
      ⟨0, 5, extendPacket2 0x3281328100000000⟩,
      ⟨0, 6, extendPacket2 0x38943894115a0000⟩,
      ⟨1, 2, extendPacket2 0x2a002a02820282⟩,
      ⟨1, 3, extendPacket2 0x4a904a902820e86⟩,
      ⟨1, 4, extendPacket2 0x8bd08bd00000000⟩,
      ⟨1, 5, extendPacket2 0x4d004d00000000⟩,
      ⟨1, 6, extendPacket2 0x1117111700370000⟩,
      ⟨2, 3, extendPacket2 0x64c064c028202df⟩,
      ⟨2, 4, extendPacket2 0x282⟩,
      ⟨2, 6, extendPacket2 0x1117111711470000⟩,
      ⟨3, 4, extendPacket2 0x4ce04ce00000000⟩,
      ⟨3, 6, extendPacket2 0x115a115a116d0000⟩,
      ⟨4, 6, extendPacket2 0x115a115a00001107⟩,
      ⟨5, 6, extendPacket2 0x1980198000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1d001d004a0029, extendPacket2 0xe000e003c000d, extendPacket2 0x1089108900660285⟩,
      ⟨extendPacket2 0x4e004e00b4000b, extendPacket2 0x17001700520017, extendPacket2 0x208a208a09240483⟩,
      ⟨extendPacket2 0x1f001f00110022, extendPacket2 0x1f001f0061001a, extendPacket2 0x3003300341410606⟩,
      ⟨extendPacket2 0x1d001d00070029, extendPacket2 0xe000e006b000d, extendPacket2 0x48030000⟩], [
      ⟨0, 1, extendPacket2 0xc590c5950350887⟩,
      ⟨0, 2, extendPacket2 0x4a904a90000065c⟩,
      ⟨0, 3, extendPacket2 0x4830483416f0887⟩,
      ⟨0, 4, extendPacket2 0x13d813d83c5a0887⟩,
      ⟨0, 5, extendPacket2 0x15c40000⟩,
      ⟨0, 6, extendPacket2 0x21440000⟩,
      ⟨1, 2, extendPacket2 0x67006700000282⟩,
      ⟨1, 3, extendPacket2 0x4ce04ce00370e86⟩,
      ⟨1, 4, extendPacket2 0x8da08da00370000⟩,
      ⟨1, 6, extendPacket2 0x11470000⟩,
      ⟨2, 3, extendPacket2 0x4ce04ce002a02df⟩,
      ⟨2, 4, extendPacket2 0x28202820c440282⟩,
      ⟨2, 5, extendPacket2 0xc440000⟩,
      ⟨3, 4, extendPacket2 0x2159215900370887⟩,
      ⟨3, 5, extendPacket2 0x8ed0000⟩,
      ⟨3, 6, extendPacket2 0x2a0000⟩,
      ⟨4, 5, extendPacket2 0x8c70000⟩,
      ⟨4, 6, extendPacket2 0x11470000⟩,
      ⟨5, 6, extendPacket2 0x11470000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2f002f001d004c, extendPacket2 0x2f002f00070024, extendPacket2 0x208a208a122104c8⟩,
      ⟨extendPacket2 0x4a004a001600be, extendPacket2 0x350035000a0026, extendPacket2 0x10c210c2121210c2⟩,
      ⟨extendPacket2 0x440044000b0016, extendPacket2 0x420042000d0032, extendPacket2 0x304830480033140a⟩], [
      ⟨0, 1, extendPacket2 0x175b175b00370000⟩,
      ⟨0, 2, extendPacket2 0x113d113d17460000⟩,
      ⟨0, 3, extendPacket2 0x282028215f30000⟩,
      ⟨0, 4, extendPacket2 0x2f822f8200001584⟩,
      ⟨0, 5, extendPacket2 0x1980198000000000⟩,
      ⟨1, 2, extendPacket2 0x2a802a8003715ae⟩,
      ⟨1, 3, extendPacket2 0x4ce04ce00370000⟩,
      ⟨1, 4, extendPacket2 0x2a⟩,
      ⟨1, 5, extendPacket2 0x4d004d0000005d⟩,
      ⟨1, 6, extendPacket2 0x4d004d00000000⟩,
      ⟨2, 3, extendPacket2 0x2820282062b0000⟩,
      ⟨2, 4, extendPacket2 0x23db23db00000000⟩,
      ⟨2, 5, extendPacket2 0x2a⟩,
      ⟨3, 4, extendPacket2 0x25da25da00000000⟩,
      ⟨4, 5, extendPacket2 0x298329830000002a⟩,
      ⟨4, 6, extendPacket2 0x3003300300000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1b001b00190003, extendPacket2 0x3d003d00250053, extendPacket2 0x4c804c800a413030⟩,
      ⟨extendPacket2 0x2d002d00410001, extendPacket2 0x3e003e00310059, extendPacket2 0x5280528014415050⟩,
      ⟨extendPacket2 0x8000800260044, extendPacket2 0x440044003a0060, extendPacket2 0x1e001e001e006060⟩], [
      ⟨0, 1, extendPacket2 0x1594159419801170⟩,
      ⟨0, 2, extendPacket2 0x4a904a906010000⟩,
      ⟨0, 3, extendPacket2 0x58d858d8198075d8⟩,
      ⟨0, 4, extendPacket2 0x3ed83ed804834586⟩,
      ⟨0, 5, extendPacket2 0x1f811f81049e4586⟩,
      ⟨0, 6, extendPacket2 0x3e953e9500000000⟩,
      ⟨1, 2, extendPacket2 0x2e502e506010000⟩,
      ⟨1, 3, extendPacket2 0x45964596000025f0⟩,
      ⟨1, 4, extendPacket2 0x4f4⟩,
      ⟨1, 5, extendPacket2 0x4f4⟩,
      ⟨2, 3, extendPacket2 0x64c064c06010000⟩,
      ⟨2, 4, extendPacket2 0x6010000⟩,
      ⟨2, 5, extendPacket2 0xc440000⟩,
      ⟨3, 4, extendPacket2 0x2159⟩,
      ⟨3, 5, extendPacket2 0x2173⟩,
      ⟨4, 5, extendPacket2 0x8da0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x230023002d002b, extendPacket2 0x49004900370007, extendPacket2 0x2121212112214422⟩,
      ⟨extendPacket2 0x15001500150002, extendPacket2 0x4a004a0043000a, extendPacket2 0x2121212121214422⟩,
      ⟨extendPacket2 0x2300230003002b, extendPacket2 0x49004900490007, extendPacket2 0x33000000⟩], [
      ⟨0, 1, extendPacket2 0x1d641d6404b40a72⟩,
      ⟨0, 2, extendPacket2 0x1d034704⟩,
      ⟨0, 3, extendPacket2 0x4d004d04b44982⟩,
      ⟨0, 4, extendPacket2 0x38d90000⟩,
      ⟨0, 5, extendPacket2 0x349d0000⟩,
      ⟨0, 6, extendPacket2 0x2114211404830000⟩,
      ⟨1, 2, extendPacket2 0x636002a⟩,
      ⟨1, 3, extendPacket2 0x483048300000c73⟩,
      ⟨1, 4, extendPacket2 0x2983298321730000⟩,
      ⟨1, 5, extendPacket2 0x370000⟩,
      ⟨1, 6, extendPacket2 0x1117111711470000⟩,
      ⟨2, 3, extendPacket2 0x6010000⟩,
      ⟨2, 4, extendPacket2 0xa580000⟩,
      ⟨2, 5, extendPacket2 0x6010000⟩,
      ⟨2, 6, extendPacket2 0x6010000⟩,
      ⟨3, 4, extendPacket2 0x21590000⟩,
      ⟨3, 6, extendPacket2 0x116d0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xb400b40008002a, extendPacket2 0x5200520044005e, extendPacket2 0x924092461800924⟩,
      ⟨extendPacket2 0xa000a001e00b4, extendPacket2 0x550055004e0068, extendPacket2 0x924092461800924⟩], [
      ⟨0, 1, extendPacket2 0x117011705c461b28⟩,
      ⟨0, 2, extendPacket2 0x1d291d290c440a58⟩,
      ⟨0, 3, extendPacket2 0x64c064c549c25da⟩,
      ⟨0, 4, extendPacket2 0x211421142d001584⟩,
      ⟨0, 5, extendPacket2 0x1d74⟩,
      ⟨0, 6, extendPacket2 0x21142114301e3480⟩,
      ⟨1, 2, extendPacket2 0x4b4112d⟩,
      ⟨1, 3, extendPacket2 0x4f4⟩,
      ⟨1, 4, extendPacket2 0x8970897298304a9⟩,
      ⟨1, 5, extendPacket2 0x4f4⟩,
      ⟨1, 6, extendPacket2 0x1117111711701584⟩,
      ⟨2, 3, extendPacket2 0x64c064c04a9005d⟩,
      ⟨2, 4, extendPacket2 0x4d004d0c590000⟩,
      ⟨2, 6, extendPacket2 0x1117111700001107⟩,
      ⟨3, 4, extendPacket2 0x21590887⟩,
      ⟨3, 5, extendPacket2 0x77⟩,
      ⟨3, 6, extendPacket2 0x116d0000⟩,
      ⟨4, 6, extendPacket2 0x1107⟩,
      ⟨5, 6, extendPacket2 0x1107⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1482
