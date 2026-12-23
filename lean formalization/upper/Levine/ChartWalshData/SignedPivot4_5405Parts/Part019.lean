import Levine.ChartWalshData.SignedPivot4_5405Parts.Part018

namespace Levine.ChartWalshPrice.SignedPivot4_5405

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0x27001b00960091], 7, ![
    ⟨extendPacket1 0x21005100d10022, extendPacket1 0x541171012f016722⟩,
    ⟨extendPacket1 0xa200bc00a200b4, extendPacket1 0x392258a839222728⟩,
    ⟨extendPacket1 0x88002a00080008, extendPacket1 0x218018a27f807f80⟩,
    ⟨extendPacket1 0x10006000600051, extendPacket1 0x14250425047101⟩,
    ⟨extendPacket1 0x3400f800340060, extendPacket1 0x7928049079282504⟩,
    ⟨extendPacket1 0x40004000400040, extendPacket1 0x2440244024402440⟩,
    ⟨extendPacket1 0x80008000f000f0, extendPacket1 0x5e005e007b107b10⟩], [
    ⟨16, [
      ⟨extendPacket1 0x210098001b0042, extendPacket1 0x10018000f0011, extendPacket1 0x4411209448034224⟩,
      ⟨extendPacket1 0x2a00e300e50013, extendPacket1 0x6001d00110019, extendPacket1 0x8a2003350280303⟩,
      ⟨extendPacket1 0x31000e00ed0011, extendPacket1 0x9001e00150028, extendPacket1 0x5005618009094141⟩,
      ⟨extendPacket1 0x98001100e20002, extendPacket1 0xc002100220031, extendPacket1 0x2094414111220066⟩,
      ⟨extendPacket1 0x15000a001b0042, extendPacket1 0x11002c000f0011, extendPacket1 0x2d00006600000000⟩,
      ⟨extendPacket1 0xe20098001b0042, extendPacket1 0x220018000f0011, extendPacket1 0x1122000000000000⟩], [
      ⟨0, 1, extendPacket1 0x2b6062d61b0f0000⟩,
      ⟨0, 2, extendPacket1 0x636300000000⟩,
      ⟨0, 3, extendPacket1 0x50176349029146c7⟩,
      ⟨0, 4, extendPacket1 0x1460429308b14758⟩,
      ⟨0, 5, extendPacket1 0x634900004477⟩,
      ⟨1, 2, extendPacket1 0x2aea000042230000⟩,
      ⟨1, 3, extendPacket1 0x21400751089b0000⟩,
      ⟨1, 4, extendPacket1 0x394106e410b00000⟩,
      ⟨1, 5, extendPacket1 0x13ab0000112f0000⟩,
      ⟨2, 3, extendPacket1 0x19f065442090000⟩,
      ⟨2, 4, extendPacket1 0x9a412d120b⟩,
      ⟨2, 5, extendPacket1 0x67e00000000⟩,
      ⟨3, 4, extendPacket1 0x10500001091⟩,
      ⟨3, 5, extendPacket1 0x204500000551⟩,
      ⟨4, 5, extendPacket1 0x4ce⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xb00ed00910008, extendPacket1 0x7000300210004, extendPacket1 0x4cb328280a414b00⟩,
      ⟨extendPacket1 0x5002a00ea00e5, extendPacket1 0x1900040026000a, extendPacket1 0x2d2d08a242424209⟩,
      ⟨extendPacket1 0xe001b000700ed, extendPacket1 0x1e000d0033000e, extendPacket1 0x1860483004b0909⟩,
      ⟨extendPacket1 0xec001500140008, extendPacket1 0x3c001300380004, extendPacket1 0x6018240948480000⟩], [
      ⟨0, 1, extendPacket1 0x268b0b9507cb0305⟩,
      ⟨0, 2, extendPacket1 0x19f012f0654532d⟩,
      ⟨0, 3, extendPacket1 0x445d120b0f505298⟩,
      ⟨0, 4, extendPacket1 0x445d334b089b0000⟩,
      ⟨0, 5, extendPacket1 0x421c000000000000⟩,
      ⟨1, 2, extendPacket1 0xa200a2041074829⟩,
      ⟨1, 3, extendPacket1 0xbbf157005700000⟩,
      ⟨1, 4, extendPacket1 0x49a3120b019f0000⟩,
      ⟨1, 5, extendPacket1 0x1a0000000000000⟩,
      ⟨2, 3, extendPacket1 0x19f077b4209090f⟩,
      ⟨2, 4, extendPacket1 0x18a000041070000⟩,
      ⟨2, 5, extendPacket1 0x27010000055a0000⟩,
      ⟨3, 4, extendPacket1 0x7cb002a0000⟩,
      ⟨3, 5, extendPacket1 0x55a0000⟩,
      ⟨4, 5, extendPacket1 0x2a000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1e00e700080031, extendPacket1 0x16002f00040018, extendPacket1 0x410a304833005005⟩,
      ⟨extendPacket1 0xe900e90013001b, extendPacket1 0x250031000b001d, extendPacket1 0x4141505033004803⟩,
      ⟨extendPacket1 0xe700040008000a, extendPacket1 0x3b003200040035, extendPacket1 0x4b601800001806⟩], [
      ⟨0, 1, extendPacket1 0x57e3502832d40000⟩,
      ⟨0, 2, extendPacket1 0x6417168224e410c⟩,
      ⟨0, 3, extendPacket1 0x641341a2b4a145f⟩,
      ⟨0, 4, extendPacket1 0x5669271400000305⟩,
      ⟨0, 5, extendPacket1 0x5002130e0000019f⟩,
      ⟨1, 2, extendPacket1 0x2a420911050000⟩,
      ⟨1, 3, extendPacket1 0x2a009a18010000⟩,
      ⟨1, 4, extendPacket1 0x1381145f00000000⟩,
      ⟨1, 5, extendPacket1 0x15ea14c500000000⟩,
      ⟨2, 3, extendPacket1 0x75100001801⟩,
      ⟨2, 4, extendPacket1 0x2a000000000305⟩,
      ⟨2, 5, extendPacket1 0x641065400001801⟩,
      ⟨3, 4, extendPacket1 0x2a07cb000004ce⟩,
      ⟨3, 5, extendPacket1 0x641075100000000⟩,
      ⟨4, 5, extendPacket1 0x66b06ce0000019f⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1b001f00e300e7, extendPacket1 0xf003f004b003b, extendPacket1 0xc21140a0033004b⟩,
      ⟨extendPacket1 0x80008000eb00ef, extendPacket1 0x400040004f003f, extendPacket1 0x1e001e000033004b⟩,
      ⟨extendPacket1 0x3001600e300e7, extendPacket1 0x430046004b003b, extendPacket1 0x12210a0a00000000⟩], [
      ⟨0, 1, extendPacket1 0x1e40002a00000000⟩,
      ⟨0, 2, extendPacket1 0x641002a1105057b⟩,
      ⟨0, 3, extendPacket1 0x641341a00002714⟩,
      ⟨0, 4, extendPacket1 0x130e00000000⟩,
      ⟨0, 5, extendPacket1 0x341a00002411⟩,
      ⟨0, 6, extendPacket1 0x641155a15c00000⟩,
      ⟨1, 2, extendPacket1 0xa201801002a002a⟩,
      ⟨1, 3, extendPacket1 0xa200aba00000000⟩,
      ⟨1, 4, extendPacket1 0x2a00000000⟩,
      ⟨1, 5, extendPacket1 0x2a00000000⟩,
      ⟨1, 6, extendPacket1 0xa20067e00000000⟩,
      ⟨2, 3, extendPacket1 0x2a00000305⟩,
      ⟨2, 4, extendPacket1 0x2a00000000⟩,
      ⟨2, 5, extendPacket1 0x2a00000551⟩,
      ⟨2, 6, extendPacket1 0x67e055a0000⟩,
      ⟨3, 4, extendPacket1 0x7cb00000000⟩,
      ⟨3, 5, extendPacket1 0x26110000258e⟩,
      ⟨3, 6, extendPacket1 0xd5b00000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5405
