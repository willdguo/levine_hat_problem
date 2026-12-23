import Levine.ChartWalshData.SignedPivot3_966Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_966

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 7 2 [0x11001100190065], 6, ![
    ⟨extendPacket1 0x62006200620062, extendPacket1 0x3022302230223022⟩,
    ⟨extendPacket1 0x40004003c0051, extendPacket1 0x7878787804a80041⟩,
    ⟨extendPacket1 0x48004800510008, extendPacket1 0x2a802a8000417f80⟩,
    ⟨extendPacket1 0x51005100600060, extendPacket1 0x41004156445644⟩,
    ⟨extendPacket1 0x60006000380034, extendPacket1 0x564456447cd07b28⟩,
    ⟨extendPacket1 0x40004000400070, extendPacket1 0x5500550055005650⟩], [
    ⟨16, [
      ⟨extendPacket1 0x550055005e005b, extendPacket1 0xa000a0003000f, extendPacket1 0x2828282834801122⟩,
      ⟨extendPacket1 0x1900190002005e, extendPacket1 0xc000c00090015, extendPacket1 0x20c120c12424140a⟩,
      ⟨extendPacket1 0x1d001d005c0005, extendPacket1 0xe000e000a001a, extendPacket1 0x1089108910a40528⟩,
      ⟨extendPacket1 0x80008005e005b, extendPacket1 0x2400240003000f, extendPacket1 0x1980198000000000⟩,
      ⟨extendPacket1 0xa000a005e005b, extendPacket1 0x3500350003000f, extendPacket1 0x66006600000000⟩,
      ⟨extendPacket1 0xe000e005e005b, extendPacket1 0x3700370003000f, extendPacket1 0x186018600000000⟩], [
      ⟨0, 1, extendPacket1 0x31e331e320a0002a⟩,
      ⟨0, 2, extendPacket1 0x20a020a00000051c⟩,
      ⟨0, 3, extendPacket1 0x112411243104002a⟩,
      ⟨0, 4, extendPacket1 0x142014200000002a⟩,
      ⟨0, 5, extendPacket1 0x504050400000000⟩,
      ⟨1, 2, extendPacket1 0xa0c0a0c0000140a⟩,
      ⟨1, 3, extendPacket1 0x8c508c505840000⟩,
      ⟨1, 4, extendPacket1 0xf450f450000002a⟩,
      ⟨1, 5, extendPacket1 0xda60da600000000⟩,
      ⟨2, 3, extendPacket1 0x140a⟩,
      ⟨2, 4, extendPacket1 0x88808880000113c⟩,
      ⟨3, 4, extendPacket1 0x2a⟩,
      ⟨4, 5, extendPacket1 0x1143114300000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x40004000f0008, extendPacket1 0x2000200070004, extendPacket1 0x48484848208a6600⟩,
      ⟨extendPacket1 0x1b001b00530002, extendPacket1 0x1d001d000d0009, extendPacket1 0x4803480322226600⟩,
      ⟨extendPacket1 0x1f001f000d0008, extendPacket1 0x1f001f000e0004, extendPacket1 0x4b004b02a80000⟩], [
      ⟨0, 1, extendPacket1 0x61cb61cb34aa0000⟩,
      ⟨0, 2, extendPacket1 0x282828280000741c⟩,
      ⟨0, 3, extendPacket1 0x270a3288⟩,
      ⟨1, 2, extendPacket1 0x6969696900000000⟩,
      ⟨1, 3, extendPacket1 0x49c949c9138a0000⟩,
      ⟨1, 4, extendPacket1 0x49c949c900000000⟩,
      ⟨2, 3, extendPacket1 0x560a⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x20002005a0059, extendPacket1 0x11001100110006, extendPacket1 0x606060648306600⟩,
      ⟨extendPacket1 0x6000600040053, extendPacket1 0x1300130012000b, extendPacket1 0x606060648306600⟩], [
      ⟨0, 1, extendPacket1 0x2802280214200000⟩,
      ⟨0, 2, extendPacket1 0x282828280000741c⟩,
      ⟨0, 3, extendPacket1 0x44083288⟩,
      ⟨0, 4, extendPacket1 0x8100000⟩,
      ⟨1, 2, extendPacket1 0x2224222400000000⟩,
      ⟨1, 3, extendPacket1 0x50020000⟩,
      ⟨1, 4, extendPacket1 0x504050408100000⟩,
      ⟨2, 3, extendPacket1 0x560a⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x530053000b000a, extendPacket1 0x1900190015000d, extendPacket1 0x606060648300924⟩,
      ⟨extendPacket1 0x57005700550054, extendPacket1 0x1b001b00160018, extendPacket1 0x606060648300924⟩], [
      ⟨0, 1, extendPacket1 0x2802280214200000⟩,
      ⟨0, 2, extendPacket1 0x2828282800001b28⟩,
      ⟨0, 3, extendPacket1 0x4408223c⟩,
      ⟨0, 4, extendPacket1 0x81010b4⟩,
      ⟨1, 2, extendPacket1 0x2224222400000000⟩,
      ⟨1, 3, extendPacket1 0x50020000⟩,
      ⟨1, 4, extendPacket1 0x504050408100000⟩,
      ⟨2, 3, extendPacket1 0x2216⟩,
      ⟨2, 4, extendPacket1 0x1b02⟩,
      ⟨3, 4, extendPacket1 0x2b6⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_966


namespace Levine.ChartWalshPrice.SignedPivot3_966

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 3 966 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 966 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_966


namespace Levine.ChartWalshPrice.SignedPivot3_966

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 3 966 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_966


namespace Levine.ChartWalshPrice.SignedPivot3_966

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

end Levine.ChartWalshPrice.SignedPivot3_966
