import Levine.ChartWalshData.SignedPivot4_3328Parts.Part026

namespace Levine.ChartWalshPrice.SignedPivot4_3328

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 2 0

def packet3 : Section.Packet :=
  ⟨2, masks 8 2 [0x940094003200f5], 7, ![
    ⟨extendPacket3 0xb100b100b10062, extendPacket3 0x3d013d013d016002⟩,
    ⟨extendPacket3 0x620062007400b1, extendPacket3 0x600260027e083d01⟩,
    ⟨extendPacket3 0x8000800080008, extendPacket3 0x7f807f807f807f80⟩,
    ⟨extendPacket3 0x400040006200c0, extendPacket3 0x604060460026e24⟩,
    ⟨extendPacket3 0x20002000400074, extendPacket3 0x60006006047e08⟩,
    ⟨extendPacket3 0x74007400f00050, extendPacket3 0x7e087e086e500610⟩,
    ⟨extendPacket3 0xf000f0008000a0, extendPacket3 0x6e506e5068206840⟩], [
    ⟨16, [
      ⟨extendPacket3 0x42004200c500c8, extendPacket3 0x1200120003000c, extendPacket3 0x60606060420910a4⟩,
      ⟨extendPacket3 0x6000600008001b, extendPacket3 0x1800180004000f, extendPacket3 0x66006604b000483⟩,
      ⟨extendPacket3 0x56005600160016, extendPacket3 0x2a002a000a0011, extendPacket3 0x180618060a0a140a⟩,
      ⟨extendPacket3 0x1400140023000d, extendPacket3 0x3800380029001e, extendPacket3 0x282828280303002d⟩,
      ⟨extendPacket3 0x1c001c00c500c8, extendPacket3 0x3c003c0003000c, extendPacket3 0x2a802a800000000⟩,
      ⟨extendPacket3 0xb000b00c500c8, extendPacket3 0x5700570003000c, extendPacket3 0x483048300000000⟩,
      ⟨extendPacket3 0x21002100c500c8, extendPacket3 0x5900590003000c, extendPacket3 0x5005500500000000⟩], [
      ⟨0, 1, extendPacket3 0x3d973d972c9f31c7⟩,
      ⟨0, 2, extendPacket3 0x629d629d093823d2⟩,
      ⟨0, 3, extendPacket3 0x258725874d1f2253⟩,
      ⟨0, 4, extendPacket3 0x390a390a000020cf⟩,
      ⟨0, 5, extendPacket3 0x1414141425a70000⟩,
      ⟨0, 6, extendPacket3 0x1688168800000000⟩,
      ⟨1, 2, extendPacket3 0x23862386422632da⟩,
      ⟨1, 3, extendPacket3 0x4206420626ba2476⟩,
      ⟨1, 4, extendPacket3 0x20eb20eb0000335b⟩,
      ⟨1, 5, extendPacket3 0x2207220706010000⟩,
      ⟨1, 6, extendPacket3 0x4206420600000000⟩,
      ⟨2, 3, extendPacket3 0x181018100000000⟩,
      ⟨2, 4, extendPacket3 0x36d036d0000051c⟩,
      ⟨2, 5, extendPacket3 0x49d049d00000000⟩,
      ⟨2, 6, extendPacket3 0x2ec02ec00000000⟩,
      ⟨3, 4, extendPacket3 0x2ec02ec000010ad⟩,
      ⟨3, 5, extendPacket3 0xa050a0522270000⟩,
      ⟨3, 6, extendPacket3 0xa050a0500000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x220022001e00c5, extendPacket3 0xa000a000e0012, extendPacket3 0x6600660061804209⟩,
      ⟨extendPacket3 0x2a002a002200e9, extendPacket3 0xe000e00180026, extendPacket3 0x1806180660064411⟩,
      ⟨extendPacket3 0x2800280009002c, extendPacket3 0x14001400350034, extendPacket3 0x2a802a8002850618⟩,
      ⟨extendPacket3 0x2b002b001700c5, extendPacket3 0x470047003b0012, extendPacket3 0x483048303030000⟩,
      ⟨extendPacket3 0x10001001e00c5, extendPacket3 0x490049000e0012, extendPacket3 0x5005500500000000⟩], [
      ⟨0, 1, extendPacket3 0x388b388b43a70000⟩,
      ⟨0, 2, extendPacket3 0x7689768925a76001⟩,
      ⟨0, 3, extendPacket3 0x31d031d413b0000⟩,
      ⟨0, 4, extendPacket3 0x2802280223a66001⟩,
      ⟨0, 5, extendPacket3 0x24266001⟩,
      ⟨0, 6, extendPacket3 0x1108110800000000⟩,
      ⟨1, 2, extendPacket3 0x29c029c45a62253⟩,
      ⟨1, 3, extendPacket3 0x2207220722270000⟩,
      ⟨1, 4, extendPacket3 0x4803274f⟩,
      ⟨1, 5, extendPacket3 0x6012253⟩,
      ⟨1, 6, extendPacket3 0x4206420600000000⟩,
      ⟨2, 3, extendPacket3 0x51c051c01810000⟩,
      ⟨2, 4, extendPacket3 0x29c029c029c031d⟩,
      ⟨2, 5, extendPacket3 0x1810000⟩,
      ⟨2, 6, extendPacket3 0x780078000000000⟩,
      ⟨3, 4, extendPacket3 0x29c0000⟩,
      ⟨3, 5, extendPacket3 0x22270000⟩,
      ⟨3, 6, extendPacket3 0xa050a0500000000⟩,
      ⟨4, 5, extendPacket3 0xa25029c⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x8000800560008, extendPacket3 0x40004001a0004, extendPacket3 0x4b004b0018063300⟩,
      ⟨extendPacket3 0xc500c5002b0013, extendPacket3 0x210021002d000b, extendPacket3 0x4209420948033300⟩,
      ⟨extendPacket3 0x16001600010008, extendPacket3 0x22002200310004, extendPacket3 0xa0a0a0a50050000⟩,
      ⟨extendPacket3 0x23002300560008, extendPacket3 0x430043001a0004, extendPacket3 0x303030300000000⟩], [
      ⟨0, 1, extendPacket3 0x480348035a167088⟩,
      ⟨0, 2, extendPacket3 0x2d1e2d1e2e03031d⟩,
      ⟨0, 3, extendPacket3 0x552f0000⟩,
      ⟨0, 4, extendPacket3 0x22270000⟩,
      ⟨0, 5, extendPacket3 0x89908993e8a0000⟩,
      ⟨0, 6, extendPacket3 0x2587258700000000⟩,
      ⟨1, 2, extendPacket3 0x631c631c44277708⟩,
      ⟨1, 3, extendPacket3 0x4427355a⟩,
      ⟨1, 4, extendPacket3 0x42260000⟩,
      ⟨1, 5, extendPacket3 0x409a409a06010000⟩,
      ⟨1, 6, extendPacket3 0x2207220700000000⟩,
      ⟨2, 3, extendPacket3 0x213a0601⟩,
      ⟨2, 6, extendPacket3 0x601060100000000⟩,
      ⟨3, 4, extendPacket3 0x22270000⟩,
      ⟨3, 5, extendPacket3 0x22270000⟩,
      ⟨4, 5, extendPacket3 0xa250000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x20002002a0005, extendPacket3 0x1a001a001c001a, extendPacket3 0x2222222201860505⟩,
      ⟨extendPacket3 0xa000a001f0021, extendPacket3 0x1e001e003f002a, extendPacket3 0x10a410a404830505⟩,
      ⟨extendPacket3 0x9000900050005, extendPacket3 0x4d004d0053001a, extendPacket3 0x285028505050000⟩,
      ⟨extendPacket3 0x30003002a0005, extendPacket3 0x530053001c001a, extendPacket3 0x3003300300000000⟩], [
      ⟨0, 1, extendPacket3 0x209b209b66000000⟩,
      ⟨0, 2, extendPacket3 0x1089108901810000⟩,
      ⟨0, 3, extendPacket3 0x1c8d1c8d413b0000⟩,
      ⟨0, 4, extendPacket3 0x18101810ba40000⟩,
      ⟨0, 5, extendPacket3 0x25a70000⟩,
      ⟨0, 6, extendPacket3 0x1688168801810000⟩,
      ⟨1, 2, extendPacket3 0x29c029c07800000⟩,
      ⟨1, 3, extendPacket3 0x2207220724261688⟩,
      ⟨1, 4, extendPacket3 0xa250181⟩,
      ⟨1, 5, extendPacket3 0xf4d⟩,
      ⟨1, 6, extendPacket3 0x2207220706010000⟩,
      ⟨2, 3, extendPacket3 0x601060100000601⟩,
      ⟨2, 4, extendPacket3 0x1f101f1031d0601⟩,
      ⟨2, 5, extendPacket3 0x1810000⟩,
      ⟨2, 6, extendPacket3 0x4ed04ed00000000⟩,
      ⟨3, 4, extendPacket3 0x29c029c029c1215⟩,
      ⟨3, 5, extendPacket3 0x222708cd⟩,
      ⟨3, 6, extendPacket3 0xa050a0500000000⟩,
      ⟨4, 6, extendPacket3 0x29c0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3328
