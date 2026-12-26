import Levine.ChartWalshData.SignedPivot4_1282Batched.Batch004

namespace Levine.ChartWalshPrice.SignedPivot4_1282

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 1282 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1282 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1282

namespace Levine.ChartWalshPrice.SignedPivot4_1282

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 1282 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1282

namespace Levine.ChartWalshPrice.SignedPivot4_1282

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

end Levine.ChartWalshPrice.SignedPivot4_1282

namespace Levine.ChartWalshPrice.SignedPivot4_1282

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 3 0

def packet4 : Section.Packet :=
  ⟨3, masks 8 3 [0x81008100a90042002e0082002c0083], 7, ![
    ⟨extendPacket4 0x5200520052003100b9003100b900b1, extendPacket4 0x60426042604255011281550112816d01⟩,
    ⟨extendPacket4 0x64006400e400a400da006400520064, extendPacket4 0x7e087e084608402827c27e0860427e08⟩,
    ⟨extendPacket4 0x800080031008800e4000800e40008, extendPacket4 0x7f807f805501478046087f8046087f80⟩,
    ⟨extendPacket4 0x100010001000100010001000100010, extendPacket4 0x40004000400040004000400040004⟩,
    ⟨extendPacket4 0x20002000a0002000a8002000a80020, extendPacket4 0x5000503850005047d0005047d00050⟩,
    ⟨extendPacket4 0x400040004000520040004000400040, extendPacket4 0x6200620062060420620062006200620⟩,
    ⟨extendPacket4 0xb100b100880080008000d2008000d2, extendPacket4 0x6d016d01478038003800584238005842⟩], [
    ⟨16, [
      ⟨extendPacket4 0x8000800210031004c0008001f0008, extendPacket4 0x40004000c000100140004000f0004, extendPacket4 0x2d002d00500555000198198004c84b00⟩,
      ⟨extendPacket4 0x26002600a00088002f0011004c0007, extendPacket4 0xb000b001000040017001100140043, extendPacket4 0xa0a0a0a285007800483111101984b00⟩,
      ⟨extendPacket4 0x4c004c0006000d0001001900010008, extendPacket4 0x160016001b000f0019001500190004, extendPacket4 0x19801981e1e42090550089105500000⟩,
      ⟨extendPacket4 0x1e001e0012001500170008001f0008, extendPacket4 0x17001700210043004f0004000f0004, extendPacket4 0x4092409266000909004b000000000000⟩,
      ⟨extendPacket4 0x12001200020008004c0008001f0008, extendPacket4 0x2100210029004400140004000f0004, extendPacket4 0x60606060006619800000000000000000⟩,
      ⟨extendPacket4 0x60006000250031004c0008001f0008, extendPacket4 0x300030003e000100140004000f0004, extendPacket4 0x6600660002d00000000000000000000⟩], [
      ⟨0, 1, extendPacket4 0x6889688902fa19800780142202a84f80⟩,
      ⟨0, 2, extendPacket4 0x408b408b50c80601043a15a302a84d28⟩,
      ⟨0, 3, extendPacket4 0x208b208b40d90181023b000002a80000⟩,
      ⟨0, 4, extendPacket4 0x6052605268db0000023b142203b80000⟩,
      ⟨0, 5, extendPacket4 0x62a862a8626300000000000000000000⟩,
      ⟨0, 6, extendPacket4 0x590b023b198000004d28⟩,
      ⟨1, 2, extendPacket4 0x2d2a2d2a04a9420b47590c2346490601⟩,
      ⟨1, 3, extendPacket4 0x2aaa2aaa0601408b057a000000000000⟩,
      ⟨1, 4, extendPacket4 0x268a268a5c710000404a0c2340480000⟩,
      ⟨1, 5, extendPacket4 0x601060102a800000000000000000000⟩,
      ⟨1, 6, extendPacket4 0x588a0052180100000601⟩,
      ⟨2, 3, extendPacket4 0x301023b000002390000⟩,
      ⟨2, 4, extendPacket4 0x329032910430000023b01d3479a0000⟩,
      ⟨2, 5, extendPacket4 0x4a900000000000000000000⟩,
      ⟨2, 6, extendPacket4 0x1980023b095900000000⟩,
      ⟨3, 4, extendPacket4 0x81000000052000001100000⟩,
      ⟨4, 5, extendPacket4 0x2a802a802a800000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x1800180031002c002e0018000f000f, extendPacket4 0xc000c00040006000e000c00070047, extendPacket4 0x2a802a80550002a8410a19801441004b⟩,
      ⟨extendPacket4 0x1600160016001d0011000100110017, extendPacket4 0x13001300130007001100190011004b, extendPacket4 0x121212121e005280414111111441004b⟩,
      ⟨extendPacket4 0x2400240027002400070009000f000f, extendPacket4 0x220022001700420047001d00070047, extendPacket4 0x282828284b005028004b089100000000⟩,
      ⟨extendPacket4 0x1a001a0031002c002e0018000f000f, extendPacket4 0x25002500040006000e000c00070047, extendPacket4 0x10c210c2000000000000000000000000⟩,
      ⟨extendPacket4 0x400040031002c002e0018000f000f, extendPacket4 0x32003200040006000e000c00070047, extendPacket4 0x780078000000000000000000000000⟩], [
      ⟨0, 1, extendPacket4 0x52005244700000037b142218010780⟩,
      ⟨0, 2, extendPacket4 0x2fa02fa11900280408b15a318010601⟩,
      ⟨0, 3, extendPacket4 0x4a9⟩,
      ⟨0, 4, extendPacket4 0x520052000000000269142218010000⟩,
      ⟨0, 5, extendPacket4 0x520052000069080000000000000000⟩,
      ⟨0, 6, extendPacket4 0x7088023b198000000000⟩,
      ⟨1, 2, extendPacket4 0x3a223a220780002843f00c2344700528⟩,
      ⟨1, 3, extendPacket4 0x280228020000000001120000000004a9⟩,
      ⟨1, 4, extendPacket4 0x108810885461000001400c2340480000⟩,
      ⟨1, 5, extendPacket4 0x30033003000000000000000000000000⟩,
      ⟨1, 6, extendPacket4 0x280052180100000000⟩,
      ⟨2, 3, extendPacket4 0x2a802a8000000004018000000000000⟩,
      ⟨2, 4, extendPacket4 0x19800000422301d344220000⟩,
      ⟨2, 5, extendPacket4 0x8890889000069080000000000000000⟩,
      ⟨2, 6, extendPacket4 0x3003023b095900000052⟩,
      ⟨3, 6, extendPacket4 0x52⟩,
      ⟨4, 5, extendPacket4 0x2fa02fa000000000000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1282

namespace Levine.ChartWalshPrice.SignedPivot4_1282

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 1282 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1282 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1282

namespace Levine.ChartWalshPrice.SignedPivot4_1282

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 1282 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1282
