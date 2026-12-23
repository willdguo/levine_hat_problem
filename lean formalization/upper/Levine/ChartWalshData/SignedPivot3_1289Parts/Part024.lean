import Levine.ChartWalshData.SignedPivot3_1289Parts.Part023

namespace Levine.ChartWalshPrice.SignedPivot3_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 7 2 [0x21002100120042], 6, ![
    ⟨extendPacket2 0x52005200210011, extendPacket2 0x4832483254715501⟩,
    ⟨extendPacket2 0x4000400040034, extendPacket2 0x7878787878787908⟩,
    ⟨extendPacket2 0x48004800480008, extendPacket2 0x5180518051807f80⟩,
    ⟨extendPacket2 0x10001000520020, extendPacket2 0x54005448320124⟩,
    ⟨extendPacket2 0x21002100200030, extendPacket2 0x5471547101240170⟩,
    ⟨extendPacket2 0x40004000400062, extendPacket2 0x2e002e002e004942⟩], [
    ⟨16, [
      ⟨extendPacket2 0x52005200040005, extendPacket2 0x100010002000b, extendPacket2 0x483048302828002d⟩,
      ⟨extendPacket2 0x5600560025000d, extendPacket2 0x300030003000f, extendPacket2 0x304830482409002d⟩,
      ⟨extendPacket2 0x8000800010005, extendPacket2 0x2400240011000b, extendPacket2 0x7f807f8005050000⟩,
      ⟨extendPacket2 0xc000c00680005, extendPacket2 0x2600260014000b, extendPacket2 0x198019810a40000⟩,
      ⟨extendPacket2 0x2000200080005, extendPacket2 0x2900290024000b, extendPacket2 0x660066019800000⟩], [
      ⟨0, 1, extendPacket2 0x72587258282d0d94⟩,
      ⟨0, 2, extendPacket2 0xa150a1541200915⟩,
      ⟨0, 3, extendPacket2 0x7900795a080000⟩,
      ⟨0, 4, extendPacket2 0xc140c1416a70000⟩,
      ⟨0, 5, extendPacket2 0x4ab54ab510920000⟩,
      ⟨1, 2, extendPacket2 0x738a738a0a11051e⟩,
      ⟨1, 3, extendPacket2 0x52005200000000⟩,
      ⟨1, 4, extendPacket2 0xc140c1400000000⟩,
      ⟨1, 5, extendPacket2 0x34cd34cd0c100000⟩,
      ⟨2, 3, extendPacket2 0x50190034⟩,
      ⟨2, 4, extendPacket2 0x1840000⟩,
      ⟨2, 5, extendPacket2 0x601060101840000⟩,
      ⟨3, 5, extendPacket2 0x601060100000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x4000400050001, extendPacket2 0x2000200130019, extendPacket2 0x78007805280055⟩,
      ⟨extendPacket2 0xa000a000c0009, extendPacket2 0xd000d0026001d, extendPacket2 0x66006605280055⟩,
      ⟨extendPacket2 0xe000e00050001, extendPacket2 0xf000f00130019, extendPacket2 0x1e001e00000000⟩], [
      ⟨0, 1, extendPacket2 0x2b002b0a0a0000⟩,
      ⟨0, 2, extendPacket2 0x340034061a0915⟩,
      ⟨0, 3, extendPacket2 0x7900790000052a⟩,
      ⟨0, 4, extendPacket2 0x17380066⟩,
      ⟨0, 5, extendPacket2 0x1cb608d8⟩,
      ⟨1, 2, extendPacket2 0x4d004d001b0000⟩,
      ⟨1, 3, extendPacket2 0x4d004d00000000⟩,
      ⟨1, 4, extendPacket2 0x1b0000⟩,
      ⟨1, 5, extendPacket2 0x1b0000⟩,
      ⟨2, 3, extendPacket2 0x51e⟩,
      ⟨2, 4, extendPacket2 0x11220052⟩,
      ⟨2, 5, extendPacket2 0x110d0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x58005800520034, extendPacket2 0xc000c00080002, extendPacket2 0x4114411448307800⟩,
      ⟨extendPacket2 0x5c005c00560014, extendPacket2 0xe000e000a000a, extendPacket2 0x924092430482828⟩,
      ⟨extendPacket2 0x77007700090028, extendPacket2 0x1300130035000c, extendPacket2 0x33003328054c80⟩,
      ⟨extendPacket2 0x3b003b000d001c, extendPacket2 0x1500150037000e, extendPacket2 0x48034803002d0528⟩,
      ⟨extendPacket2 0x58005800210015, extendPacket2 0xc000c00010013, extendPacket2 0x44110909⟩,
      ⟨extendPacket2 0x5800580069001d, extendPacket2 0xc000c00050017, extendPacket2 0x5501089⟩,
      ⟨extendPacket2 0x58005800770034, extendPacket2 0xc000c000b0002, extendPacket2 0x330000⟩,
      ⟨extendPacket2 0x580058001a0034, extendPacket2 0xc000c000c0002, extendPacket2 0x11220000⟩], [
      ⟨0, 1, extendPacket2 0x5a175a1732fc4114⟩,
      ⟨0, 2, extendPacket2 0x50365036175e519d⟩,
      ⟨0, 3, extendPacket2 0x4a814a815a27440a⟩,
      ⟨0, 4, extendPacket2 0x40a040a000001144⟩,
      ⟨0, 5, extendPacket2 0x3408d8⟩,
      ⟨1, 2, extendPacket2 0x4114411428190d94⟩,
      ⟨1, 3, extendPacket2 0x340034284b2123⟩,
      ⟨1, 4, extendPacket2 0xa150a15282d0921⟩,
      ⟨1, 5, extendPacket2 0x28190000⟩,
      ⟨2, 3, extendPacket2 0x11160481⟩,
      ⟨2, 4, extendPacket2 0x1f001f000001ab⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x21002100490019, extendPacket2 0x10001000150005, extendPacket2 0x4411441100552a80⟩,
      ⟨extendPacket2 0x6d006d006c0062, extendPacket2 0x16001600160020, extendPacket2 0x7800780008c40942⟩,
      ⟨extendPacket2 0x3f003f00720056, extendPacket2 0x17001700180022, extendPacket2 0x3003300341143048⟩,
      ⟨extendPacket2 0x63006300760018, extendPacket2 0x190019001a001c, extendPacket2 0xc120c1211220780⟩,
      ⟨extendPacket2 0x210021003a0073, extendPacket2 0x100010001c0021, extendPacket2 0x18061441⟩,
      ⟨extendPacket2 0x210021001b0047, extendPacket2 0x100010001d0023, extendPacket2 0x40a1004b⟩], [
      ⟨0, 1, extendPacket2 0x6896689610c0388b⟩,
      ⟨0, 2, extendPacket2 0x5a175a171092079e⟩,
      ⟨0, 3, extendPacket2 0xa730a7340d9052a⟩,
      ⟨0, 4, extendPacket2 0xc590c590034052a⟩,
      ⟨0, 5, extendPacket2 0x51e⟩,
      ⟨1, 2, extendPacket2 0x1842802⟩,
      ⟨1, 3, extendPacket2 0xa430000⟩,
      ⟨1, 4, extendPacket2 0xa150a1500340000⟩,
      ⟨1, 5, extendPacket2 0x2802⟩,
      ⟨2, 3, extendPacket2 0x408b0280⟩,
      ⟨2, 4, extendPacket2 0x1f001f002f0280⟩,
      ⟨3, 4, extendPacket2 0x62a062a00000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x250025003b0011, extendPacket2 0x120012000d0001, extendPacket2 0x2409240948035500⟩,
      ⟨extendPacket2 0x460046003f0025, extendPacket2 0xb000b000f0003, extendPacket2 0x1e001e30032409⟩,
      ⟨extendPacket2 0x35003500240008, extendPacket2 0x1a001a00120004, extendPacket2 0x2805280578006180⟩,
      ⟨extendPacket2 0x2b002b003b002d, extendPacket2 0x1d001d000d0007, extendPacket2 0xc120c1200001089⟩], [
      ⟨0, 1, extendPacket2 0xa0a0a0a62833480⟩,
      ⟨0, 2, extendPacket2 0xa0a0a0a5002519d⟩,
      ⟨0, 3, extendPacket2 0x3400345a080000⟩,
      ⟨0, 4, extendPacket2 0x61e061e50020000⟩,
      ⟨1, 2, extendPacket2 0x28022088⟩,
      ⟨1, 3, extendPacket2 0x2208220828020000⟩,
      ⟨1, 4, extendPacket2 0x61e061e28020000⟩,
      ⟨2, 4, extendPacket2 0x61e061e00000000⟩,
      ⟨3, 4, extendPacket2 0x635063500000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x60006004c000c, extendPacket2 0x2b002b00060016, extendPacket2 0x1e001e007804b0⟩,
      ⟨extendPacket2 0x4c004c00530052, extendPacket2 0x6000600190030, extendPacket2 0x78007800664830⟩,
      ⟨extendPacket2 0x42004200570021, extendPacket2 0x90009001b0011, extendPacket2 0x660066001e4411⟩,
      ⟨extendPacket2 0x60006004c0029, extendPacket2 0x2b002b00060015, extendPacket2 0x891⟩], [
      ⟨0, 1, extendPacket2 0x2b002b0a580000⟩,
      ⟨0, 2, extendPacket2 0x34003400660481⟩,
      ⟨0, 3, extendPacket2 0x7900790a6c052a⟩,
      ⟨0, 4, extendPacket2 0x520066⟩,
      ⟨0, 5, extendPacket2 0x1f001f000049cc⟩,
      ⟨1, 2, extendPacket2 0x4d004d001b0d94⟩,
      ⟨1, 3, extendPacket2 0x4d004d001b0000⟩,
      ⟨1, 4, extendPacket2 0x2f0034⟩,
      ⟨1, 5, extendPacket2 0x1f001f00000915⟩,
      ⟨2, 3, extendPacket2 0x52a⟩,
      ⟨3, 5, extendPacket2 0x1f001f00000000⟩,
      ⟨4, 5, extendPacket2 0x34⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x1a001a006d0004, extendPacket2 0x5000500070012, extendPacket2 0x8a208a261807800⟩,
      ⟨extendPacket2 0x1e001e001e0031, extendPacket2 0x70007000e0009, extendPacket2 0x208a208a61805005⟩,
      ⟨extendPacket2 0x140014006d0039, extendPacket2 0xa000a0007000d, extendPacket2 0x2828282800002805⟩], [
      ⟨0, 1, extendPacket2 0x782b782b28027800⟩,
      ⟨0, 2, extendPacket2 0x5a3c5a3c01840915⟩,
      ⟨0, 3, extendPacket2 0xa210a214ac85528⟩,
      ⟨0, 4, extendPacket2 0x5064⟩,
      ⟨0, 5, extendPacket2 0x8d8⟩,
      ⟨1, 2, extendPacket2 0x629c629c00002802⟩,
      ⟨1, 3, extendPacket2 0x2208220822412802⟩,
      ⟨1, 4, extendPacket2 0x2802⟩,
      ⟨2, 3, extendPacket2 0x184051e⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x730073001f0038, extendPacket2 0x110011001f0014, extendPacket2 0x1441144130037800⟩,
      ⟨extendPacket2 0x31003100330035, extendPacket2 0x1800180029001b, extendPacket2 0x5005500530032805⟩,
      ⟨extendPacket2 0x670067001f003d, extendPacket2 0x1b001b001f001f, extendPacket2 0x4444444400005005⟩], [
      ⟨0, 1, extendPacket2 0x5050505016937800⟩,
      ⟨0, 2, extendPacket2 0x50190915⟩,
      ⟨0, 3, extendPacket2 0x4d004d50505528⟩,
      ⟨0, 4, extendPacket2 0xa150a1510890066⟩,
      ⟨0, 5, extendPacket2 0x108908d8⟩,
      ⟨1, 2, extendPacket2 0x22132802⟩,
      ⟨1, 3, extendPacket2 0x10c410c400522802⟩,
      ⟨1, 4, extendPacket2 0xc140c1422130000⟩,
      ⟨1, 5, extendPacket2 0x24120000⟩,
      ⟨2, 3, extendPacket2 0x5002051e⟩,
      ⟨3, 4, extendPacket2 0x6010601001b0000⟩,
      ⟨3, 5, extendPacket2 0x1b0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1289
