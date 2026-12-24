import Levine.ChartWalshData.SignedPivot4_1284Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_1284

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 1284 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1284 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1284


namespace Levine.ChartWalshPrice.SignedPivot4_1284

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 1284 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1284


namespace Levine.ChartWalshPrice.SignedPivot4_1284

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1284


namespace Levine.ChartWalshPrice.SignedPivot4_1284

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 8 1 [0x92009c], 7, ![
    ⟨extendPacket3 0xf100f1, extendPacket3 0x10011001⟩,
    ⟨extendPacket3 0x640092, extendPacket3 0x7e082542⟩,
    ⟨extendPacket3 0x800a4, extendPacket3 0x7f803b08⟩,
    ⟨extendPacket3 0x5200d0, extendPacket3 0x60424504⟩,
    ⟨extendPacket3 0x200020, extendPacket3 0x500050⟩,
    ⟨extendPacket3 0x400040, extendPacket3 0x6200620⟩,
    ⟨extendPacket3 0xd000c8, extendPacket3 0x45043a80⟩], [
    ⟨16, [
      ⟨extendPacket3 0x800f2, extendPacket3 0x40032, extendPacket3 0x7f802222⟩,
      ⟨extendPacket3 0x4c0003, extendPacket3 0x160033, extendPacket3 0x1980033⟩,
      ⟨extendPacket3 0x1600c8, extendPacket3 0x1a0040, extendPacket3 0x12122a80⟩,
      ⟨extendPacket3 0x2400fe, extendPacket3 0x220046, extendPacket3 0x2828208a⟩,
      ⟨extendPacket3 0x12000f, extendPacket3 0x280047, extendPacket3 0x4242004b⟩,
      ⟨extendPacket3 0x600019, extendPacket3 0x300051, extendPacket3 0x6602850⟩], [
      ⟨0, 1, extendPacket3 0x2184⟩,
      ⟨0, 2, extendPacket3 0x190f⟩,
      ⟨0, 4, extendPacket3 0x1089⟩,
      ⟨0, 5, extendPacket3 0x1221⟩,
      ⟨0, 6, extendPacket3 0x1221⟩,
      ⟨1, 2, extendPacket3 0x5e8b0474⟩,
      ⟨1, 3, extendPacket3 0x30030000⟩,
      ⟨1, 4, extendPacket3 0x168d015c⟩,
      ⟨1, 5, extendPacket3 0x4caa20d8⟩,
      ⟨1, 6, extendPacket3 0x618003f4⟩,
      ⟨2, 3, extendPacket3 0x215c0000⟩,
      ⟨2, 4, extendPacket3 0x1d61ba7⟩,
      ⟨2, 5, extendPacket3 0x1607⟩,
      ⟨2, 6, extendPacket3 0x33a5⟩,
      ⟨3, 4, extendPacket3 0x520000⟩,
      ⟨3, 5, extendPacket3 0x208a0000⟩,
      ⟨3, 6, extendPacket3 0x61800000⟩,
      ⟨4, 5, extendPacket3 0x2a80052⟩,
      ⟨4, 6, extendPacket3 0x52⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xf90022, extendPacket3 0x5003a, extendPacket3 0x4b002424⟩,
      ⟨extendPacket3 0x280039, extendPacket3 0x140041, extendPacket3 0x19802a80⟩,
      ⟨extendPacket3 0x1e0018, extendPacket3 0x1e0048, extendPacket3 0x40921e00⟩,
      ⟨extendPacket3 0x2c000e, extendPacket3 0x26005e, extendPacket3 0x2a8001e⟩,
      ⟨extendPacket3 0x1a001a, extendPacket3 0x2c0062, extendPacket3 0x10c210c2⟩,
      ⟨extendPacket3 0x4000c, extendPacket3 0x320074, extendPacket3 0x780078⟩], [
      ⟨0, 1, extendPacket3 0x48062184⟩,
      ⟨0, 2, extendPacket3 0x32c0986⟩,
      ⟨0, 6, extendPacket3 0x2a8⟩,
      ⟨1, 2, extendPacket3 0x32c36df⟩,
      ⟨1, 3, extendPacket3 0x12730052⟩,
      ⟨1, 4, extendPacket3 0x588f24fe⟩,
      ⟨1, 5, extendPacket3 0x180124fe⟩,
      ⟨1, 6, extendPacket3 0x61800780⟩,
      ⟨2, 3, extendPacket3 0x32c3cad⟩,
      ⟨2, 4, extendPacket3 0x37e0000⟩,
      ⟨2, 5, extendPacket3 0xa20132f⟩,
      ⟨2, 6, extendPacket3 0x2222⟩,
      ⟨3, 4, extendPacket3 0x520052⟩,
      ⟨3, 5, extendPacket3 0x5203a6⟩,
      ⟨3, 6, extendPacket3 0x6180010e⟩,
      ⟨4, 5, extendPacket3 0x2fa0052⟩,
      ⟨5, 6, extendPacket3 0x2a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xc0021, extendPacket3 0x360009, extendPacket3 0x7805500⟩,
      ⟨extendPacket3 0x210017, extendPacket3 0x41000f, extendPacket3 0x5054209⟩,
      ⟨extendPacket3 0x290016, extendPacket3 0x450016, extendPacket3 0x285140a⟩,
      ⟨extendPacket3 0x170023, extendPacket3 0x4b0023, extendPacket3 0x4b0303⟩,
      ⟨extendPacket3 0x1f0021, extendPacket3 0x4f0009, extendPacket3 0x4b0000⟩], [
      ⟨0, 1, extendPacket3 0x6040426⟩,
      ⟨0, 2, extendPacket3 0x1841089⟩,
      ⟨0, 3, extendPacket3 0x1089⟩,
      ⟨0, 5, extendPacket3 0x1089⟩,
      ⟨1, 2, extendPacket3 0x4ac1187⟩,
      ⟨1, 3, extendPacket3 0x64a8⟩,
      ⟨1, 4, extendPacket3 0x6040426⟩,
      ⟨1, 5, extendPacket3 0x604010e⟩,
      ⟨1, 6, extendPacket3 0x7800000⟩,
      ⟨2, 3, extendPacket3 0x526328⟩,
      ⟨2, 4, extendPacket3 0x1841089⟩,
      ⟨2, 5, extendPacket3 0x1841607⟩,
      ⟨2, 6, extendPacket3 0x1840000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xf50042, extendPacket3 0x33000a, extendPacket3 0x60186006⟩,
      ⟨extendPacket3 0xfd00f0, extendPacket3 0x370018, extendPacket3 0x1984444⟩,
      ⟨extendPacket3 0xf00002, extendPacket3 0x50002a, extendPacket3 0x41142222⟩,
      ⟨extendPacket3 0xf80060, extendPacket3 0x540030, extendPacket3 0x20940660⟩], [
      ⟨0, 1, extendPacket3 0x60040000⟩,
      ⟨0, 2, extendPacket3 0x1840000⟩,
      ⟨1, 2, extendPacket3 0x208a0780⟩,
      ⟨1, 3, extendPacket3 0x65f4⟩,
      ⟨1, 5, extendPacket3 0x600424fe⟩,
      ⟨1, 6, extendPacket3 0x61800000⟩,
      ⟨2, 3, extendPacket3 0x25a2⟩,
      ⟨2, 5, extendPacket3 0x1840000⟩,
      ⟨2, 6, extendPacket3 0x1840000⟩,
      ⟨3, 4, extendPacket3 0x4004⟩,
      ⟨3, 5, extendPacket3 0x2a8⟩,
      ⟨4, 5, extendPacket3 0x2a8⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x10001, extendPacket3 0x510019, extendPacket3 0x11444114⟩,
      ⟨extendPacket3 0x90015, extendPacket3 0x550025, extendPacket3 0x22440528⟩,
      ⟨extendPacket3 0x1300f3, extendPacket3 0x79002b, extendPacket3 0x33002424⟩,
      ⟨extendPacket3 0x10014, extendPacket3 0x51003c, extendPacket3 0x6018⟩], [
      ⟨0, 1, extendPacket3 0x20d8⟩,
      ⟨0, 2, extendPacket3 0x10e⟩,
      ⟨0, 3, extendPacket3 0x410a⟩,
      ⟨0, 4, extendPacket3 0x52⟩,
      ⟨1, 2, extendPacket3 0x6042270⟩,
      ⟨1, 3, extendPacket3 0x122124ac⟩,
      ⟨1, 4, extendPacket3 0x2184⟩,
      ⟨1, 5, extendPacket3 0x360703f4⟩,
      ⟨2, 3, extendPacket3 0x215c6328⟩,
      ⟨2, 4, extendPacket3 0x15c⟩,
      ⟨2, 5, extendPacket3 0x426⟩,
      ⟨2, 6, extendPacket3 0x6040000⟩,
      ⟨3, 4, extendPacket3 0x10e⟩,
      ⟨3, 5, extendPacket3 0x42ac⟩,
      ⟨4, 5, extendPacket3 0x52⟩,
      ⟨5, 6, extendPacket3 0x7800000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xf4002e, extendPacket3 0x62004e, extendPacket3 0xc0c0186⟩,
      ⟨extendPacket3 0xfc00ff, extendPacket3 0x66005f, extendPacket3 0x408c001e⟩,
      ⟨extendPacket3 0x1b002c, extendPacket3 0x7d0064, extendPacket3 0x4c800528⟩,
      ⟨extendPacket3 0xf4001b, extendPacket3 0x62007b, extendPacket3 0x4b0⟩], [
      ⟨0, 1, extendPacket3 0x4e020426⟩,
      ⟨0, 2, extendPacket3 0x2a8010e⟩,
      ⟨0, 3, extendPacket3 0x10e⟩,
      ⟨0, 5, extendPacket3 0x2a8⟩,
      ⟨0, 6, extendPacket3 0x2a8⟩,
      ⟨1, 2, extendPacket3 0x88806dc⟩,
      ⟨1, 3, extendPacket3 0xc240528⟩,
      ⟨1, 4, extendPacket3 0x4e020426⟩,
      ⟨1, 5, extendPacket3 0x3f4⟩,
      ⟨1, 6, extendPacket3 0x66000528⟩,
      ⟨2, 3, extendPacket3 0x18402a8⟩,
      ⟨2, 4, extendPacket3 0x2a8015c⟩,
      ⟨2, 5, extendPacket3 0x2a8⟩,
      ⟨2, 6, extendPacket3 0x60403a6⟩,
      ⟨3, 4, extendPacket3 0x10e⟩,
      ⟨3, 5, extendPacket3 0x2a8⟩,
      ⟨3, 6, extendPacket3 0x61800000⟩,
      ⟨4, 5, extendPacket3 0x2fa⟩,
      ⟨4, 6, extendPacket3 0x2a8⟩,
      ⟨5, 6, extendPacket3 0x68e⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x5004c, extendPacket3 0x630054, extendPacket3 0xc210198⟩,
      ⟨extendPacket3 0xd002f, extendPacket3 0x670057, extendPacket3 0x1221208a⟩,
      ⟨extendPacket3 0x6400fd, extendPacket3 0x20075, extendPacket3 0x1e000618⟩,
      ⟨extendPacket3 0x500a4, extendPacket3 0x630004, extendPacket3 0x3300⟩,
      ⟨extendPacket3 0x50036, extendPacket3 0x630006, extendPacket3 0x140a⟩], [
      ⟨0, 1, extendPacket3 0xc2424fe⟩,
      ⟨0, 2, extendPacket3 0x12210000⟩,
      ⟨0, 4, extendPacket3 0x52⟩,
      ⟨0, 6, extendPacket3 0x2a8⟩,
      ⟨1, 2, extendPacket3 0x3425⟩,
      ⟨1, 4, extendPacket3 0x25a2⟩,
      ⟨1, 5, extendPacket3 0x180106dc⟩,
      ⟨1, 6, extendPacket3 0x1801068e⟩,
      ⟨2, 4, extendPacket3 0x2a8⟩,
      ⟨2, 5, extendPacket3 0x32c068e⟩,
      ⟨2, 6, extendPacket3 0x232c⟩,
      ⟨4, 5, extendPacket3 0x52⟩,
      ⟨5, 6, extendPacket3 0x7800000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x250062, extendPacket3 0x73001a, extendPacket3 0x24096006⟩,
      ⟨extendPacket3 0xa3000d, extendPacket3 0x9006d, extendPacket3 0x30035005⟩,
      ⟨extendPacket3 0x360092, extendPacket3 0xa0002, extendPacket3 0x140a2442⟩,
      ⟨extendPacket3 0x2500c7, extendPacket3 0x730007, extendPacket3 0xa41⟩,
      ⟨extendPacket3 0x250074, extendPacket3 0x73000c, extendPacket3 0x1e00⟩], [
      ⟨0, 1, extendPacket3 0x34af11d5⟩,
      ⟨0, 2, extendPacket3 0x986⟩,
      ⟨0, 3, extendPacket3 0x3003508d⟩,
      ⟨0, 4, extendPacket3 0x10890000⟩,
      ⟨0, 5, extendPacket3 0x10891089⟩,
      ⟨0, 6, extendPacket3 0x10891221⟩,
      ⟨1, 2, extendPacket3 0x1bf5⟩,
      ⟨1, 3, extendPacket3 0x34af65a6⟩,
      ⟨1, 4, extendPacket3 0x34af208a⟩,
      ⟨1, 5, extendPacket3 0x388b0000⟩,
      ⟨1, 6, extendPacket3 0x32ab0000⟩,
      ⟨2, 3, extendPacket3 0x5f85⟩,
      ⟨2, 5, extendPacket3 0x90c0000⟩,
      ⟨3, 4, extendPacket3 0x4004⟩,
      ⟨3, 5, extendPacket3 0x4004⟩,
      ⟨3, 6, extendPacket3 0x4004⟩,
      ⟨5, 6, extendPacket3 0x7800000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1284
