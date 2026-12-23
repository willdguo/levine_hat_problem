import Levine.ChartWalshData.SignedPivot4_4892Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4892

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rate0_0_ok : Section.Common.valid 4 4892 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 4892 exterior0 rate0_0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4892


namespace Levine.ChartWalshPrice.SignedPivot4_4892

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4892


namespace Levine.ChartWalshPrice.SignedPivot4_4892

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4892 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4892


namespace Levine.ChartWalshPrice.SignedPivot4_4892

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4892 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0xd300d200dd00dc], 7, ![
    ⟨extendPacket0 0xd1005100e20051, extendPacket0 0x4141530173225301⟩,
    ⟨extendPacket0 0xb400b4009900e2, extendPacket0 0x6b686b6838817322⟩,
    ⟨extendPacket0 0xc800c800340034, extendPacket0 0x6b806b8079287928⟩,
    ⟨extendPacket0 0x62006200680068, extendPacket0 0x6162616278847884⟩,
    ⟨extendPacket0 0x20002000b000b0, extendPacket0 0x144014413101310⟩,
    ⟨extendPacket0 0xb000b000480048, extendPacket0 0x1310131079c079c0⟩,
    ⟨extendPacket0 0xc000c000c000c0, extendPacket0 0x1400140014001400⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1e00c800d600d6, extendPacket0 0xe000400050006, extendPacket0 0x410a61800a0a0a0a⟩,
      ⟨extendPacket0 0x8a0087008a0087, extendPacket0 0x1c000b00090007, extendPacket0 0x186480309240909⟩,
      ⟨extendPacket0 0x1d001300130003, extendPacket0 0x270019000b0013, extendPacket0 0x40a1212103030303⟩,
      ⟨extendPacket0 0xcb008a00c500d6, extendPacket0 0x2d001c000e0006, extendPacket0 0x3308a2002d0000⟩,
      ⟨extendPacket0 0x8e00c800d600d6, extendPacket0 0x3e000400050006, extendPacket0 0x1e000000000000⟩], [
      ⟨0, 1, extendPacket0 0x30768a34b4b002a⟩,
      ⟨0, 2, extendPacket0 0x1d041141e2a093d⟩,
      ⟨0, 3, extendPacket0 0x415b421216670000⟩,
      ⟨0, 4, extendPacket0 0x1d0029900004307⟩,
      ⟨0, 5, extendPacket0 0x425c000000000000⟩,
      ⟨1, 2, extendPacket0 0x1b528661cfd0213⟩,
      ⟨1, 3, extendPacket0 0x6522135c5c0000⟩,
      ⟨1, 4, extendPacket0 0x4f2ab10000404f⟩,
      ⟨1, 5, extendPacket0 0x958000000000000⟩,
      ⟨2, 3, extendPacket0 0x1b5019f00ef0000⟩,
      ⟨2, 4, extendPacket0 0x1d001d100000000⟩,
      ⟨2, 5, extendPacket0 0x888000000000000⟩,
      ⟨3, 4, extendPacket0 0x2a00000000⟩,
      ⟨4, 5, extendPacket0 0x19f000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xd1001e000e000d, extendPacket0 0x1000e001d000d, extendPacket0 0x4141208a410a002d⟩,
      ⟨extendPacket0 0xc8008300d10084, extendPacket0 0x4002900220014, extendPacket0 0x6180212141412828⟩,
      ⟨extendPacket0 0x8d001a00070089, extendPacket0 0x17002c00270019, extendPacket0 0x40a101e0004b2805⟩,
      ⟨extendPacket0 0x40017000e000d, extendPacket0 0x22003b001d000d, extendPacket0 0x6060004b00000000⟩], [
      ⟨0, 1, extendPacket0 0x65213f543b2064⟩,
      ⟨0, 2, extendPacket0 0x19f000041140a5f⟩,
      ⟨0, 3, extendPacket0 0x30641fb0000⟩,
      ⟨0, 4, extendPacket0 0x408b01d1752e404f⟩,
      ⟨0, 5, extendPacket0 0x40c4000041fb0000⟩,
      ⟨1, 2, extendPacket0 0x20a020ee00ef2a11⟩,
      ⟨1, 3, extendPacket0 0x2828⟩,
      ⟨1, 4, extendPacket0 0x2b201fb354a4065⟩,
      ⟨1, 5, extendPacket0 0x20a0282800000000⟩,
      ⟨2, 3, extendPacket0 0x306002a084c⟩,
      ⟨2, 4, extendPacket0 0x2980000002a084c⟩,
      ⟨2, 5, extendPacket0 0x88800ef0000⟩,
      ⟨3, 4, extendPacket0 0x2a0000084c⟩,
      ⟨3, 5, extendPacket0 0x2a00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1900c500cb0019, extendPacket0 0x5001300130021, extendPacket0 0xa41002d48302a80⟩,
      ⟨extendPacket0 0xd6000d008400c2, extendPacket0 0xa00170014002a, extendPacket0 0xa0a002d48302222⟩,
      ⟨extendPacket0 0xcc00c500cb001a, extendPacket0 0x26001300130032, extendPacket0 0x780000000008a2⟩,
      ⟨extendPacket0 0x300c500cb0019, extendPacket0 0x29001300130021, extendPacket0 0x33000000000000⟩], [
      ⟨0, 1, extendPacket0 0x97208a25d2c232c⟩,
      ⟨0, 2, extendPacket0 0x307091755610362⟩,
      ⟨0, 3, extendPacket0 0x19f032c00000bc0⟩,
      ⟨0, 4, extendPacket0 0x1700000⟩,
      ⟨0, 5, extendPacket0 0x19f000000000000⟩,
      ⟨1, 2, extendPacket0 0xa3a004e1c120b04⟩,
      ⟨1, 3, extendPacket0 0xa3a0000000021fb⟩,
      ⟨1, 4, extendPacket0 0x15a002a⟩,
      ⟨1, 5, extendPacket0 0x958000000000000⟩,
      ⟨2, 3, extendPacket0 0x32c00000000⟩,
      ⟨2, 4, extendPacket0 0x4e01700000⟩,
      ⟨2, 5, extendPacket0 0x917000000000000⟩,
      ⟨3, 4, extendPacket0 0x888⟩,
      ⟨3, 5, extendPacket0 0x19f000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x70004001d008a, extendPacket0 0xb00220016000a, extendPacket0 0x4803007850280186⟩,
      ⟨extendPacket0 0x4200cc0014000e, extendPacket0 0x180026002c001e, extendPacket0 0x6006007850280186⟩,
      ⟨extendPacket0 0x890004001d008a, extendPacket0 0x3500220016000a, extendPacket0 0x2805000000000000⟩], [
      ⟨0, 1, extendPacket0 0x600115a441140000⟩,
      ⟨0, 2, extendPacket0 0x4f000000000000⟩,
      ⟨0, 3, extendPacket0 0x4f032c54110000⟩,
      ⟨0, 4, extendPacket0 0x4f000060010000⟩,
      ⟨0, 5, extendPacket0 0x4f000054110000⟩,
      ⟨1, 2, extendPacket0 0x2802004e002a0213⟩,
      ⟨1, 3, extendPacket0 0x2802000000000000⟩,
      ⟨1, 4, extendPacket0 0x48030000354a002a⟩,
      ⟨1, 5, extendPacket0 0x28021d0600000000⟩,
      ⟨2, 3, extendPacket0 0x32c002a00c4⟩,
      ⟨2, 4, extendPacket0 0x4f0000002a0362⟩,
      ⟨2, 5, extendPacket0 0x917002a0000⟩,
      ⟨3, 4, extendPacket0 0x4f0000000000c4⟩,
      ⟨4, 5, extendPacket0 0x4f000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4892
