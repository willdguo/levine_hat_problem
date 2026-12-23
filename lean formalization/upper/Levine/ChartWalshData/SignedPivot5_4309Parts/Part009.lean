import Levine.ChartWalshData.SignedPivot5_4309Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot5_4309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 4309 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 9 1 [0x370031], 8, ![
    ⟨extendPacket0 0xd10142, extendPacket0 0x41414822⟩,
    ⟨extendPacket0 0x16200b4, extendPacket0 0x49626968⟩,
    ⟨extendPacket0 0x1c801c8, extendPacket0 0x41804180⟩,
    ⟨extendPacket0 0x8000d1, extendPacket0 0x10444141⟩,
    ⟨extendPacket0 0x940080, extendPacket0 0x68281044⟩,
    ⟨extendPacket0 0xb000b0, extendPacket0 0x11101110⟩,
    ⟨extendPacket0 0xc000c0, extendPacket0 0x14001400⟩,
    ⟨extendPacket0 0x1000100, extendPacket0 0x2a002a00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x94008a, extendPacket0 0x100005, extendPacket0 0x282808a2⟩,
      ⟨extendPacket0 0xf500d1, extendPacket0 0x310008, extendPacket0 0x18184141⟩,
      ⟨extendPacket0 0x13d000a, extendPacket0 0x350015, extendPacket0 0x601819e6⟩,
      ⟨extendPacket0 0x1080051, extendPacket0 0x440018, extendPacket0 0x55005005⟩,
      ⟨extendPacket0 0x91008a, extendPacket0 0x490005, extendPacket0 0x5050000⟩,
      ⟨extendPacket0 0x5008a, extendPacket0 0x590005, extendPacket0 0x2d0000⟩], [
      ⟨0, 1, extendPacket0 0xa2001d4⟩,
      ⟨0, 2, extendPacket0 0x41180000⟩,
      ⟨0, 4, extendPacket0 0x239b5ebf⟩,
      ⟨0, 5, extendPacket0 0x40cc40a1⟩,
      ⟨0, 6, extendPacket0 0x54d80000⟩,
      ⟨1, 2, extendPacket0 0x6d0000⟩,
      ⟨1, 3, extendPacket0 0x1d4⟩,
      ⟨1, 4, extendPacket0 0x15c0⟩,
      ⟨1, 5, extendPacket0 0xa2015a7⟩,
      ⟨2, 3, extendPacket0 0x14530000⟩,
      ⟨2, 4, extendPacket0 0x633a01d4⟩,
      ⟨2, 5, extendPacket0 0x14145506⟩,
      ⟨2, 6, extendPacket0 0x14140000⟩,
      ⟨3, 4, extendPacket0 0x143e158d⟩,
      ⟨3, 5, extendPacket0 0x15c00000⟩,
      ⟨3, 6, extendPacket0 0x14530000⟩,
      ⟨4, 5, extendPacket0 0x22220000⟩,
      ⟨4, 6, extendPacket0 0x2a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2a0136, extendPacket0 0xe0043, extendPacket0 0x10a42442⟩,
      ⟨extendPacket0 0x140108, extendPacket0 0x180044, extendPacket0 0x48485500⟩,
      ⟨extendPacket0 0xc50011, extendPacket0 0x190048, extendPacket0 0x2d4141⟩,
      ⟨extendPacket0 0x6101e7, extendPacket0 0x21004b, extendPacket0 0x50503003⟩,
      ⟨extendPacket0 0xcb0136, extendPacket0 0x270043, extendPacket0 0x8910000⟩], [
      ⟨0, 1, extendPacket0 0xb9901d4⟩,
      ⟨0, 2, extendPacket0 0x408b4138⟩,
      ⟨0, 3, extendPacket0 0x415f408b⟩,
      ⟨0, 4, extendPacket0 0x1b90000⟩,
      ⟨0, 5, extendPacket0 0x158740a1⟩,
      ⟨0, 6, extendPacket0 0x1414⟩,
      ⟨1, 2, extendPacket0 0xa4d0067⟩,
      ⟨1, 3, extendPacket0 0x1f8d2391⟩,
      ⟨1, 4, extendPacket0 0xa2015c0⟩,
      ⟨1, 5, extendPacket0 0xb9915a7⟩,
      ⟨1, 6, extendPacket0 0x1414⟩,
      ⟨2, 3, extendPacket0 0x1d40000⟩,
      ⟨2, 4, extendPacket0 0x41321459⟩,
      ⟨2, 5, extendPacket0 0x549f5506⟩,
      ⟨2, 6, extendPacket0 0x1414⟩,
      ⟨3, 4, extendPacket0 0x4715c0⟩,
      ⟨3, 5, extendPacket0 0x15c00000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xd10065, extendPacket0 0x1000a, extendPacket0 0x41412828⟩,
      ⟨extendPacket0 0x5100f4, extendPacket0 0x90052, extendPacket0 0x50052d00⟩,
      ⟨extendPacket0 0x1e20091, extendPacket0 0xa0058, extendPacket0 0x11220505⟩,
      ⟨extendPacket0 0x1330025, extendPacket0 0xb005a, extendPacket0 0x66002d⟩], [
      ⟨0, 1, extendPacket0 0x1fe01d4⟩,
      ⟨0, 2, extendPacket0 0x4138⟩,
      ⟨0, 3, extendPacket0 0x554b4acc⟩,
      ⟨0, 4, extendPacket0 0xa20⟩,
      ⟨0, 5, extendPacket0 0x40a1⟩,
      ⟨0, 6, extendPacket0 0xa20⟩,
      ⟨1, 2, extendPacket0 0x4175⟩,
      ⟨1, 3, extendPacket0 0x14146357⟩,
      ⟨1, 4, extendPacket0 0x23dc⟩,
      ⟨1, 5, extendPacket0 0x15a7⟩,
      ⟨1, 6, extendPacket0 0x361c⟩,
      ⟨2, 4, extendPacket0 0x1459⟩,
      ⟨2, 5, extendPacket0 0x5506⟩,
      ⟨3, 4, extendPacket0 0x15c0⟩,
      ⟨3, 6, extendPacket0 0x1414⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1a0004, extendPacket0 0x260022, extendPacket0 0x19806018⟩,
      ⟨extendPacket0 0x2401c6, extendPacket0 0x300033, extendPacket0 0x1818001e⟩,
      ⟨extendPacket0 0x1c6000e, extendPacket0 0x3a0037, extendPacket0 0x1e6006⟩,
      ⟨extendPacket0 0xe0004, extendPacket0 0x3e0022, extendPacket0 0x1860000⟩], [
      ⟨0, 1, extendPacket0 0x1d42208⟩,
      ⟨0, 2, extendPacket0 0x4112⟩,
      ⟨0, 3, extendPacket0 0x15c00000⟩,
      ⟨0, 4, extendPacket0 0x40a1⟩,
      ⟨0, 5, extendPacket0 0x15c00199⟩,
      ⟨1, 2, extendPacket0 0xa0a2245⟩,
      ⟨1, 3, extendPacket0 0x14790000⟩,
      ⟨1, 4, extendPacket0 0xa4d23bb⟩,
      ⟨1, 5, extendPacket0 0x1d40000⟩,
      ⟨2, 3, extendPacket0 0x15870000⟩,
      ⟨2, 4, extendPacket0 0x193004d⟩,
      ⟨3, 4, extendPacket0 0x14790000⟩,
      ⟨3, 5, extendPacket0 0x1930000⟩,
      ⟨4, 5, extendPacket0 0x199⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1100fe, extendPacket0 0x410047, extendPacket0 0x14412442⟩,
      ⟨extendPacket0 0x13601d9, extendPacket0 0x52004c, extendPacket0 0x24421441⟩,
      ⟨extendPacket0 0x1e7002f, extendPacket0 0x53004f, extendPacket0 0x30033003⟩], [
      ⟨0, 1, extendPacket0 0x4701d4⟩,
      ⟨0, 2, extendPacket0 0x41184138⟩,
      ⟨0, 3, extendPacket0 0x408b⟩,
      ⟨0, 4, extendPacket0 0x63570000⟩,
      ⟨0, 5, extendPacket0 0x550c40a1⟩,
      ⟨0, 6, extendPacket0 0x14141414⟩,
      ⟨1, 2, extendPacket0 0x6d4175⟩,
      ⟨1, 3, extendPacket0 0x6283⟩,
      ⟨1, 4, extendPacket0 0x15c0⟩,
      ⟨1, 5, extendPacket0 0x15a7⟩,
      ⟨1, 6, extendPacket0 0x14141414⟩,
      ⟨2, 3, extendPacket0 0x14530000⟩,
      ⟨2, 4, extendPacket0 0x41321459⟩,
      ⟨2, 5, extendPacket0 0x550c5506⟩,
      ⟨3, 4, extendPacket0 0x15c0⟩,
      ⟨3, 6, extendPacket0 0x1414⟩,
      ⟨4, 6, extendPacket0 0x14140000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1d9013c, extendPacket0 0x450056, extendPacket0 0x14412828⟩,
      ⟨extendPacket0 0xfe0132, extendPacket0 0x560061, extendPacket0 0x24424830⟩,
      ⟨extendPacket0 0x2f00c4, extendPacket0 0x570062, extendPacket0 0x30036018⟩], [
      ⟨0, 1, extendPacket0 0x470a20⟩,
      ⟨0, 2, extendPacket0 0x41184b18⟩,
      ⟨0, 4, extendPacket0 0x63570a20⟩,
      ⟨0, 5, extendPacket0 0x550c4b18⟩,
      ⟨0, 6, extendPacket0 0x14140000⟩,
      ⟨1, 2, extendPacket0 0x6d637d⟩,
      ⟨1, 4, extendPacket0 0x2208⟩,
      ⟨1, 5, extendPacket0 0x23bb⟩,
      ⟨1, 6, extendPacket0 0x14140000⟩,
      ⟨2, 3, extendPacket0 0x14530000⟩,
      ⟨2, 4, extendPacket0 0x41321459⟩,
      ⟨2, 5, extendPacket0 0x550c5506⟩,
      ⟨4, 6, extendPacket0 0x14140000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xf000fa, extendPacket0 0x680065, extendPacket0 0x55004b0⟩,
      ⟨extendPacket0 0x13801e3, extendPacket0 0x6c0069, extendPacket0 0x44440033⟩,
      ⟨extendPacket0 0xce002b, extendPacket0 0x7e006d, extendPacket0 0x41140483⟩], [
      ⟨0, 1, extendPacket0 0x40cc01d4⟩,
      ⟨0, 2, extendPacket0 0x41184112⟩,
      ⟨0, 3, extendPacket0 0x15c040ec⟩,
      ⟨0, 4, extendPacket0 0x1d40000⟩,
      ⟨0, 5, extendPacket0 0x15c00000⟩,
      ⟨1, 2, extendPacket0 0x6d4175⟩,
      ⟨1, 3, extendPacket0 0x1d440c6⟩,
      ⟨1, 4, extendPacket0 0x15c0⟩,
      ⟨1, 5, extendPacket0 0x1d415c0⟩,
      ⟨2, 3, extendPacket0 0x199⟩,
      ⟨2, 4, extendPacket0 0x41321459⟩,
      ⟨2, 5, extendPacket0 0x14141414⟩,
      ⟨2, 6, extendPacket0 0x14140000⟩,
      ⟨3, 4, extendPacket0 0x4715c0⟩,
      ⟨3, 5, extendPacket0 0x1d4⟩,
      ⟨3, 6, extendPacket0 0x1414⟩,
      ⟨4, 5, extendPacket0 0x1930000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xaa00ca, extendPacket0 0x60055, extendPacket0 0x8a208a2⟩,
      ⟨extendPacket0 0xfb001b, extendPacket0 0xf005d, extendPacket0 0x8a208a2⟩], [
      ⟨0, 1, extendPacket0 0xa0a01d4⟩,
      ⟨0, 2, extendPacket0 0x40cc4138⟩,
      ⟨0, 3, extendPacket0 0x4ae6⟩,
      ⟨0, 4, extendPacket0 0x41320000⟩,
      ⟨1, 2, extendPacket0 0x6d4175⟩,
      ⟨1, 3, extendPacket0 0xbb34112⟩,
      ⟨2, 3, extendPacket0 0x19301d4⟩,
      ⟨2, 4, extendPacket0 0x41320000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xa101ed, extendPacket0 0x61005e, extendPacket0 0x44110909⟩,
      ⟨extendPacket0 0xb0015, extendPacket0 0x67006a, extendPacket0 0x44110909⟩], [
      ⟨0, 1, extendPacket0 0x41750000⟩,
      ⟨0, 2, extendPacket0 0x470a20⟩,
      ⟨0, 3, extendPacket0 0x15c00000⟩,
      ⟨0, 4, extendPacket0 0x41320a20⟩,
      ⟨0, 5, extendPacket0 0x15c04a81⟩,
      ⟨1, 2, extendPacket0 0x6d002a⟩,
      ⟨1, 3, extendPacket0 0x15c00000⟩,
      ⟨1, 4, extendPacket0 0x2a⟩,
      ⟨1, 5, extendPacket0 0x1d4004d⟩,
      ⟨1, 6, extendPacket0 0x14140000⟩,
      ⟨2, 3, extendPacket0 0x4d⟩,
      ⟨2, 4, extendPacket0 0x41321459⟩,
      ⟨2, 5, extendPacket0 0x14145506⟩,
      ⟨2, 6, extendPacket0 0x14140000⟩,
      ⟨3, 4, extendPacket0 0x199⟩,
      ⟨3, 5, extendPacket0 0x4d⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4309

namespace Levine.ChartWalshPrice.SignedPivot5_4309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 4309 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 4309 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4309

namespace Levine.ChartWalshPrice.SignedPivot5_4309

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 4309 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4309
