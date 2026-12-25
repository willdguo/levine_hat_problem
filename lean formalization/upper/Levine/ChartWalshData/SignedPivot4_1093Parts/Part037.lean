import Levine.ChartWalshData.SignedPivot4_1093Parts.Part036

namespace Levine.ChartWalshPrice.SignedPivot4_1093

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 2 0

def packet5 : Section.Packet :=
  ⟨2, masks 8 2 [0x6c006c0021002a], 7, ![
    ⟨extendPacket5 0xb900b9009200b9, extendPacket5 0x8100814c620081⟩,
    ⟨extendPacket5 0xf200f2004400ac, extendPacket5 0x492249227d682da8⟩,
    ⟨extendPacket5 0x240024008800f2, extendPacket5 0x7828782855804922⟩,
    ⟨extendPacket5 0x10001000100010, extendPacket5 0x4000400040004⟩,
    ⟨extendPacket5 0xc800c800310040, extendPacket5 0x5090509055010510⟩,
    ⟨extendPacket5 0x600060004000e8, extendPacket5 0x5400540051050c0⟩,
    ⟨extendPacket5 0x80008000800080, extendPacket5 0x2a002a002a002a00⟩], [
    ⟨16, [
      ⟨extendPacket5 0xb800b80088000a, extendPacket5 0x3800380004002c, extendPacket5 0x1414141455001122⟩,
      ⟨extendPacket5 0x10001002b001f, extendPacket5 0x3900390015002f, extendPacket5 0x5500550c21140a⟩,
      ⟨extendPacket5 0x290029000e00bd, extendPacket5 0x490049002f0033, extendPacket5 0x28052805410a0078⟩,
      ⟨extendPacket5 0xb400b4002f0001, extendPacket5 0x4c004c00370039, extendPacket5 0x4224422430030550⟩,
      ⟨extendPacket5 0xd000d0025000a, extendPacket5 0x4d004d003a002c, extendPacket5 0x2a802a828280000⟩,
      ⟨extendPacket5 0x6c006c0088000a, extendPacket5 0x5400540004002c, extendPacket5 0x2a802a800000000⟩,
      ⟨extendPacket5 0x1200120088000a, extendPacket5 0x6200620004002c, extendPacket5 0x6600660000000000⟩,
      ⟨extendPacket5 0x200020088000a, extendPacket5 0x6a006a0004002c, extendPacket5 0x66006600000000⟩,
      ⟨extendPacket5 0x2600260088000a, extendPacket5 0x6e006e0004002c, extendPacket5 0x1806180600000000⟩], [
      ⟨0, 1, extendPacket5 0x16801687d280130⟩,
      ⟨0, 2, extendPacket5 0x220822080a204042⟩,
      ⟨0, 3, extendPacket5 0x4aab0000⟩,
      ⟨0, 4, extendPacket5 0x91009105020000⟩,
      ⟨0, 5, extendPacket5 0x1d301d34fa95002⟩,
      ⟨0, 6, extendPacket5 0xa9b0a9b00000000⟩,
      ⟨1, 2, extendPacket5 0x222222222208002a⟩,
      ⟨1, 3, extendPacket5 0x41584158239101f9⟩,
      ⟨1, 4, extendPacket5 0x5a085a0810890418⟩,
      ⟨1, 5, extendPacket5 0x4470447005021040⟩,
      ⟨1, 6, extendPacket5 0xa200a2000000000⟩,
      ⟨2, 3, extendPacket5 0x323a323a00000000⟩,
      ⟨2, 4, extendPacket5 0x5028502800000528⟩,
      ⟨2, 5, extendPacket5 0x3210321000000000⟩,
      ⟨2, 6, extendPacket5 0xa200a2000000000⟩,
      ⟨3, 4, extendPacket5 0x108910890000011a⟩,
      ⟨3, 5, extendPacket5 0x5020502000000c9⟩,
      ⟨4, 5, extendPacket5 0x14c914c910890000⟩,
      ⟨4, 6, extendPacket5 0x1a831a8300000000⟩,
      ⟨5, 6, extendPacket5 0xe4a0e4a00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xb700b700310015, extendPacket5 0x1f001f00100003, extendPacket5 0x2112211255002409⟩,
      ⟨extendPacket5 0x1f001f00b7000b, extendPacket5 0x2f002f003b0015, extendPacket5 0x30483048410a0483⟩,
      ⟨extendPacket5 0x1100110008001e, extendPacket5 0x31003100440016, extendPacket5 0x414141411e00208a⟩,
      ⟨extendPacket5 0xa400a400160015, extendPacket5 0x44004400630003, extendPacket5 0x502850280a0a0000⟩,
      ⟨extendPacket5 0x3000300310015, extendPacket5 0x53005300100003, extendPacket5 0x33003300000000⟩], [
      ⟨0, 1, extendPacket5 0x40a140a1441022eb⟩,
      ⟨0, 2, extendPacket5 0x10181018000000e3⟩,
      ⟨0, 3, extendPacket5 0x408b0000⟩,
      ⟨0, 4, extendPacket5 0x2a00c9⟩,
      ⟨0, 5, extendPacket5 0x91009145890000⟩,
      ⟨0, 6, extendPacket5 0x9100910ebb0000⟩,
      ⟨1, 2, extendPacket5 0x2a002a141223db⟩,
      ⟨1, 3, extendPacket5 0x2a002a01990000⟩,
      ⟨1, 4, extendPacket5 0x11e111e1143827e9⟩,
      ⟨1, 5, extendPacket5 0x4158415805020000⟩,
      ⟨1, 6, extendPacket5 0x401a401a1aa90000⟩,
      ⟨2, 3, extendPacket5 0x2a002a00000000⟩,
      ⟨2, 4, extendPacket5 0x6212621200000528⟩,
      ⟨2, 5, extendPacket5 0x234a234a00000000⟩,
      ⟨2, 6, extendPacket5 0x101810180a0a0000⟩,
      ⟨3, 4, extendPacket5 0x1018101800000000⟩,
      ⟨3, 5, extendPacket5 0x142014200000000⟩,
      ⟨4, 5, extendPacket5 0x11cb11cb00000000⟩,
      ⟨4, 6, extendPacket5 0x91009100000000⟩,
      ⟨5, 6, extendPacket5 0xa0a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x2b002b001200bc, extendPacket5 0x2300230041000a, extendPacket5 0xc210c2106602828⟩,
      ⟨extendPacket5 0xb600b6001800b2, extendPacket5 0x260026004c0014, extendPacket5 0x244224421e004830⟩,
      ⟨extendPacket5 0xf000f000c000e, extendPacket5 0x2700270066001e, extendPacket5 0x4b004b00786018⟩,
      ⟨extendPacket5 0x250025000600bc, extendPacket5 0x3d003d006b000a, extendPacket5 0x2828282818180000⟩], [
      ⟨0, 1, extendPacket5 0x2a002a3de90000⟩,
      ⟨0, 2, extendPacket5 0x22b322b305480000⟩,
      ⟨0, 3, extendPacket5 0xe910000⟩,
      ⟨0, 5, extendPacket5 0x44004400ef10000⟩,
      ⟨0, 6, extendPacket5 0x22080000⟩,
      ⟨1, 2, extendPacket5 0x79687968113a6d68⟩,
      ⟨1, 3, extendPacket5 0xa200a2001990b10⟩,
      ⟨1, 4, extendPacket5 0x5a085a0800002918⟩,
      ⟨1, 5, extendPacket5 0x5020000⟩,
      ⟨2, 3, extendPacket5 0x2208220800004068⟩,
      ⟨2, 4, extendPacket5 0x62a962a900000528⟩,
      ⟨2, 5, extendPacket5 0x502050211100000⟩,
      ⟨2, 6, extendPacket5 0xa0a0000⟩,
      ⟨3, 4, extendPacket5 0x11a⟩,
      ⟨3, 5, extendPacket5 0x1990000⟩,
      ⟨3, 6, extendPacket5 0xa0a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x390039000a0005, extendPacket5 0x410041000d000b, extendPacket5 0x2a802a8019802828⟩,
      ⟨extendPacket5 0x1d001d001e001b, extendPacket5 0x4500450027001d, extendPacket5 0x5280528001984830⟩,
      ⟨extendPacket5 0x270027001400b7, extendPacket5 0x570057002a001f, extendPacket5 0x4803480318186018⟩,
      ⟨extendPacket5 0x130013000a0005, extendPacket5 0x5b005b000d000b, extendPacket5 0x3003300300000000⟩], [
      ⟨0, 1, extendPacket5 0x1e180000⟩,
      ⟨0, 2, extendPacket5 0x9100910f080000⟩,
      ⟨0, 3, extendPacket5 0x91009100000000⟩,
      ⟨0, 5, extendPacket5 0xbb90000⟩,
      ⟨1, 2, extendPacket5 0x50025002158b6d68⟩,
      ⟨1, 3, extendPacket5 0x2a002a01990000⟩,
      ⟨1, 4, extendPacket5 0xa200a2000002918⟩,
      ⟨1, 5, extendPacket5 0x10a30000⟩,
      ⟨1, 6, extendPacket5 0x2828282800000000⟩,
      ⟨2, 3, extendPacket5 0x2222222201990000⟩,
      ⟨2, 4, extendPacket5 0x7220722000000528⟩,
      ⟨2, 5, extendPacket5 0x1990000⟩,
      ⟨2, 6, extendPacket5 0xa200a2000000000⟩,
      ⟨3, 4, extendPacket5 0x1089108900000000⟩,
      ⟨3, 5, extendPacket5 0x1990000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x240024001a001a, extendPacket5 0x4000400050024, extendPacket5 0x78007800186010c2⟩,
      ⟨extendPacket5 0x1e001e0004000f, extendPacket5 0x16001600220027, extendPacket5 0x6180618018600483⟩,
      ⟨extendPacket5 0x2a002a001a0011, extendPacket5 0x1a001a00050031, extendPacket5 0x1980198000001441⟩], [
      ⟨0, 1, extendPacket5 0x1fe100e3⟩,
      ⟨0, 2, extendPacket5 0xf6800e3⟩,
      ⟨0, 4, extendPacket5 0xc9⟩,
      ⟨0, 5, extendPacket5 0xa401040⟩,
      ⟨1, 2, extendPacket5 0x29402940141201d3⟩,
      ⟨1, 3, extendPacket5 0xb480b4800000000⟩,
      ⟨1, 4, extendPacket5 0x5a085a08000005e1⟩,
      ⟨1, 5, extendPacket5 0x10a30000⟩,
      ⟨2, 4, extendPacket5 0x3281328100000528⟩,
      ⟨2, 5, extendPacket5 0x1040⟩,
      ⟨3, 4, extendPacket5 0x1089108900000000⟩,
      ⟨4, 5, extendPacket5 0x1040⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xe000e00b300b6, extendPacket5 0x1e001e00190026, extendPacket5 0x2112211218603048⟩,
      ⟨extendPacket5 0xba00ba00bd0004, extendPacket5 0x52005200360032, extendPacket5 0x2112211218606018⟩,
      ⟨extendPacket5 0xe000e00b300b8, extendPacket5 0x1e001e00190038, extendPacket5 0x5050⟩], [
      ⟨0, 1, extendPacket5 0x1fe10000⟩,
      ⟨0, 2, extendPacket5 0xf680000⟩,
      ⟨0, 3, extendPacket5 0xa400000⟩,
      ⟨0, 5, extendPacket5 0xa400000⟩,
      ⟨1, 2, extendPacket5 0x7942794214126748⟩,
      ⟨1, 3, extendPacket5 0x142014210a30130⟩,
      ⟨1, 4, extendPacket5 0x5028502800002338⟩,
      ⟨1, 5, extendPacket5 0x10a31040⟩,
      ⟨1, 6, extendPacket5 0x296a296a00000000⟩,
      ⟨2, 3, extendPacket5 0x3210321000004068⟩,
      ⟨2, 4, extendPacket5 0x4030403000000528⟩,
      ⟨2, 5, extendPacket5 0x1040⟩,
      ⟨2, 6, extendPacket5 0x3830383000000000⟩,
      ⟨3, 4, extendPacket5 0x101810180000011a⟩,
      ⟨3, 5, extendPacket5 0x1040⟩,
      ⟨4, 5, extendPacket5 0x1040⟩,
      ⟨4, 6, extendPacket5 0x1018101800000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1093
