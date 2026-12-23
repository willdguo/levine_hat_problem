import Levine.ChartWalshData.SignedPivot3_1145Parts.Part019

namespace Levine.ChartWalshPrice.SignedPivot3_1145

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 7 2 [0x72007200710058], 6, ![
    ⟨extendPacket2 0x31003100020071, extendPacket2 0x5425542566664c61⟩,
    ⟨extendPacket2 0x54005400540022, extendPacket2 0x6008600860086722⟩,
    ⟨extendPacket2 0x68006800680054, extendPacket2 0x6680668066806008⟩,
    ⟨extendPacket2 0x42004200710020, extendPacket2 0x7e227e224c610144⟩,
    ⟨extendPacket2 0x50005000500050, extendPacket2 0x1870187018701870⟩,
    ⟨extendPacket2 0x60006000600068, extendPacket2 0x1900190019006680⟩], [
    ⟨16, [
      ⟨extendPacket2 0x6800680011001c, extendPacket2 0x400040028002c, extendPacket2 0x66006600550004c8⟩,
      ⟨extendPacket2 0x2a002a0013001a, extendPacket2 0xc000c00290032, extendPacket2 0x8a208a2330010c2⟩,
      ⟨extendPacket2 0x40004005a001d, extendPacket2 0x12001200350035, extendPacket2 0x6060606001861089⟩,
      ⟨extendPacket2 0x90009000c001f, extendPacket2 0x1500150036003f, extendPacket2 0xa410a4107800483⟩,
      ⟨extendPacket2 0x1f001f000e001c, extendPacket2 0x1f001f0037002c, extendPacket2 0x483048360060000⟩], [
      ⟨0, 1, extendPacket2 0x33003364b7250f⟩,
      ⟨0, 2, extendPacket2 0x282028262b020ec⟩,
      ⟨0, 3, extendPacket2 0x483048369100153⟩,
      ⟨0, 4, extendPacket2 0x94209427e0114c6⟩,
      ⟨1, 2, extendPacket2 0x6482648202820282⟩,
      ⟨1, 3, extendPacket2 0x3300330922208a⟩,
      ⟨1, 4, extendPacket2 0x606260620000324d⟩,
      ⟨1, 5, extendPacket2 0x9110000⟩,
      ⟨2, 3, extendPacket2 0x632208a⟩,
      ⟨2, 4, extendPacket2 0x4e004e0000030a9⟩,
      ⟨2, 5, extendPacket2 0x282⟩,
      ⟨3, 4, extendPacket2 0xba30ba300000000⟩,
      ⟨4, 5, extendPacket2 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x12001200020007, extendPacket2 0x18001800010007, extendPacket2 0x424242422442004b⟩,
      ⟨extendPacket2 0x1e001e00190002, extendPacket2 0x2e002e000c000a, extendPacket2 0x410a410a20c10066⟩,
      ⟨extendPacket2 0x10001001b0005, extendPacket2 0x310031000d000d, extendPacket2 0x55005500483002d⟩,
      ⟨extendPacket2 0xc000c00020007, extendPacket2 0x36003600010007, extendPacket2 0x618061800000000⟩], [
      ⟨0, 1, extendPacket2 0x6067⟩,
      ⟨0, 2, extendPacket2 0x423a423a20ea6032⟩,
      ⟨0, 3, extendPacket2 0x4f984f98225b0055⟩,
      ⟨0, 4, extendPacket2 0x50005000000000⟩,
      ⟨0, 5, extendPacket2 0x4d1a4d1a00000000⟩,
      ⟨1, 2, extendPacket2 0x60106010000408b⟩,
      ⟨1, 3, extendPacket2 0x49aa49aa000020df⟩,
      ⟨1, 4, extendPacket2 0x40b840b800000000⟩,
      ⟨1, 5, extendPacket2 0x912091200000000⟩,
      ⟨2, 3, extendPacket2 0xf130f13063220df⟩,
      ⟨2, 4, extendPacket2 0x33003300000000⟩,
      ⟨2, 5, extendPacket2 0xf130f1300000000⟩,
      ⟨3, 4, extendPacket2 0x942094200000000⟩,
      ⟨3, 5, extendPacket2 0x912091200000000⟩,
      ⟨4, 5, extendPacket2 0x942094200000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xd000d006a0050, extendPacket2 0x7000700050010, extendPacket2 0x1089108900661860⟩,
      ⟨extendPacket2 0x16001600040003, extendPacket2 0xa000a00120013, extendPacket2 0x140a140a00783030⟩,
      ⟨extendPacket2 0x1b001b00060004, extendPacket2 0xd000d00130014, extendPacket2 0x4830483001e2850⟩], [
      ⟨0, 1, extendPacket2 0x2409240940de40b8⟩,
      ⟨0, 2, extendPacket2 0x7112711200666876⟩,
      ⟨0, 3, extendPacket2 0x551b551b69100000⟩,
      ⟨0, 4, extendPacket2 0x9771010⟩,
      ⟨1, 2, extendPacket2 0x408b408b00006001⟩,
      ⟨1, 3, extendPacket2 0x408b408b60320000⟩,
      ⟨1, 4, extendPacket2 0x1010⟩,
      ⟨2, 3, extendPacket2 0x483048300000000⟩,
      ⟨2, 4, extendPacket2 0x33⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x5000500680021, extendPacket2 0x23002300040011, extendPacket2 0x2d002d0066004411⟩,
      ⟨extendPacket2 0x80008001d0001, extendPacket2 0x240024001e0019, extendPacket2 0x2d002d0052805005⟩,
      ⟨extendPacket2 0x50005001f0006, extendPacket2 0x230023001f001e, extendPacket2 0x34801414⟩], [
      ⟨0, 1, extendPacket2 0x64826482660005d0⟩,
      ⟨0, 2, extendPacket2 0x4408440804b004d6⟩,
      ⟨0, 3, extendPacket2 0x6910453d⟩,
      ⟨0, 4, extendPacket2 0x7e011010⟩,
      ⟨0, 5, extendPacket2 0x912091200000000⟩,
      ⟨1, 2, extendPacket2 0x6001600100000000⟩,
      ⟨1, 3, extendPacket2 0x55⟩,
      ⟨1, 4, extendPacket2 0x1010⟩,
      ⟨1, 5, extendPacket2 0x912091200000000⟩,
      ⟨2, 3, extendPacket2 0x6320055⟩,
      ⟨2, 4, extendPacket2 0x1010⟩,
      ⟨2, 5, extendPacket2 0x912091200000000⟩,
      ⟨3, 4, extendPacket2 0x33⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x13001300500068, extendPacket2 0x29002900100020, extendPacket2 0x303030318606600⟩,
      ⟨extendPacket2 0x17001700080019, extendPacket2 0x3b003b00240021, extendPacket2 0x303030319802a80⟩,
      ⟨extendPacket2 0x130013000a001b, extendPacket2 0x2900290025002b, extendPacket2 0x1e04c80⟩], [
      ⟨0, 1, extendPacket2 0x483048300006810⟩,
      ⟨0, 2, extendPacket2 0x4d00000⟩,
      ⟨0, 3, extendPacket2 0x112011200f104c2a⟩,
      ⟨0, 4, extendPacket2 0x921092100600000⟩,
      ⟨0, 5, extendPacket2 0x1832183209710632⟩,
      ⟨1, 2, extendPacket2 0x601060100000000⟩,
      ⟨1, 3, extendPacket2 0x9120912000002b1⟩,
      ⟨1, 5, extendPacket2 0x9120912000004b0⟩,
      ⟨2, 3, extendPacket2 0xf100000⟩,
      ⟨2, 4, extendPacket2 0x11230000⟩,
      ⟨3, 4, extendPacket2 0xba30ba300000000⟩,
      ⟨3, 5, extendPacket2 0x1801180100000282⟩,
      ⟨4, 5, extendPacket2 0x921092118010000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1145
