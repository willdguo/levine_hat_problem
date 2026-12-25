import Levine.ChartWalshData.SignedPivot5_3023Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_3023

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 3023 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3023


namespace Levine.ChartWalshPrice.SignedPivot5_3023

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3023 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 9 3 [0x13f013f00eb00d9005100e7013300d5], 8, ![
    ⟨extendPacket0 0x1f101f101f100e2008201f101f100e2, extendPacket0 0x10011001100163026242100110016302⟩,
    ⟨extendPacket0 0xe200e201740174017400e200f401f1, extendPacket0 0x6302630239083908390863027d081001⟩,
    ⟨extendPacket0 0x174017400e201f10188000800080008, extendPacket0 0x39083908630210013b807f807f807f80⟩,
    ⟨extendPacket0 0x40004001c001c0019101c000e201c0, extendPacket0 0x1040104450445041141450463024504⟩,
    ⟨extendPacket0 0x1d001d001d00050002000f401d000f4, extendPacket0 0x451045104510011000447d0845107d08⟩,
    ⟨extendPacket0 0x1e001e0006001e00050006000400050, extendPacket0 0x45404540014045400110014001040110⟩,
    ⟨extendPacket0 0xc000c000c000c0012000c000c000c0, extendPacket0 0x5200520052005204060052005200520⟩,
    ⟨extendPacket0 0x188018801880188018001d001e001e0, extendPacket0 0x3b803b803b803b804400451045404540⟩], [
    ⟨16, [
      ⟨extendPacket0 0xa200a20114006700a201f90029011b, extendPacket0 0xa000a002200070011000500150007, extendPacket0 0x6006600630480a0a600607802a800483⟩,
      ⟨extendPacket0 0xc500c501a0012200470031003f0122, extendPacket0 0xd000d00280009001b0009001f0009, extendPacket0 0x28052805444406064209500530030606⟩,
      ⟨extendPacket0 0x270027004100060039012201450031, extendPacket0 0xf000f0031001b001c000a0023000a, extendPacket0 0xa0a0a0a441118060285060628050505⟩,
      ⟨extendPacket0 0x61006101810011014d010d00480027, extendPacket0 0x19001900390024001e00150024001b, extendPacket0 0x50055005005514411089108952800303⟩,
      ⟨extendPacket0 0x60006001701870143001e00a2002f, extendPacket0 0x1e001e003f0027002900160028001f, extendPacket0 0x6060606004b004b3003410a60060483⟩,
      ⟨extendPacket0 0x1100110013006700a201f90029011b, extendPacket0 0x210021004d00070011000500150007, extendPacket0 0x14411441300300000000000000000000⟩,
      ⟨extendPacket0 0x18701870114006700a201f90029011b, extendPacket0 0x270027002200070011000500150007, extendPacket0 0x4b004b000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x732d732d31fd02825629421c2174120b⟩,
      ⟨0, 2, extendPacket0 0x41e813f5037c143513f51465⟩,
      ⟨0, 3, extendPacket0 0x14bd071865561177117701fe⟩,
      ⟨0, 4, extendPacket0 0x15071507108940460067108910890000⟩,
      ⟨0, 5, extendPacket0 0x108901fe0067000011770000⟩,
      ⟨0, 6, extendPacket0 0x108900000000000000000000⟩,
      ⟨1, 2, extendPacket0 0x7927792771eb18011089475e59250512⟩,
      ⟨1, 3, extendPacket0 0x4052405264a81c650000475e44221177⟩,
      ⟨1, 4, extendPacket0 0x662a662a108918013003475e00000000⟩,
      ⟨1, 5, extendPacket0 0x1fe01fe000014ed3003000009760000⟩,
      ⟨1, 6, extendPacket0 0x254000000000000000000000⟩,
      ⟨2, 3, extendPacket0 0x1089108941e8059a000005420506159b⟩,
      ⟨2, 4, extendPacket0 0x61266126442200000067028208880790⟩,
      ⟨2, 5, extendPacket0 0x14f914f9616200000000000002820000⟩,
      ⟨2, 6, extendPacket0 0x5ca00000000000000000000⟩,
      ⟨3, 4, extendPacket0 0x44224422043440460067000002820000⟩,
      ⟨3, 5, extendPacket0 0x41e8059a0067000001fe0000⟩,
      ⟨4, 5, extendPacket0 0x58e058e000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x10201020031003700820068010d0039, extendPacket0 0x22002200090017000100240007000e, extendPacket0 0x24422442500542094242348010892a80⟩,
      ⟨extendPacket0 0x1420142014501020067014200560143, extendPacket0 0x2a002a000b0021000b002a002a0023, extendPacket0 0x6060606240924424209244218062211⟩,
      ⟨extendPacket0 0x3600360056002600190187005e0058, extendPacket0 0x2e002e000e0033000c0033002e0024, extendPacket0 0x120c120c1806140a20c1004b208a4c80⟩,
      ⟨extendPacket0 0x181018101f60041002e018f00690061, extendPacket0 0x39003900260034002700370035002a, extendPacket0 0x1111111148481441208a108928054411⟩,
      ⟨extendPacket0 0x1700170142002200820068010d0039, extendPacket0 0x3f003f002c0041000100240007000e, extendPacket0 0x4b004b244266000000000000000000⟩,
      ⟨extendPacket0 0x1f201f20031003700820068010d0039, extendPacket0 0x52005200090017000100240007000e, extendPacket0 0x21122112000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x1177117731fd028267b301fe388b51b9⟩,
      ⟨0, 2, extendPacket0 0x1089108941e8524d01fe108901fe775d⟩,
      ⟨0, 3, extendPacket0 0x4340000664d0000000064a8⟩,
      ⟨0, 4, extendPacket0 0x1fe01fe000002820000000010890000⟩,
      ⟨0, 5, extendPacket0 0x1fe01fe00002174028201fe11772174⟩,
      ⟨0, 6, extendPacket0 0x67d40000000000000000⟩,
      ⟨1, 2, extendPacket0 0x282028271eb1089019931fd18010d9a⟩,
      ⟨1, 3, extendPacket0 0x60d860d80cbc44220199208a3d8d1089⟩,
      ⟨1, 4, extendPacket0 0x4700470000000000000054230030000⟩,
      ⟨1, 5, extendPacket0 0x208a208a29fc1089208a000001fe0000⟩,
      ⟨1, 6, extendPacket0 0x65566556000000000000000000000000⟩,
      ⟨2, 3, extendPacket0 0x2174217445dc059a0199054201fe1f91⟩,
      ⟨2, 4, extendPacket0 0x358d358d00000000000010890a0a0000⟩,
      ⟨2, 5, extendPacket0 0x4700470401611770282000007840ee6⟩,
      ⟨3, 4, extendPacket0 0x40524052000044220000000007840000⟩,
      ⟨3, 5, extendPacket0 0x470047005ca059a00000542037c0512⟩,
      ⟨3, 6, extendPacket0 0x59a0000000000000000⟩,
      ⟨4, 5, extendPacket0 0x1fe01fe000004640000054205060000⟩,
      ⟨4, 6, extendPacket0 0x40524052000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1f701f7008501f701f6003900210008, extendPacket0 0x1f001f0003001f0003000d00110004, extendPacket0 0xc120c1209090c0c0a0a2a8011111e00⟩,
      ⟨extendPacket0 0x1a001a0006700470188002701240016, extendPacket0 0x2800280007002f0004001b00120011, extendPacket0 0x444444440a0a48032a800a0a18181e00⟩,
      ⟨extendPacket0 0x51005100210045005e002f00370008, extendPacket0 0x290029001100460017001f001b0004, extendPacket0 0x5005500511112409208a208a09090000⟩,
      ⟨extendPacket0 0x1440144004600f101f6003900210008, extendPacket0 0x3400340016004c0003000d00110004, extendPacket0 0x18181818121250050000000000000000⟩,
      ⟨extendPacket0 0x5700570085001301f6003900210008, extendPacket0 0x3700370003004d0003000d00110004, extendPacket0 0x4b004b000030030000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x51255125117771bb2a80000019ff0000⟩,
      ⟨0, 2, extendPacket0 0x19ff19ff028200000282000000001b7d⟩,
      ⟨0, 3, extendPacket0 0x11771177000004640000000010890000⟩,
      ⟨0, 4, extendPacket0 0x14f914f911770000208a000001fe0790⟩,
      ⟨0, 5, extendPacket0 0x1fe01fe000044220000000000000000⟩,
      ⟨0, 6, extendPacket0 0x59a0000000000000000⟩,
      ⟨1, 2, extendPacket0 0x59ad59ad59e9000008880eb600000000⟩,
      ⟨1, 3, extendPacket0 0x208a208a616231fd000000001cf90000⟩,
      ⟨1, 4, extendPacket0 0x470047011770888019926b409760000⟩,
      ⟨1, 5, extendPacket0 0x1fe01fe000018010000000000000000⟩,
      ⟨1, 6, extendPacket0 0x10890000000000000000⟩,
      ⟨2, 3, extendPacket0 0x28022802254010890000000000000000⟩,
      ⟨2, 4, extendPacket0 0x4422442206b60000019908880a0a1d13⟩,
      ⟨2, 5, extendPacket0 0x9760976000010890000000000000000⟩,
      ⟨2, 6, extendPacket0 0x10890000000000000000⟩,
      ⟨3, 4, extendPacket0 0x4700470000004640000000007840000⟩,
      ⟨3, 5, extendPacket0 0x4700470000000000000000000000000⟩,
      ⟨3, 6, extendPacket0 0x45dc0000000000000000⟩,
      ⟨4, 5, extendPacket0 0x4700470000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8500850186008500ac0051000801f9, extendPacket0 0x50005001e00060026002900040006, extendPacket0 0x90909090a140909019850051e006180⟩,
      ⟨extendPacket0 0x670067000700310037014a0016001e, extendPacket0 0x700070027000c002b002e000a0015, extendPacket0 0xa0a0a0a48035500090918061e006180⟩,
      ⟨extendPacket0 0x2100210051012400490047000801f9, extendPacket0 0x11001100290012002c003b00040006, extendPacket0 0x11111111500518180891480300000000⟩,
      ⟨extendPacket0 0x4600460026006100ac0051000801f9, extendPacket0 0x1600160036001c0026002900040006, extendPacket0 0x12121212121244110000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x2820282180100000888117700006044⟩,
      ⟨0, 2, extendPacket0 0x117711771177000000000976000004ec⟩,
      ⟨0, 3, extendPacket0 0x11770000019901fe00000000⟩,
      ⟨0, 4, extendPacket0 0x11771177000060cc00001177000067d4⟩,
      ⟨0, 5, extendPacket0 0x20ed000000000000⟩,
      ⟨1, 2, extendPacket0 0x59ad59ad000019ff088805421d0701fe⟩,
      ⟨1, 3, extendPacket0 0x681400000199037c1f850000⟩,
      ⟨1, 4, extendPacket0 0x23f623f6180129fc0000442200000000⟩,
      ⟨1, 5, extendPacket0 0x280200002113000000000000⟩,
      ⟨2, 3, extendPacket0 0x67d410890199037c037c0000⟩,
      ⟨2, 4, extendPacket0 0x7051705105ca11770000180100000282⟩,
      ⟨2, 5, extendPacket0 0x220800000000000000000000⟩,
      ⟨3, 4, extendPacket0 0x1fe059a0000000000000000⟩,
      ⟨3, 5, extendPacket0 0x434000001fe000000000000⟩,
      ⟨4, 5, extendPacket0 0x43400000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x220022012200560186000801f9014b, extendPacket0 0x420042000c000b0033000400050027, extendPacket0 0x22222222060618060a0a1e0061800891⟩,
      ⟨extendPacket0 0x300030036014501f80016001e0069, extendPacket0 0x530053002e000e00340012000e002e, extendPacket0 0x222222220a0a28052a801e0061800891⟩,
      ⟨extendPacket0 0x22002200450143000e000801f9014b, extendPacket0 0x420042004300150037000400050027, extendPacket0 0xc213003208a000000000000⟩,
      ⟨extendPacket0 0x220022018500560186000801f9014b, extendPacket0 0x420042004b000b0033000400050027, extendPacket0 0x2d00000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x23f623f6088879332a80000060501089⟩,
      ⟨0, 2, extendPacket0 0x11770282000001fe1ced⟩,
      ⟨0, 3, extendPacket0 0x14bd01fe0000000000000790⟩,
      ⟨0, 4, extendPacket0 0x208a0000000000000000⟩,
      ⟨0, 5, extendPacket0 0x37c⟩,
      ⟨0, 6, extendPacket0 0x1fe01fe000000000000000000000000⟩,
      ⟨1, 2, extendPacket0 0xa0a180108881b7d02820000⟩,
      ⟨1, 3, extendPacket0 0x1c3561320000000067d41089⟩,
      ⟨1, 4, extendPacket0 0x2786278600000000000007c000000000⟩,
      ⟨1, 5, extendPacket0 0x88800000000000000000000⟩,
      ⟨1, 6, extendPacket0 0x45dc45dc088800000000000000000000⟩,
      ⟨2, 3, extendPacket0 0x43411770000000004f81a83⟩,
      ⟨2, 4, extendPacket0 0x108900001d4300000000⟩,
      ⟨2, 5, extendPacket0 0x2820000000000000000066e⟩,
      ⟨3, 5, extendPacket0 0x512⟩,
      ⟨3, 6, extendPacket0 0x43400000000000000000000⟩,
      ⟨4, 6, extendPacket0 0x41ac41ac000000000000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3023


namespace Levine.ChartWalshPrice.SignedPivot5_3023

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3023 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3023 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3023


namespace Levine.ChartWalshPrice.SignedPivot5_3023

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 3023 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3023
