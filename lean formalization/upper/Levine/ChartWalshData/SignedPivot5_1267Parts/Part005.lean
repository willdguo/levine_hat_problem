import Levine.ChartWalshData.SignedPivot5_1267Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_1267

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 1267 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1267


namespace Levine.ChartWalshPrice.SignedPivot5_1267

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1267 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 9 3 [0x1110111017701340114015701550175, 0x2c002c015b01180138017b01790159], 7, ![
    ⟨extendPacket0 0x17a017a015101510151015100fa017a, extendPacket0 0x5882588214011401140114011e825882⟩,
    ⟨extendPacket0 0x24002400fa00fa017a017a01510151, extendPacket0 0x784878481e821e825882588214011401⟩,
    ⟨extendPacket0 0xd100d1019001900190019001900190, extendPacket0 0x52015201460446044604460446044604⟩,
    ⟨extendPacket0 0x40004000240024004001c001c00024, extendPacket0 0x500050784878480050465046507848⟩,
    ⟨extendPacket0 0xe800e800e8004000e801a401a400e8, extendPacket0 0x78e078e078e0005078e03e483e4878e0⟩,
    ⟨extendPacket0 0x800080008000800080008000800080, extendPacket0 0x7000700070007000700070007000700⟩,
    ⟨extendPacket0 0x190019001c0016801a40168016801c0, extendPacket0 0x4604460446503ee03e483ee03ee04650⟩], [
    ⟨16, [
      ⟨extendPacket0 0x11e011e00c10024002b00c101fb002b, extendPacket0 0xb000b0005000800030005000f0003, extendPacket0 0x208a208a500548484c80500508c44803⟩,
      ⟨extendPacket0 0x1f601f60182006400c10101015e0024, extendPacket0 0x1b001b001600180005000d00110008, extendPacket0 0x186018600066181850051414208a4848⟩,
      ⟨extendPacket0 0xc000c0000d010e01110064000f000f, extendPacket0 0x280028001d001e000900180013000b, extendPacket0 0x550055010a4001e1441601834cb004b⟩,
      ⟨extendPacket0 0x11001101f50041006b011e007a002b, extendPacket0 0x2c002c00290025000b001a00210003, extendPacket0 0x11111111414150050891208a19800000⟩,
      ⟨extendPacket0 0x4c004c010f010f01fb004f0041002b, extendPacket0 0x320032002b002b000f001b00260003, extendPacket0 0x2a802a80483004b0055048305050000⟩,
      ⟨extendPacket0 0x28002800650024002b00c101fb002b, extendPacket0 0x380038002d000800030005000f0003, extendPacket0 0x66006600050500000000000000000000⟩,
      ⟨extendPacket0 0x3b003b00c10024002b00c101fb002b, extendPacket0 0x4500450005000800030005000f0003, extendPacket0 0x48034803000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x208a208a1b170e2b0000509f1b3f5500⟩,
      ⟨0, 2, extendPacket0 0x102b102b153c460d0000102b1d9c0601⟩,
      ⟨0, 3, extendPacket0 0x402f402f0d451879102b10530888583f⟩,
      ⟨0, 4, extendPacket0 0x40f540f5153c150c0000105313150000⟩,
      ⟨0, 5, extendPacket0 0x408d408d06010000000000001b9d0000⟩,
      ⟨0, 6, extendPacket0 0x82a082a00000000000000000000036c⟩,
      ⟨1, 2, extendPacket0 0x1b041b04139f1d26560c5500102b0000⟩,
      ⟨1, 3, extendPacket0 0x82a082a1ea200000888484403461879⟩,
      ⟨1, 4, extendPacket0 0x28d828d80de70e530000706d256f0000⟩,
      ⟨1, 5, extendPacket0 0x2028202806a3102b00000000053f0000⟩,
      ⟨1, 6, extendPacket0 0x374000000000000⟩,
      ⟨2, 3, extendPacket0 0x37d037d4352485e0575033c03460000⟩,
      ⟨2, 4, extendPacket0 0x135613560000035e0000060100000000⟩,
      ⟨2, 5, extendPacket0 0x152f152f0316400c00000000033e0000⟩,
      ⟨2, 6, extendPacket0 0x452b452b000000000000000000000000⟩,
      ⟨3, 4, extendPacket0 0xa200a208f0000000000b1603460000⟩,
      ⟨3, 5, extendPacket0 0x404400780000000000000000⟩,
      ⟨4, 5, extendPacket0 0x6790679000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x240024003b01110041004100c10002, extendPacket0 0x20002000700110025002500060015, extendPacket0 0x78007800048314415500550050050606⟩,
      ⟨extendPacket0 0x640064002400c0006a0011003b0026, extendPacket0 0xa000a00080030002600290007001d, extendPacket0 0x1818181830480550018641414c800606⟩,
      ⟨extendPacket0 0x390039001f003a00c0003a006b0002, extendPacket0 0x140014000f00320028002a000b0015, extendPacket0 0x20c120c1108910c2055010c208910000⟩,
      ⟨extendPacket0 0x1d001d0012001e0150010f01010002, extendPacket0 0x1600160012003a002c0033000e0015, extendPacket0 0x40a140a1244221124114048314140000⟩,
      ⟨extendPacket0 0x8c008c003b0039002a004100c10002, extendPacket0 0x1a001a00070041002e002500060015, extendPacket0 0x780078000020c110c2000000000000⟩], [
      ⟨0, 1, extendPacket0 0x18011801031608885500509f06011d14⟩,
      ⟨0, 2, extendPacket0 0x50045004162a00000000432a5b890601⟩,
      ⟨0, 3, extendPacket0 0x18011801102b3d76000006011b9d1053⟩,
      ⟨0, 4, extendPacket0 0x48054805000005270000054500000000⟩,
      ⟨0, 5, extendPacket0 0x1526000000000000⟩,
      ⟨0, 6, extendPacket0 0x55f000000000000036c⟩,
      ⟨1, 2, extendPacket0 0x30033003082a0000050d5500102b0000⟩,
      ⟨1, 3, extendPacket0 0x30d9360250af50e706011d14⟩,
      ⟨1, 4, extendPacket0 0x28d828d8051705fd000000a200000000⟩,
      ⟨1, 5, extendPacket0 0x1d845301000000000000⟩,
      ⟨1, 6, extendPacket0 0x5850374000000000000⟩,
      ⟨2, 3, extendPacket0 0x82a000005750601033e0314⟩,
      ⟨2, 4, extendPacket0 0x780078000000000000000000000000⟩,
      ⟨2, 5, extendPacket0 0x452b432a00000000⟩,
      ⟨3, 4, extendPacket0 0x780078205020500000000000000000⟩,
      ⟨3, 5, extendPacket0 0x2b240000432a00000000⟩,
      ⟨3, 6, extendPacket0 0x20500000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x15e015e002900c10029002b00340029, extendPacket0 0x30003001500050015000300140016, extendPacket0 0x208a208a0285500520c1480348480285⟩,
      ⟨extendPacket0 0x10301030036003b000200340064000d, extendPacket0 0x1d001d001a0007001600140018001e, extendPacket0 0x300330031e004c806060484818180285⟩,
      ⟨extendPacket0 0x1fa01fa007a001f01f9001f00110029, extendPacket0 0x2100210022000f00190017002a0016, extendPacket0 0x198019801980108940a1004b50500000⟩,
      ⟨extendPacket0 0x350035004101f40029002b00340029, extendPacket0 0x2e002e0025001c0015000300140016, extendPacket0 0x909090905050c0c0000000000000000⟩], [
      ⟨0, 1, extendPacket0 0xda00da1db4180140841d3c15141d14⟩,
      ⟨0, 2, extendPacket0 0x402f402f162a150c102b530155000601⟩,
      ⟨0, 3, extendPacket0 0x82a082a0852102b102b03444b0010f1⟩,
      ⟨0, 4, extendPacket0 0x85208521053000020f2102b13150000⟩,
      ⟨0, 5, extendPacket0 0xb8d0b8d051700000000000018010000⟩,
      ⟨0, 6, extendPacket0 0x5301530100000000000000000000036c⟩,
      ⟨1, 2, extendPacket0 0x2b7f2b7f1089550053015d2a55000000⟩,
      ⟨1, 3, extendPacket0 0x202820281e000e89500d000000781801⟩,
      ⟨1, 4, extendPacket0 0x280228020e8906012028586f00000000⟩,
      ⟨1, 5, extendPacket0 0xb2f0b2f1bb500000000000000000000⟩,
      ⟨1, 6, extendPacket0 0x374000000000000⟩,
      ⟨2, 3, extendPacket0 0x132e132e0000032600000000432a0314⟩,
      ⟨2, 4, extendPacket0 0x105310530316032600a200004b780000⟩,
      ⟨2, 5, extendPacket0 0x152f152f031600000000000000000000⟩,
      ⟨2, 6, extendPacket0 0x55005500000000000000000000000000⟩,
      ⟨3, 4, extendPacket0 0x82a00a2000000780000⟩,
      ⟨3, 5, extendPacket0 0x3050305000000000000000040140000⟩,
      ⟨4, 5, extendPacket0 0x8520000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x510051006801f5006901f401f401fa, extendPacket0 0x24002400300029001d001c001c0021, extendPacket0 0x55005500198009092a801e0018181980⟩,
      ⟨extendPacket0 0x10f010f01f80065004201fa010e006a, extendPacket0 0x2700270034002d001e0022001d0025, extendPacket0 0x348034801980090966000780001e1980⟩,
      ⟨extendPacket0 0x680068006801f501fa006a002a01fa, extendPacket0 0x3000300030002900220026002d0021, extendPacket0 0x61806180000000004c80198018060000⟩], [
      ⟨0, 1, extendPacket0 0x28a028a0000000005d88000000000000⟩,
      ⟨0, 2, extendPacket0 0x8880888162a06015500162a4b000888⟩,
      ⟨0, 3, extendPacket0 0x1526000040140000⟩,
      ⟨0, 4, extendPacket0 0x588c588c00000000350e00001b3f0000⟩,
      ⟨0, 5, extendPacket0 0x6010601162a162a162a162a102b5015⟩,
      ⟨0, 6, extendPacket0 0x53015301000000000000000000000000⟩,
      ⟨1, 2, extendPacket0 0x3b543b540e8906015d8816880000162a⟩,
      ⟨1, 3, extendPacket0 0x5885180100000000⟩,
      ⟨1, 4, extendPacket0 0x280228020000000078d5180100000000⟩,
      ⟨1, 5, extendPacket0 0x60106011e001e005885483c0000162a⟩,
      ⟨1, 6, extendPacket0 0x374000000000000⟩,
      ⟨2, 3, extendPacket0 0x82a0000060100000000⟩,
      ⟨2, 4, extendPacket0 0x1356135600000000000006010b140000⟩,
      ⟨2, 5, extendPacket0 0x5040504432a432a0000432a4014452b⟩,
      ⟨2, 6, extendPacket0 0x55005500000000000000000000000000⟩,
      ⟨3, 5, extendPacket0 0x4816482600000000406c0000⟩,
      ⟨4, 5, extendPacket0 0x3050305000000000000000008520000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1267


namespace Levine.ChartWalshPrice.SignedPivot5_1267

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 1267 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 1267 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1267


namespace Levine.ChartWalshPrice.SignedPivot5_1267

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 1267 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1267
