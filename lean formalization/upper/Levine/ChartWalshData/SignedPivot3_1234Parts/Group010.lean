import Levine.ChartWalshData.SignedPivot3_1234Parts.Group009


namespace Levine.ChartWalshPrice.SignedPivot3_1234

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 1234 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 7 2 [0x4f004f00510042], 6, ![
    ⟨extendPacket0 0x19001900220011, extendPacket0 0x2a812a8167425501⟩,
    ⟨extendPacket0 0x2a002a00740034, extendPacket0 0x18c218c27f187908⟩,
    ⟨extendPacket0 0x3c003c00080008, extendPacket0 0x68806887f807f80⟩,
    ⟨extendPacket0 0x58005800110020, extendPacket0 0x79c479c455010124⟩,
    ⟨extendPacket0 0x48004800500030, extendPacket0 0x7990799006440170⟩,
    ⟨extendPacket0 0x78007800700052, extendPacket0 0x78e078e007606022⟩], [
    ⟨16, [
      ⟨extendPacket0 0x19001900110005, extendPacket0 0x100010008000b, extendPacket0 0x2a802a805500002d⟩,
      ⟨extendPacket0 0x2a002a0019000d, extendPacket0 0x20002000c000f, extendPacket0 0x10c210c22a80002d⟩,
      ⟨extendPacket0 0x25002500060005, extendPacket0 0x500050013000b, extendPacket0 0x240924091e000000⟩,
      ⟨extendPacket0 0xf000f000e0005, extendPacket0 0x700070017000b, extendPacket0 0x4c804c860060000⟩,
      ⟨extendPacket0 0x90009000a0005, extendPacket0 0x1900190035000b, extendPacket0 0x285028501860000⟩,
      ⟨extendPacket0 0x6000600110005, extendPacket0 0x1e001e0008000b, extendPacket0 0x1806180600000000⟩], [
      ⟨0, 1, extendPacket0 0x2ab42ab47d620d94⟩,
      ⟨0, 2, extendPacket0 0x2035203543e80915⟩,
      ⟨0, 3, extendPacket0 0xae70ae766000000⟩,
      ⟨0, 4, extendPacket0 0xa810a8164c80000⟩,
      ⟨0, 5, extendPacket0 0x21470000⟩,
      ⟨1, 2, extendPacket0 0x1ebf1ebf0923051c⟩,
      ⟨1, 3, extendPacket0 0x311731171b040000⟩,
      ⟨1, 4, extendPacket0 0x112211221b040000⟩,
      ⟨1, 5, extendPacket0 0x21470000⟩,
      ⟨2, 3, extendPacket0 0x66006602ae0036⟩,
      ⟨2, 4, extendPacket0 0x1ab0000⟩,
      ⟨2, 5, extendPacket0 0x1cd0000⟩,
      ⟨4, 5, extendPacket0 0x1cd0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xa000a00080001, extendPacket0 0x2a002a00040019, extendPacket0 0x924092466000055⟩,
      ⟨extendPacket0 0x5000500720009, extendPacket0 0x2d002d0011001d, extendPacket0 0x924092460060055⟩,
      ⟨extendPacket0 0xa000a00020001, extendPacket0 0x2a002a00310019, extendPacket0 0x6060000⟩], [
      ⟨0, 1, extendPacket0 0x2864286403052802⟩,
      ⟨0, 2, extendPacket0 0x66000915⟩,
      ⟨0, 3, extendPacket0 0x11401140000052a⟩,
      ⟨0, 4, extendPacket0 0x64c80000⟩,
      ⟨0, 5, extendPacket0 0x660066274620bc⟩,
      ⟨1, 2, extendPacket0 0x851085100000000⟩,
      ⟨1, 3, extendPacket0 0x114011400000000⟩,
      ⟨1, 4, extendPacket0 0x3630000⟩,
      ⟨1, 5, extendPacket0 0x2035203521470000⟩,
      ⟨2, 3, extendPacket0 0x11401140000051c⟩,
      ⟨2, 4, extendPacket0 0x50⟩,
      ⟨2, 5, extendPacket0 0x66006600000000⟩,
      ⟨4, 5, extendPacket0 0x1cd0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x72007200220011, extendPacket0 0xa000a00010001, extendPacket0 0x6006600642425500⟩,
      ⟨extendPacket0 0x51005100240025, extendPacket0 0x11001100120003, extendPacket0 0x1111111148482409⟩,
      ⟨extendPacket0 0x62006200580008, extendPacket0 0x12001200140004, extendPacket0 0x2112211219806180⟩,
      ⟨extendPacket0 0x470047007a002d, extendPacket0 0x17001700150007, extendPacket0 0x4803480306061089⟩,
      ⟨extendPacket0 0x3a003a002c0011, extendPacket0 0x1a001a00160001, extendPacket0 0x1806180604c80000⟩,
      ⟨extendPacket0 0x72007200410011, extendPacket0 0xa000a00180001, extendPacket0 0x11440000⟩], [
      ⟨0, 1, extendPacket0 0x10ef10ef4e643482⟩,
      ⟨0, 2, extendPacket0 0x83708370a26519f⟩,
      ⟨0, 3, extendPacket0 0x6850685000000000⟩,
      ⟨0, 4, extendPacket0 0x219e219e41460000⟩,
      ⟨1, 2, extendPacket0 0x66006619aa208a⟩,
      ⟨1, 3, extendPacket0 0x1089108911220000⟩,
      ⟨1, 4, extendPacket0 0x172017203630000⟩,
      ⟨2, 3, extendPacket0 0x4052405200000000⟩,
      ⟨2, 4, extendPacket0 0x660000⟩,
      ⟨3, 4, extendPacket0 0x40ed40ed00660000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x30003002a0072, extendPacket0 0x33003300050028, extendPacket0 0x1212121210c26006⟩,
      ⟨extendPacket0 0xc000c000c0046, extendPacket0 0x3400340026002a, extendPacket0 0x198019802d01806⟩,
      ⟨extendPacket0 0x16001600740035, extendPacket0 0x600060002001b, extendPacket0 0xa0a0a0a78002805⟩,
      ⟨extendPacket0 0x5800580065003d, extendPacket0 0x80008000a001f, extendPacket0 0x1980198022115005⟩,
      ⟨extendPacket0 0x30003003b0072, extendPacket0 0x330033000d0028, extendPacket0 0x48030000⟩], [
      ⟨0, 1, extendPacket0 0x1a6e1a6e59214116⟩,
      ⟨0, 2, extendPacket0 0x2b602b643e85917⟩,
      ⟨0, 3, extendPacket0 0x888088862af1408⟩,
      ⟨0, 4, extendPacket0 0x2b602b600005002⟩,
      ⟨0, 5, extendPacket0 0x2d002d002c87088⟩,
      ⟨1, 2, extendPacket0 0xa3e0a3e19b20000⟩,
      ⟨1, 3, extendPacket0 0x31a831a80b951114⟩,
      ⟨1, 4, extendPacket0 0x11fb11fb00002802⟩,
      ⟨1, 5, extendPacket0 0x3003300301d52802⟩,
      ⟨2, 3, extendPacket0 0x17201720305051c⟩,
      ⟨2, 4, extendPacket0 0xbf00bf00000000⟩,
      ⟨2, 5, extendPacket0 0xd900d901cd0000⟩,
      ⟨3, 4, extendPacket0 0x1ab01ab00000000⟩,
      ⟨4, 5, extendPacket0 0x1cd01cd00000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x33003300700004, extendPacket0 0x3000300200012, extendPacket0 0x3003300306607800⟩,
      ⟨extendPacket0 0x4e004e00630031, extendPacket0 0xe000e00190009, extendPacket0 0x208a208a30035005⟩,
      ⟨extendPacket0 0x57005700170039, extendPacket0 0xf000f001b000d, extendPacket0 0x909090942092805⟩,
      ⟨extendPacket0 0x48004800260004, extendPacket0 0x10001000230012, extendPacket0 0x19801980140a0000⟩,
      ⟨extendPacket0 0x33003300780004, extendPacket0 0x3000300240012, extendPacket0 0x60600000⟩], [
      ⟨0, 1, extendPacket0 0x18be18be55065002⟩,
      ⟨0, 2, extendPacket0 0x28bd28bd60010915⟩,
      ⟨0, 3, extendPacket0 0x29a929a972265528⟩,
      ⟨0, 4, extendPacket0 0x888088861aa5002⟩,
      ⟨0, 5, extendPacket0 0x438e20bc⟩,
      ⟨1, 2, extendPacket0 0x66006600002802⟩,
      ⟨1, 3, extendPacket0 0x1ab01ab10892802⟩,
      ⟨1, 4, extendPacket0 0x1089108913ea2802⟩,
      ⟨1, 5, extendPacket0 0x31ce0000⟩,
      ⟨2, 3, extendPacket0 0x17201720000051c⟩,
      ⟨2, 5, extendPacket0 0x660000⟩,
      ⟨3, 4, extendPacket0 0x1ab01ab00000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x6b006b00560028, extendPacket0 0xb000b0003000c, extendPacket0 0x4b004b0018184c80⟩,
      ⟨extendPacket0 0x640064006b0021, extendPacket0 0xc000c001d0011, extendPacket0 0x4b004b0048034411⟩,
      ⟨extendPacket0 0x6b006b001f0029, extendPacket0 0xb000b001f0015, extendPacket0 0x10890891⟩,
      ⟨extendPacket0 0x6b006b002e0028, extendPacket0 0xb000b0027000c, extendPacket0 0x40920000⟩], [
      ⟨0, 1, extendPacket0 0x888088859472802⟩,
      ⟨0, 2, extendPacket0 0x2b602b609454597⟩,
      ⟨0, 3, extendPacket0 0x4120412050024120⟩,
      ⟨0, 4, extendPacket0 0x408b440a⟩,
      ⟨0, 5, extendPacket0 0x408b20bc⟩,
      ⟨1, 2, extendPacket0 0xa810a8118190000⟩,
      ⟨1, 3, extendPacket0 0x412041201aaf0923⟩,
      ⟨1, 4, extendPacket0 0x19aa0923⟩,
      ⟨1, 5, extendPacket0 0x1d50000⟩,
      ⟨2, 3, extendPacket0 0x4120412002ae0481⟩,
      ⟨2, 4, extendPacket0 0x1ab019d⟩,
      ⟨2, 5, extendPacket0 0x1cd0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x41004100040015, extendPacket0 0x9000900220013, extendPacket0 0x4141414178000909⟩,
      ⟨extendPacket0 0x7b007b0033001d, extendPacket0 0x13001300090017, extendPacket0 0x4141414130031089⟩,
      ⟨extendPacket0 0x41004100470018, extendPacket0 0x90009000b001c, extendPacket0 0x48031980⟩], [
      ⟨0, 1, extendPacket0 0x2035203528023916⟩,
      ⟨0, 2, extendPacket0 0x19d⟩,
      ⟨0, 3, extendPacket0 0x1ab01ab7088052a⟩,
      ⟨0, 4, extendPacket0 0x1ab01ab00000000⟩,
      ⟨0, 5, extendPacket0 0x600120bc⟩,
      ⟨1, 2, extendPacket0 0x888⟩,
      ⟨1, 3, extendPacket0 0x60d860d818011801⟩,
      ⟨1, 4, extendPacket0 0x1cd01cd00000000⟩,
      ⟨1, 5, extendPacket0 0x18010000⟩,
      ⟨2, 3, extendPacket0 0x481⟩,
      ⟨3, 4, extendPacket0 0x4120412000000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x7d007d005e0034, extendPacket0 0xd000d00070002, extendPacket0 0x5500550001987800⟩,
      ⟨extendPacket0 0x740074006d0043, extendPacket0 0x140014000e0021, extendPacket0 0x5500550011113003⟩,
      ⟨extendPacket0 0x7d007d004f0077, extendPacket0 0xd000d000f0023, extendPacket0 0x10894803⟩], [
      ⟨0, 1, extendPacket0 0x1280128010911801⟩,
      ⟨0, 2, extendPacket0 0xc800c8000000000⟩,
      ⟨0, 3, extendPacket0 0x4120412003050000⟩,
      ⟨0, 5, extendPacket0 0x7088⟩,
      ⟨1, 2, extendPacket0 0xa810a8100000000⟩,
      ⟨1, 3, extendPacket0 0x1089108900180000⟩,
      ⟨1, 4, extendPacket0 0x1089108900000000⟩,
      ⟨1, 5, extendPacket0 0x2802⟩,
      ⟨2, 3, extendPacket0 0x5a305a302ae0000⟩,
      ⟨2, 4, extendPacket0 0x5a305a300000000⟩,
      ⟨3, 4, extendPacket0 0x4120412000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1234
