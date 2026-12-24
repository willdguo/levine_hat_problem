import Levine.ChartWalshData.SignedPivot4_4681Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_4681

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4681 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4681


namespace Levine.ChartWalshPrice.SignedPivot4_4681

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4681 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x4a001f00160019], 7, ![
    ⟨extendPacket0 0x310031006100e2, extendPacket0 0x5401540140115922⟩,
    ⟨extendPacket0 0xfc006a00b200fc, extendPacket0 0x38a80ca24d3238a8⟩,
    ⟨extendPacket0 0xe2007400880031, extendPacket0 0x59226d2855805401⟩,
    ⟨extendPacket0 0xc8004000400040, extendPacket0 0x4184140414041404⟩,
    ⟨extendPacket0 0x20002000200020, extendPacket0 0x140014001400140⟩,
    ⟨extendPacket0 0xd800d8007400d8, extendPacket0 0x419041906d284190⟩,
    ⟨extendPacket0 0x80008000800080, extendPacket0 0x2a002a002a002a00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1e001e0088001e, extendPacket0 0x6000600040003, extendPacket0 0x410a208a5500208a⟩,
      ⟨extendPacket0 0x11002a0041002f, extendPacket0 0x11000a00110007, extendPacket0 0x550010a441413480⟩,
      ⟨extendPacket0 0x140011006000bc, extendPacket0 0x1a00110018000a, extendPacket0 0x3048144111440c0c⟩,
      ⟨extendPacket0 0x25000a000100b3, extendPacket0 0x1b001a0019001d, extendPacket0 0x2424006605501806⟩,
      ⟨extendPacket0 0xa00250089001e, extendPacket0 0x1c001d001d0003, extendPacket0 0x66240900550000⟩], [
      ⟨0, 1, extendPacket0 0x6682501c00000a0a⟩,
      ⟨0, 2, extendPacket0 0x5160275f41411e2a⟩,
      ⟨0, 3, extendPacket0 0x14965413049d5036⟩,
      ⟨0, 4, extendPacket0 0x501c155241520a0a⟩,
      ⟨1, 2, extendPacket0 0x11eb63db141936b0⟩,
      ⟨1, 3, extendPacket0 0x17c00921419042f⟩,
      ⟨1, 4, extendPacket0 0x115d0172049d0000⟩,
      ⟨2, 3, extendPacket0 0xb66349114e4416⟩,
      ⟨2, 4, extendPacket0 0x1562208114e140a⟩,
      ⟨3, 4, extendPacket0 0x55701ca0405⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2400b8002e00b7, extendPacket0 0x220038003e002f, extendPacket0 0x303050506006001e⟩,
      ⟨extendPacket0 0x15008900ba0004, extendPacket0 0x23003900460032, extendPacket0 0x2409005522221818⟩,
      ⟨extendPacket0 0xb00b40012002b, extendPacket0 0x25004c00520035, extendPacket0 0x33422444220c12⟩,
      ⟨extendPacket0 0x21002c00bb00b8, extendPacket0 0x290064005f0038, extendPacket0 0x141402a806061414⟩,
      ⟨extendPacket0 0xe001d002e00b7, extendPacket0 0x2e0065003e002f, extendPacket0 0x1e108900000000⟩], [
      ⟨0, 1, extendPacket0 0x26bf14980a0a0a0a⟩,
      ⟨0, 2, extendPacket0 0x100b554b00001e00⟩,
      ⟨0, 3, extendPacket0 0x1496100544165036⟩,
      ⟨0, 4, extendPacket0 0x554b0000100f⟩,
      ⟨0, 5, extendPacket0 0x441600000000⟩,
      ⟨0, 6, extendPacket0 0x54134a920000⟩,
      ⟨1, 2, extendPacket0 0x11eb0000442f140a⟩,
      ⟨1, 3, extendPacket0 0x17c1e000a19042f⟩,
      ⟨1, 4, extendPacket0 0xa0a0098⟩,
      ⟨1, 5, extendPacket0 0xa206c070000⟩,
      ⟨1, 6, extendPacket0 0x2c9f0000⟩,
      ⟨2, 3, extendPacket0 0xb6042500004416⟩,
      ⟨2, 4, extendPacket0 0x140a⟩,
      ⟨3, 4, extendPacket0 0x40f00000405⟩,
      ⟨3, 5, extendPacket0 0x40f26860000⟩,
      ⟨3, 6, extendPacket0 0xe050e840000⟩,
      ⟨4, 5, extendPacket0 0x22220098⟩,
      ⟨4, 6, extendPacket0 0xa0a0000⟩,
      ⟨5, 6, extendPacket0 0xa0a28020000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x4006a00b20060, extendPacket0 0x32000200020018, extendPacket0 0x483008a20c121144⟩,
      ⟨extendPacket0 0x1a00050021000d, extendPacket0 0x34000d0009004e, extendPacket0 0x19800c21441110a4⟩,
      ⟨extendPacket0 0x2b000f001b0002, extendPacket0 0x350017000f0059, extendPacket0 0x4b0048348030660⟩,
      ⟨extendPacket0 0x1006a00b20018, extendPacket0 0x39000200020068, extendPacket0 0x5500000000000780⟩], [
      ⟨0, 1, extendPacket0 0xb61ab70e9773f4⟩,
      ⟨0, 2, extendPacket0 0x155c000000130000⟩,
      ⟨0, 3, extendPacket0 0x448a401900005419⟩,
      ⟨0, 4, extendPacket0 0x40f00001b7d⟩,
      ⟨0, 5, extendPacket0 0x9c000000001be5⟩,
      ⟨0, 6, extendPacket0 0x2208⟩,
      ⟨1, 2, extendPacket0 0x4b610ab25a1644a4⟩,
      ⟨1, 3, extendPacket0 0x10211e001e130405⟩,
      ⟨1, 4, extendPacket0 0x9200000000⟩,
      ⟨1, 5, extendPacket0 0x1560000000001e0⟩,
      ⟨2, 3, extendPacket0 0x1e040330000501c⟩,
      ⟨2, 5, extendPacket0 0x9c00000000140a⟩,
      ⟨2, 6, extendPacket0 0x140a⟩,
      ⟨3, 4, extendPacket0 0x405⟩,
      ⟨3, 6, extendPacket0 0x405⟩,
      ⟨4, 6, extendPacket0 0xb58⟩,
      ⟨5, 6, extendPacket0 0xa0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1f0014001a000f, extendPacket0 0x3f001c00160017, extendPacket0 0x3480502808a23003⟩,
      ⟨extendPacket0 0xb100b200150024, extendPacket0 0x41002200210022, extendPacket0 0x660048300c213030⟩,
      ⟨extendPacket0 0x7c00bd002f000b, extendPacket0 0x42003500270025, extendPacket0 0x2a8181804830033⟩,
      ⟨extendPacket0 0xb40014001a000f, extendPacket0 0x4a001c00160017, extendPacket0 0x5028000000000000⟩], [
      ⟨0, 1, extendPacket0 0x4e365a3c4b4b33e7⟩,
      ⟨0, 2, extendPacket0 0x1420443c01d90000⟩,
      ⟨0, 3, extendPacket0 0x448a140a00000000⟩,
      ⟨0, 4, extendPacket0 0x140a44160000002a⟩,
      ⟨0, 5, extendPacket0 0x140a501c40b200b2⟩,
      ⟨0, 6, extendPacket0 0x1e00000000000000⟩,
      ⟨1, 2, extendPacket0 0x22940fe50f5d32b5⟩,
      ⟨1, 3, extendPacket0 0x23e8142000000000⟩,
      ⟨1, 4, extendPacket0 0x22940ebd0eae2222⟩,
      ⟨1, 5, extendPacket0 0x23c201584b722370⟩,
      ⟨1, 6, extendPacket0 0x2294000000000000⟩,
      ⟨2, 3, extendPacket0 0x401900000000⟩,
      ⟨2, 4, extendPacket0 0x48e100f⟩,
      ⟨2, 5, extendPacket0 0xb801e01097⟩,
      ⟨4, 5, extendPacket0 0x9200000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2e00b700b30011, extendPacket0 0x3e002f001b0014, extendPacket0 0x1e600618601441⟩,
      ⟨extendPacket0 0xbe00b100bc0015, extendPacket0 0x560041002c0026, extendPacket0 0x4242660028280c21⟩,
      ⟨extendPacket0 0xbb00bb000f001a, extendPacket0 0x5d005b00370031, extendPacket0 0x4224060630481860⟩,
      ⟨extendPacket0 0xb500b700b30011, extendPacket0 0x73002f001b0014, extendPacket0 0x78000000000000⟩], [
      ⟨0, 1, extendPacket0 0xabc44840a205aa4⟩,
      ⟨0, 2, extendPacket0 0x17c441600000b58⟩,
      ⟨0, 3, extendPacket0 0x501c000000000000⟩,
      ⟨0, 4, extendPacket0 0x156000000000b58⟩,
      ⟨0, 5, extendPacket0 0x9c4484220811c5⟩,
      ⟨0, 6, extendPacket0 0xa0a441600000000⟩,
      ⟨1, 2, extendPacket0 0x696928021e005433⟩,
      ⟨1, 3, extendPacket0 0x1a9d0a2015c00000⟩,
      ⟨1, 4, extendPacket0 0xb60a0a0e8400b2⟩,
      ⟨1, 5, extendPacket0 0x1e0002a28280000⟩,
      ⟨1, 6, extendPacket0 0xa0a0a0a00000000⟩,
      ⟨2, 3, extendPacket0 0x2a6634140a0000⟩,
      ⟨2, 4, extendPacket0 0x17c000005440557⟩,
      ⟨2, 5, extendPacket0 0x156222211640405⟩,
      ⟨2, 6, extendPacket0 0x2802280200000000⟩,
      ⟨3, 4, extendPacket0 0x40f01ca0000⟩,
      ⟨3, 5, extendPacket0 0x9c040f22080000⟩,
      ⟨3, 6, extendPacket0 0xa960e0500000000⟩,
      ⟨4, 5, extendPacket0 0x1ca000023e801ca⟩,
      ⟨4, 6, extendPacket0 0xa0a00000000⟩,
      ⟨5, 6, extendPacket0 0x9c000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2f0051000e0051, extendPacket0 0x70019002e001c, extendPacket0 0x3003414160184141⟩,
      ⟨extendPacket0 0x500be00bd0013, extendPacket0 0xb00560035004d, extendPacket0 0x2805424230300303⟩,
      ⟨extendPacket0 0x2a0003001400be, extendPacket0 0xc006300380053, extendPacket0 0x1806030350284242⟩], [
      ⟨0, 1, extendPacket0 0xa960e2f40986943⟩,
      ⟨0, 2, extendPacket0 0x100b4564501c4b4b⟩,
      ⟨0, 3, extendPacket0 0x1097401900004b4b⟩,
      ⟨0, 4, extendPacket0 0x55740981b57⟩,
      ⟨0, 5, extendPacket0 0x40f22220000⟩,
      ⟨0, 6, extendPacket0 0x4a1300007834⟩,
      ⟨1, 2, extendPacket0 0x39c36c8614190000⟩,
      ⟨1, 3, extendPacket0 0x2374000014190000⟩,
      ⟨1, 4, extendPacket0 0xf7700000152⟩,
      ⟨1, 5, extendPacket0 0xe2f22080000⟩,
      ⟨1, 6, extendPacket0 0x282800000a20⟩,
      ⟨2, 3, extendPacket0 0xb60000140a0000⟩,
      ⟨2, 4, extendPacket0 0x1720000115d⟩,
      ⟨2, 5, extendPacket0 0x1e0002a0000⟩,
      ⟨2, 6, extendPacket0 0xa2000001a05⟩,
      ⟨3, 4, extendPacket0 0x15800000152⟩,
      ⟨3, 5, extendPacket0 0x22220000⟩,
      ⟨3, 6, extendPacket0 0xa0a⟩,
      ⟨4, 5, extendPacket0 0x22080000⟩,
      ⟨4, 6, extendPacket0 0xb5200000b58⟩,
      ⟨5, 6, extendPacket0 0xa0a00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1b002f000800b1, extendPacket0 0xd000700440044, extendPacket0 0x483048333006600⟩,
      ⟨extendPacket0 0xf001b00130022, extendPacket0 0x17000b004b0049, extendPacket0 0x483048333006600⟩], [
      ⟨0, 1, extendPacket0 0x40114200a200000⟩,
      ⟨0, 2, extendPacket0 0x425114e5a3c⟩,
      ⟨0, 3, extendPacket0 0x401401900005e39⟩,
      ⟨0, 4, extendPacket0 0x401000000000000⟩,
      ⟨0, 5, extendPacket0 0x22220000⟩,
      ⟨0, 6, extendPacket0 0xa0a2208⟩,
      ⟨1, 2, extendPacket0 0x15600920f642222⟩,
      ⟨1, 3, extendPacket0 0x1e014b21fe02222⟩,
      ⟨1, 4, extendPacket0 0xb6000000000000⟩,
      ⟨1, 6, extendPacket0 0x22080000⟩,
      ⟨2, 3, extendPacket0 0x2a4033140a140a⟩,
      ⟨2, 4, extendPacket0 0x2a000000000000⟩,
      ⟨2, 5, extendPacket0 0x22220000⟩,
      ⟨2, 6, extendPacket0 0xa0a0a0a⟩,
      ⟨3, 5, extendPacket0 0x22220000⟩,
      ⟨3, 6, extendPacket0 0xa0a0a0a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4681


namespace Levine.ChartWalshPrice.SignedPivot4_4681

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4681 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4681 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4681


namespace Levine.ChartWalshPrice.SignedPivot4_4681

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 4681 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4681
