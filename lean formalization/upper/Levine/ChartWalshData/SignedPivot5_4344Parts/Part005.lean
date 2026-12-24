import Levine.ChartWalshData.SignedPivot5_4344Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_4344

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 4344 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4344


namespace Levine.ChartWalshPrice.SignedPivot5_4344

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 4344 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 9 3 [0x19101910191019100910031013200b2, 0x13201320132013200c20062019900c8], 7, ![
    ⟨extendPacket0 0x400040004000401d40074007c0031, extendPacket0 0x78787878787878780c286d2812a85405⟩,
    ⟨extendPacket0 0x1e801e801e801e800080008015901d4, extendPacket0 0xa800a800a800a807f807f807a810c28⟩,
    ⟨extendPacket0 0x1210121012101210111011101c201c2, extendPacket0 0x10511051105110511101110112221222⟩,
    ⟨extendPacket0 0x1c201c201c201c2012001c2007800d0, extendPacket0 0x1222122212221222450412226ad03010⟩,
    ⟨extendPacket0 0x4000400040004000620170004001a8, extendPacket0 0x14001400140014007322511014001e80⟩,
    ⟨extendPacket0 0x15001500150015000d0008001280100, extendPacket0 0x5054505450545054301024043a844440⟩,
    ⟨extendPacket0 0x1a001a001a001a00100010001a001e0, extendPacket0 0x61006100610061004440444061007500⟩], [
    ⟨16, [
      ⟨extendPacket0 0x4400440044004400cd00d3009f004d, extendPacket0 0x110011001100110007000c000f0013, extendPacket0 0x483048304830483040a1030310894224⟩,
      ⟨extendPacket0 0x150015001500150003100c6004400d4, extendPacket0 0x20002000200020000c001900190022, extendPacket0 0x505050505050505050050c1248484848⟩,
      ⟨extendPacket0 0x110011001100110009e01f8015000c2, extendPacket0 0x30003000300030001b003200280024, extendPacket0 0x4444444444444444408c0a1450500660⟩,
      ⟨extendPacket0 0x310031003100310015009d00090005, extendPacket0 0x3400340034003400250037002a0043, extendPacket0 0x50055005500550050c21500508910c0c⟩,
      ⟨extendPacket0 0x1b001b001b001b00d40011009f004d, extendPacket0 0x3e003e003e003e00410044000f0013, extendPacket0 0x8a208a208a208a24848550000000000⟩,
      ⟨extendPacket0 0x1f001f001f001f001100d3009f004d, extendPacket0 0x3f003f003f003f0044000c000f0013, extendPacket0 0x4830483048304831441000000000000⟩], [
      ⟨0, 1, extendPacket0 0x1cb01cb01cb01cb0002a4b61572b4c2a⟩,
      ⟨0, 2, extendPacket0 0x1c871c871c871c870c445061168d16d8⟩,
      ⟨0, 3, extendPacket0 0x8a208a208a208a20c6e0ec60845354a⟩,
      ⟨0, 4, extendPacket0 0x556455645564556404cc01b3009d4144⟩,
      ⟨0, 5, extendPacket0 0x49b349b349b349b308a20c4414924488⟩,
      ⟨0, 6, extendPacket0 0x484e2115000024dc⟩,
      ⟨1, 2, extendPacket0 0x1d001d001d001d0187031b02350761⟩,
      ⟨1, 3, extendPacket0 0x1cd70331149205e3⟩,
      ⟨1, 4, extendPacket0 0x140f140f140f140f458d121149040000⟩,
      ⟨1, 5, extendPacket0 0x54b1211499949c9⟩,
      ⟨1, 6, extendPacket0 0x551e110a00000888⟩,
      ⟨2, 3, extendPacket0 0x1425142514251425018701b3000030a9⟩,
      ⟨2, 4, extendPacket0 0x14121412141214120000414100000761⟩,
      ⟨2, 5, extendPacket0 0x410c410c410c410c0187055500000761⟩,
      ⟨2, 6, extendPacket0 0x54b0000000024d9⟩,
      ⟨3, 4, extendPacket0 0x142514251425142501ad01b300cd0000⟩,
      ⟨3, 5, extendPacket0 0x14c20000⟩,
      ⟨4, 5, extendPacket0 0x19900000000⟩,
      ⟨4, 6, extendPacket0 0x458d00000000⟩,
      ⟨5, 6, extendPacket0 0x649800000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1a801a801a801a80008007c01540016, extendPacket0 0x120012001200120002000300210006, extendPacket0 0x1e001e001e001e00078002a828280a0a⟩,
      ⟨extendPacket0 0x4800480048004800c500ce0092007c, extendPacket0 0x420042004200420005001b002c0012, extendPacket0 0x2a802a802a802a800528410a006602a8⟩,
      ⟨extendPacket0 0x4c004c004c004c006a00950049006a, extendPacket0 0x4300430043004300120035003a0014, extendPacket0 0x19801980198019808a2092408c408a2⟩,
      ⟨extendPacket0 0xc000c000c000c0096004e001e0016, extendPacket0 0x530053005300530019003b00450006, extendPacket0 0x6180618061806180a0a6006208a0000⟩,
      ⟨extendPacket0 0x130013001300130008001901540016, extendPacket0 0x6c006c006c006c0002004600210006, extendPacket0 0x330033003300330000002a8000000000⟩], [
      ⟨0, 1, extendPacket0 0x16a716a716a716a70a201fe600000000⟩,
      ⟨0, 2, extendPacket0 0x8a208a208a208a2002a3560002a0000⟩,
      ⟨0, 3, extendPacket0 0x8950895089508950de925d91c870000⟩,
      ⟨0, 4, extendPacket0 0x1c9a1c9a1c9a1c9a002a282e00000000⟩,
      ⟨0, 5, extendPacket0 0x7c837c837c837c8300006c10002a0000⟩,
      ⟨0, 6, extendPacket0 0x411141114111411100002804002a0000⟩,
      ⟨1, 2, extendPacket0 0xa0a0a0a0a0a0a0a000002822188002a⟩,
      ⟨1, 3, extendPacket0 0xa200a200a200a20175a00001c4a0000⟩,
      ⟨1, 4, extendPacket0 0x282000008880888⟩,
      ⟨1, 5, extendPacket0 0xa0a0a0a0a0a0a0a00000555418c0000⟩,
      ⟨1, 6, extendPacket0 0x2b022b022b022b020000028200000000⟩,
      ⟨2, 3, extendPacket0 0x143814381438143815d8000000e70000⟩,
      ⟨2, 4, extendPacket0 0x282⟩,
      ⟨2, 5, extendPacket0 0x4cc00b70000⟩,
      ⟨2, 6, extendPacket0 0x210821082108210800000000002a0000⟩,
      ⟨3, 4, extendPacket0 0x2a000000cd0000⟩,
      ⟨3, 5, extendPacket0 0x4e600000000⟩,
      ⟨3, 6, extendPacket0 0x21082108210821080000000000000000⟩,
      ⟨4, 5, extendPacket0 0x9d0000⟩,
      ⟨4, 6, extendPacket0 0x140f140f140f140f0000000000000000⟩,
      ⟨5, 6, extendPacket0 0x41114111411141110000000060990000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x400040004000401f80046007c00c6, extendPacket0 0x1000100010001002a00390001000e, extendPacket0 0x48304830483048300a140a0a02a80618⟩,
      ⟨extendPacket0 0xc900c900c900c9004600c2009b01a8, extendPacket0 0x60006000600060039004800060010, extendPacket0 0x2d002d002d002d0001e066008a21e00⟩,
      ⟨extendPacket0 0x2a002a002a002a004e00ca00960004, extendPacket0 0xa000a000a000a003b004a0025002a, extendPacket0 0x8a208a208a208a2208a09420a0a1818⟩,
      ⟨extendPacket0 0x9200920092009200190070007c00c6, extendPacket0 0x28002800280028004600500001000e, extendPacket0 0x42424242424242422a80055000000000⟩,
      ⟨extendPacket0 0x400040004000401f80004007c00c6, extendPacket0 0x1000100010001002a00510001000e, extendPacket0 0x7800000000⟩], [
      ⟨0, 1, extendPacket0 0xa700a700a700a7034cd0f750a201470⟩,
      ⟨0, 2, extendPacket0 0x500050005000500c440000002a1470⟩,
      ⟨0, 3, extendPacket0 0x4b614b614b614b6104e6057f00000000⟩,
      ⟨0, 4, extendPacket0 0x9110000145a⟩,
      ⟨0, 5, extendPacket0 0x49e349e349e349e31831093b02a80000⟩,
      ⟨0, 6, extendPacket0 0xc6e00000000⟩,
      ⟨1, 2, extendPacket0 0x28202820282028213960000028205c9⟩,
      ⟨1, 3, extendPacket0 0x2820282028202823ec7002a00000d41⟩,
      ⟨1, 4, extendPacket0 0x3186064e00000a20⟩,
      ⟨1, 5, extendPacket0 0xa0a0a0a0a0a0a0a2397031b08880888⟩,
      ⟨1, 6, extendPacket0 0x2a98064e00000000⟩,
      ⟨2, 3, extendPacket0 0x15d8000000001311⟩,
      ⟨2, 4, extendPacket0 0x761⟩,
      ⟨2, 5, extendPacket0 0x31860000002a0000⟩,
      ⟨3, 4, extendPacket0 0x1ad002a00000000⟩,
      ⟨3, 5, extendPacket0 0x2a002a002a002a0000002a00001193⟩,
      ⟨3, 6, extendPacket0 0x2a00000000⟩,
      ⟨4, 5, extendPacket0 0x10b9000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xcd00cd00cd00cd001d000800040031, extendPacket0 0x70007000700070027000200090001, extendPacket0 0x2a802a802a802a802a8198050285005⟩,
      ⟨extendPacket0 0x6a006a006a006a00420015000d009d, extendPacket0 0x1a001a001a001a005800150023001b, extendPacket0 0x8a208a208a208a22222090950285005⟩,
      ⟨extendPacket0 0x96009600960096004a001d00040031, extendPacket0 0x29002900290029005a001700090001, extendPacket0 0xa0a0a0a0a0a0a0a08a2108900000000⟩,
      ⟨extendPacket0 0xcd00cd00cd00cd0004000800040031, extendPacket0 0x70007000700070061000200090001, extendPacket0 0x2828000000000000⟩], [
      ⟨0, 1, extendPacket0 0x8880888088808882ff9088814b850d7⟩,
      ⟨0, 2, extendPacket0 0x2a002a002a002a002a1982000016d8⟩,
      ⟨0, 3, extendPacket0 0x2a002a002a002a0dc30000002a448d⟩,
      ⟨0, 4, extendPacket0 0xc440c4400005255⟩,
      ⟨0, 5, extendPacket0 0x2a002a002a002a0c44000014b80000⟩,
      ⟨0, 6, extendPacket0 0x2a000000000000⟩,
      ⟨1, 2, extendPacket0 0x28202820282028237c8109300000000⟩,
      ⟨1, 3, extendPacket0 0x28202820282028237c80000418c05e3⟩,
      ⟨1, 4, extendPacket0 0x88808880888088826f615c600000000⟩,
      ⟨1, 5, extendPacket0 0xa0a0a0a0a0a0a0a37c8000000000000⟩,
      ⟨1, 6, extendPacket0 0x282000000000000⟩,
      ⟨2, 3, extendPacket0 0x15d80000000030a9⟩,
      ⟨2, 5, extendPacket0 0x3186000000000000⟩,
      ⟨2, 6, extendPacket0 0x24d9⟩,
      ⟨3, 4, extendPacket0 0x2a002a002a002a0000000000000000⟩,
      ⟨3, 5, extendPacket0 0x2a002a002a002a0000000055830000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4344


namespace Levine.ChartWalshPrice.SignedPivot5_4344

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 4344 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 4344 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4344


namespace Levine.ChartWalshPrice.SignedPivot5_4344

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 4344 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4344
