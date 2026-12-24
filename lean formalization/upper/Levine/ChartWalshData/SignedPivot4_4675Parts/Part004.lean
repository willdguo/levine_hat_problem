import Levine.ChartWalshData.SignedPivot4_4675Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_4675

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4675 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4675 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4675


namespace Levine.ChartWalshPrice.SignedPivot4_4675

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 4675 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4675


namespace Levine.ChartWalshPrice.SignedPivot4_4675

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4675


namespace Levine.ChartWalshPrice.SignedPivot4_4675

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0x5c004400510017], 7, ![
    ⟨extendPacket1 0x39003100820031, extendPacket1 0x2b81540144065401⟩,
    ⟨extendPacket1 0xca009200d40092, extendPacket1 0x2f8244124e084412⟩,
    ⟨extendPacket1 0xdc000800080008, extendPacket1 0x31887f807f807f80⟩,
    ⟨extendPacket1 0x48001000310040, extendPacket1 0x6b84001454011404⟩,
    ⟨extendPacket1 0x20002000200020, extendPacket1 0x140014001400140⟩,
    ⟨extendPacket1 0x5000d4005000d4, extendPacket1 0x14104e0814104e08⟩,
    ⟨extendPacket1 0xa000a000a000a0, extendPacket1 0x2320232023202320⟩], [
    ⟨16, [
      ⟨extendPacket1 0xf002800280008, extendPacket1 0x17001400140004, extendPacket1 0x4c82a802a805500⟩,
      ⟨extendPacket1 0x51000100c50011, extendPacket1 0x190019001a0011, extendPacket1 0x414105500a415500⟩,
      ⟨extendPacket1 0x460009001900c3, extendPacket1 0x26001d001c001b, extendPacket1 0xa0a028520c10055⟩,
      ⟨extendPacket1 0x18004600c300cb, extendPacket1 0x2800220039001f, extendPacket1 0x7800a0a00550055⟩,
      ⟨extendPacket1 0x2100fc00cb0008, extendPacket1 0x290034003d0004, extendPacket1 0x4411304800550000⟩,
      ⟨extendPacket1 0xc4000300280008, extendPacket1 0x2c004300140004, extendPacket1 0xc0c111100000000⟩,
      ⟨extendPacket1 0xe002200280008, extendPacket1 0x2e004a00140004, extendPacket1 0x1e060600000000⟩], [
      ⟨0, 1, extendPacket1 0xbc0049d00000000⟩,
      ⟨0, 2, extendPacket1 0x11f813c9140c5561⟩,
      ⟨0, 3, extendPacket1 0xbc0049d00000000⟩,
      ⟨0, 4, extendPacket1 0x8f11610000500e⟩,
      ⟨0, 5, extendPacket1 0x1177000054810000⟩,
      ⟨0, 6, extendPacket1 0x108100000000⟩,
      ⟨1, 2, extendPacket1 0x49d1d741b511418⟩,
      ⟨1, 3, extendPacket1 0x8f00161ab15481⟩,
      ⟨1, 4, extendPacket1 0x57d000001e00000⟩,
      ⟨1, 5, extendPacket1 0x49d048b42230000⟩,
      ⟨1, 6, extendPacket1 0x48b00000000⟩,
      ⟨2, 3, extendPacket1 0x12b0049d20a04404⟩,
      ⟨2, 4, extendPacket1 0x16f0f4b0000056f⟩,
      ⟨2, 5, extendPacket1 0x49d3f6a06330000⟩,
      ⟨2, 6, extendPacket1 0x34800000000⟩,
      ⟨3, 4, extendPacket1 0x416b01f600000000⟩,
      ⟨3, 5, extendPacket1 0x5481000000000000⟩,
      ⟨3, 6, extendPacket1 0x1600000000⟩,
      ⟨4, 5, extendPacket1 0x34800000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xca000800080028, extendPacket1 0x2000400040014, extendPacket1 0x2d007f8055006600⟩,
      ⟨extendPacket1 0x16002100fc0051, extendPacket1 0x6000900160019, extendPacket1 0xa0a500530484141⟩,
      ⟨extendPacket1 0x2f0029001100c5, extendPacket1 0x7000d00180031, extendPacket1 0x483028541410348⟩,
      ⟨extendPacket1 0x1900c400cd00cd, extendPacket1 0x110028001e0035, extendPacket1 0x20c10c0c24092409⟩,
      ⟨extendPacket1 0xc500cc00080028, extendPacket1 0x15002c00040014, extendPacket1 0x348210c00000000⟩], [
      ⟨0, 1, extendPacket1 0x2367000000000000⟩,
      ⟨0, 2, extendPacket1 0x181f54814410602b⟩,
      ⟨0, 3, extendPacket1 0x500a4410408b⟩,
      ⟨0, 4, extendPacket1 0x2287000044100000⟩,
      ⟨0, 5, extendPacket1 0x140a16a200000627⟩,
      ⟨1, 2, extendPacket1 0x49d000011710000⟩,
      ⟨1, 3, extendPacket1 0x49b0000⟩,
      ⟨1, 4, extendPacket1 0x1e00000⟩,
      ⟨2, 3, extendPacket1 0x2feb243b0000⟩,
      ⟨2, 4, extendPacket1 0x16f000011710000⟩,
      ⟨2, 5, extendPacket1 0x394900002208⟩,
      ⟨3, 4, extendPacket1 0x1e001e0⟩,
      ⟨4, 5, extendPacket1 0x1e0⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xfc001800060006, extendPacket1 0x14000c0023002a, extendPacket1 0x30487800001e001e⟩,
      ⟨extendPacket1 0x10011000e000e, extendPacket1 0x3900110027002e, extendPacket1 0x50055500001e001e⟩,
      ⟨extendPacket1 0xcb00c500060006, extendPacket1 0x3b00310023002a, extendPacket1 0x20c1090900000000⟩,
      ⟨extendPacket1 0x2e00cd00060006, extendPacket1 0x3e00350023002a, extendPacket1 0x408c240900000000⟩], [
      ⟨0, 1, extendPacket1 0x25dd000000000000⟩,
      ⟨0, 2, extendPacket1 0x21407e0100060000⟩,
      ⟨0, 3, extendPacket1 0x6144500a00000000⟩,
      ⟨0, 4, extendPacket1 0x1e0500a00000000⟩,
      ⟨0, 5, extendPacket1 0x354a16a200000000⟩,
      ⟨1, 2, extendPacket1 0x49d0000140a0012⟩,
      ⟨1, 3, extendPacket1 0x4004000000000000⟩,
      ⟨1, 4, extendPacket1 0x1e0000000000000⟩,
      ⟨1, 5, extendPacket1 0x16a20000⟩,
      ⟨2, 3, extendPacket1 0x501c282800000627⟩,
      ⟨2, 4, extendPacket1 0x1e0282800000000⟩,
      ⟨2, 5, extendPacket1 0x140a39490633140a⟩,
      ⟨3, 4, extendPacket1 0x1e0000000000000⟩,
      ⟨3, 5, extendPacket1 0x16a2⟩,
      ⟨4, 5, extendPacket1 0x16f000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x17001900260026, extendPacket1 0x3f00150033003a, extendPacket1 0x42092a80001e001e⟩,
      ⟨extendPacket1 0x220013002e002e, extendPacket1 0x4a004b0037003e, extendPacket1 0x42242222001e001e⟩,
      ⟨extendPacket1 0xc7002a00260026, extendPacket1 0x4f004e0033003a, extendPacket1 0x2d08a200000000⟩], [
      ⟨0, 1, extendPacket1 0x140a00000000⟩,
      ⟨0, 2, extendPacket1 0xbc000060000⟩,
      ⟨0, 3, extendPacket1 0x4004000000000000⟩,
      ⟨0, 4, extendPacket1 0x227000000000000⟩,
      ⟨0, 5, extendPacket1 0x22716a200000000⟩,
      ⟨0, 6, extendPacket1 0x22701e000000000⟩,
      ⟨1, 2, extendPacket1 0x3e8a140a0012⟩,
      ⟨1, 5, extendPacket1 0x16a20000⟩,
      ⟨2, 3, extendPacket1 0x40042a8000000627⟩,
      ⟨2, 4, extendPacket1 0x8f2a8000000000⟩,
      ⟨2, 5, extendPacket1 0x8f17420633140a⟩,
      ⟨2, 6, extendPacket1 0x2a82ca300000000⟩,
      ⟨3, 4, extendPacket1 0x408b000000000000⟩,
      ⟨3, 5, extendPacket1 0x408b0000000016a2⟩,
      ⟨3, 6, extendPacket1 0x408b000000000000⟩,
      ⟨5, 6, extendPacket1 0x7c300000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4675
