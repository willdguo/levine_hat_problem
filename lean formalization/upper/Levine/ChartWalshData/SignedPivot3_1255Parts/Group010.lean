import Levine.ChartWalshData.SignedPivot3_1255Parts.Group009


namespace Levine.ChartWalshPrice.SignedPivot3_1255

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 1255 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 7 1 [0x31002a], 6, ![
    ⟨extendPacket0 0x720011, extendPacket0 0x7f065501⟩,
    ⟨extendPacket0 0x34003c, extendPacket0 0x79080688⟩,
    ⟨extendPacket0 0x80022, extendPacket0 0x7f806742⟩,
    ⟨extendPacket0 0x110050, extendPacket0 0x55011844⟩,
    ⟨extendPacket0 0x400040, extendPacket0 0x18101810⟩,
    ⟨extendPacket0 0x700078, extendPacket0 0x196066e0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x8000f, extendPacket0 0x40007, extendPacket0 0x78001441⟩,
      ⟨extendPacket0 0x740001, extendPacket0 0x120019, extendPacket0 0x60181441⟩,
      ⟨extendPacket0 0x70000f, extendPacket0 0x200007, extendPacket0 0x18600000⟩,
      ⟨extendPacket0 0x4000f, extendPacket0 0x320007, extendPacket0 0x780000⟩], [
      ⟨0, 1, extendPacket0 0x60011717⟩,
      ⟨0, 2, extendPacket0 0x78000601⟩,
      ⟨0, 3, extendPacket0 0x11101d29⟩,
      ⟨0, 4, extendPacket0 0x78001d29⟩,
      ⟨0, 5, extendPacket0 0x35190000⟩,
      ⟨1, 2, extendPacket0 0x165⟩,
      ⟨1, 5, extendPacket0 0x20ea0000⟩,
      ⟨2, 3, extendPacket0 0x1170⟩,
      ⟨2, 4, extendPacket0 0x165⟩,
      ⟨3, 4, extendPacket0 0x19aa0000⟩,
      ⟨3, 5, extendPacket0 0xd920000⟩,
      ⟨4, 5, extendPacket0 0x9710000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x6000e, extendPacket0 0x13001e, extendPacket0 0x1e210c⟩,
      ⟨extendPacket0 0x20005, extendPacket0 0x21002b, extendPacket0 0x66210c⟩,
      ⟨extendPacket0 0xc000e, extendPacket0 0x36001e, extendPacket0 0x780000⟩], [
      ⟨0, 1, extendPacket0 0x32f022a⟩,
      ⟨0, 2, extendPacket0 0x9112720⟩,
      ⟨0, 3, extendPacket0 0x1110054e⟩,
      ⟨0, 4, extendPacket0 0x11160528⟩,
      ⟨0, 5, extendPacket0 0x2d7e054e⟩,
      ⟨1, 2, extendPacket0 0x329044d⟩,
      ⟨1, 3, extendPacket0 0x483⟩,
      ⟨1, 4, extendPacket0 0x42b⟩,
      ⟨1, 5, extendPacket0 0x20ea044d⟩,
      ⟨2, 3, extendPacket0 0x165⟩,
      ⟨2, 4, extendPacket0 0x9112044⟩,
      ⟨2, 5, extendPacket0 0x602044⟩,
      ⟨3, 4, extendPacket0 0x19aa0066⟩,
      ⟨3, 5, extendPacket0 0xd9200ce⟩,
      ⟨4, 5, extendPacket0 0x9710000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x110011, extendPacket0 0x80001, extendPacket0 0x55005500⟩,
      ⟨extendPacket0 0x190022, extendPacket0 0xc0004, extendPacket0 0x2a806600⟩,
      ⟨extendPacket0 0xa0033, extendPacket0 0x250005, extendPacket0 0x19803003⟩,
      ⟨extendPacket0 0x72001e, extendPacket0 0x10006, extendPacket0 0x4b006180⟩,
      ⟨extendPacket0 0x630072, extendPacket0 0x9000c, extendPacket0 0x28054b00⟩,
      ⟨extendPacket0 0x6b0063, extendPacket0 0xd000d, extendPacket0 0x5052805⟩,
      ⟨extendPacket0 0x11004e, extendPacket0 0x8000e, extendPacket0 0x186⟩], [
      ⟨0, 1, extendPacket0 0x4120⟩,
      ⟨0, 2, extendPacket0 0x379d551e⟩,
      ⟨0, 3, extendPacket0 0x5a084837⟩,
      ⟨0, 5, extendPacket0 0x1e000000⟩,
      ⟨1, 2, extendPacket0 0x2147⟩,
      ⟨1, 3, extendPacket0 0x2e4⟩,
      ⟨2, 3, extendPacket0 0x1ab2022⟩,
      ⟨2, 5, extendPacket0 0x2820000⟩,
      ⟨3, 5, extendPacket0 0xd920000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x46000a, extendPacket0 0x3002c, extendPacket0 0x60610c2⟩,
      ⟨extendPacket0 0x250004, extendPacket0 0xa0032, extendPacket0 0x24090078⟩,
      ⟨extendPacket0 0xe000b, extendPacket0 0x170035, extendPacket0 0x60060033⟩,
      ⟨extendPacket0 0x57002d, extendPacket0 0xb0003, extendPacket0 0x42091089⟩], [
      ⟨0, 1, extendPacket0 0x52810bd⟩,
      ⟨0, 2, extendPacket0 0x60071073⟩,
      ⟨0, 3, extendPacket0 0x6f111c2a⟩,
      ⟨0, 4, extendPacket0 0x60070c3f⟩,
      ⟨0, 5, extendPacket0 0x1073⟩,
      ⟨1, 3, extendPacket0 0xd920cf1⟩,
      ⟨1, 4, extendPacket0 0xc3f⟩,
      ⟨1, 5, extendPacket0 0xa8⟩,
      ⟨2, 3, extendPacket0 0x872⟩,
      ⟨2, 4, extendPacket0 0x872⟩,
      ⟨2, 5, extendPacket0 0xa8⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x34005f, extendPacket0 0x2000f, extendPacket0 0x78002409⟩,
      ⟨extendPacket0 0x7c0062, extendPacket0 0x160014, extendPacket0 0x1e006600⟩,
      ⟨extendPacket0 0x510073, extendPacket0 0x180015, extendPacket0 0x44112211⟩,
      ⟨extendPacket0 0x23005e, extendPacket0 0x190016, extendPacket0 0x22116018⟩], [
      ⟨0, 1, extendPacket0 0x6600450b⟩,
      ⟨0, 2, extendPacket0 0x1e00024c⟩,
      ⟨0, 3, extendPacket0 0x7e010971⟩,
      ⟨0, 4, extendPacket0 0x69100917⟩,
      ⟨1, 2, extendPacket0 0x165⟩,
      ⟨1, 3, extendPacket0 0xc59⟩,
      ⟨1, 4, extendPacket0 0xc3f⟩,
      ⟨2, 3, extendPacket0 0x2121⟩,
      ⟨2, 4, extendPacket0 0x2121⟩,
      ⟨3, 4, extendPacket0 0x19aa0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x440041, extendPacket0 0x220009, extendPacket0 0x60600505⟩,
      ⟨extendPacket0 0x65006c, extendPacket0 0x1a000a, extendPacket0 0x24090c0c⟩,
      ⟨extendPacket0 0x6d007d, extendPacket0 0x1e000b, extendPacket0 0x42090909⟩,
      ⟨extendPacket0 0x780041, extendPacket0 0x240009, extendPacket0 0x6600000⟩], [
      ⟨0, 1, extendPacket0 0x42b⟩,
      ⟨0, 2, extendPacket0 0x44080000⟩,
      ⟨0, 3, extendPacket0 0x6c380814⟩,
      ⟨0, 4, extendPacket0 0x66000000⟩,
      ⟨0, 5, extendPacket0 0x66000000⟩,
      ⟨1, 2, extendPacket0 0x3290165⟩,
      ⟨1, 3, extendPacket0 0xd920066⟩,
      ⟨1, 5, extendPacket0 0x600000⟩,
      ⟨2, 3, extendPacket0 0x3290000⟩,
      ⟨2, 5, extendPacket0 0x600000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x2d0051, extendPacket0 0xe0011, extendPacket0 0x42094411⟩,
      ⟨extendPacket0 0x5f007c, extendPacket0 0xf0012, extendPacket0 0x24090618⟩,
      ⟨extendPacket0 0x48006d, extendPacket0 0x140013, extendPacket0 0x66004209⟩], [
      ⟨0, 1, extendPacket0 0x6328450b⟩,
      ⟨0, 2, extendPacket0 0x24c⟩,
      ⟨0, 3, extendPacket0 0x6f110872⟩,
      ⟨0, 4, extendPacket0 0x66000814⟩,
      ⟨1, 2, extendPacket0 0x165⟩,
      ⟨1, 3, extendPacket0 0xd920872⟩,
      ⟨1, 4, extendPacket0 0x814⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x4e003d, extendPacket0 0x7001b, extendPacket0 0x410a5005⟩,
      ⟨extendPacket0 0x170032, extendPacket0 0x1b001c, extendPacket0 0x9096006⟩,
      ⟨extendPacket0 0x2b0023, extendPacket0 0x1d001d, extendPacket0 0x48033003⟩], [
      ⟨0, 1, extendPacket0 0x4ab35135⟩,
      ⟨0, 2, extendPacket0 0x9116067⟩,
      ⟨0, 3, extendPacket0 0x43a20066⟩,
      ⟨0, 4, extendPacket0 0x408b0000⟩,
      ⟨1, 2, extendPacket0 0x3290165⟩,
      ⟨1, 3, extendPacket0 0x1ab0066⟩,
      ⟨1, 4, extendPacket0 0x1ab0000⟩,
      ⟨2, 3, extendPacket0 0x3291015⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1255
