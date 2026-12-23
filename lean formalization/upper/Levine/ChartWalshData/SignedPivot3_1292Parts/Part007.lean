import Levine.ChartWalshData.SignedPivot3_1292Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_1292

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 2 0

def packet3 : Section.Packet :=
  ⟨2, masks 7 2 [0x14006b0059005b], 6, ![
    ⟨extendPacket3 0x41001900720011, extendPacket3 0x65412a8157025501⟩,
    ⟨extendPacket3 0x22003c003c003c, extendPacket3 0x6742068806880688⟩,
    ⟨extendPacket3 0x8007a0011007a, extendPacket3 0x7f80288255012882⟩,
    ⟨extendPacket3 0x20002800200020, extendPacket3 0x1247ea401240124⟩,
    ⟨extendPacket3 0x34006000680068, extendPacket3 0x790831304eb04eb0⟩,
    ⟨extendPacket3 0x60005800500050, extendPacket3 0x31304fc030403040⟩], [
    ⟨16, [
      ⟨extendPacket3 0x2a0025005f000d, extendPacket3 0x600030007000b, extendPacket3 0x10c2240904831221⟩,
      ⟨extendPacket3 0x60005f00060003, extendPacket3 0x200007001b0015, extendPacket3 0x3030048306061221⟩,
      ⟨extendPacket3 0x3000d000f000d, extendPacket3 0x23000b0027000b, extendPacket3 0x33108920c10000⟩,
      ⟨extendPacket3 0xb00600002000d, extendPacket3 0x2700100029000b, extendPacket3 0x891303022440000⟩,
      ⟨extendPacket3 0x10003005f000d, extendPacket3 0x2900150007000b, extendPacket3 0x55003300000000⟩,
      ⟨extendPacket3 0x90025005f000d, extendPacket3 0x2d00030007000b, extendPacket3 0x2805000000000000⟩], [
      ⟨0, 1, extendPacket3 0x35e2017060115c7⟩,
      ⟨0, 2, extendPacket3 0x23860000021a155d⟩,
      ⟨0, 3, extendPacket3 0x20d83003041b1041⟩,
      ⟨0, 4, extendPacket3 0xfb070615c7⟩,
      ⟨0, 5, extendPacket3 0x34000000000000⟩,
      ⟨1, 2, extendPacket3 0x1853048307060601⟩,
      ⟨1, 3, extendPacket3 0x32910db010703b3⟩,
      ⟨1, 4, extendPacket3 0x601⟩,
      ⟨1, 5, extendPacket3 0x43000022c20000⟩,
      ⟨2, 3, extendPacket3 0x1b0d000000000131⟩,
      ⟨2, 4, extendPacket3 0xfb00000000⟩,
      ⟨2, 5, extendPacket3 0x1098000021470000⟩,
      ⟨3, 4, extendPacket3 0x3003010701ab⟩,
      ⟨3, 5, extendPacket3 0x1098000021470000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x80019000d000e, extendPacket3 0x40001000e001e, extendPacket3 0x1e002a8040a1410a⟩,
      ⟨extendPacket3 0x2000e00540007, extendPacket3 0xa001e00120027, extendPacket3 0x60661804830410a⟩,
      ⟨extendPacket3 0xa0064000b000e, extendPacket3 0xe00220015001e, extendPacket3 0x1806484808910000⟩,
      ⟨extendPacket3 0x80007000d000e, extendPacket3 0x40027000e001e, extendPacket3 0x34800000000⟩], [
      ⟨0, 1, extendPacket3 0x51c2e9e0601009a⟩,
      ⟨0, 2, extendPacket3 0x145820d847150586⟩,
      ⟨0, 3, extendPacket3 0x52824a041204120⟩,
      ⟨0, 4, extendPacket3 0x20ec4ab54120⟩,
      ⟨0, 5, extendPacket3 0x10ac0b5a00004114⟩,
      ⟨1, 2, extendPacket3 0x1b4e024d06010c91⟩,
      ⟨1, 3, extendPacket3 0x9a⟩,
      ⟨1, 4, extendPacket3 0xa920888⟩,
      ⟨1, 5, extendPacket3 0x9a⟩,
      ⟨2, 3, extendPacket3 0x1b0d4070013301ab⟩,
      ⟨2, 4, extendPacket3 0x164091700ae⟩,
      ⟨2, 5, extendPacket3 0x1500000009a⟩,
      ⟨3, 4, extendPacket3 0x408b01ab0000⟩,
      ⟨3, 5, extendPacket3 0x412000000000⟩,
      ⟨4, 5, extendPacket3 0x1ab00000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x4300460011002a, extendPacket3 0xb000600040024, extendPacket3 0x3030a0a550010c2⟩,
      ⟨extendPacket3 0x3400450009000a, extendPacket3 0x100013003c002c, extendPacket3 0x7800090902851860⟩,
      ⟨extendPacket3 0x7d001a004e0004, extendPacket3 0x15001400030032, extendPacket3 0x42091980410a0078⟩,
      ⟨extendPacket3 0x140026002d0009, extendPacket3 0x18001600060039, extendPacket3 0x28281212108902d0⟩,
      ⟨extendPacket3 0x55004800520046, extendPacket3 0x19001800090006, extendPacket3 0x9244c8006060a0a⟩,
      ⟨extendPacket3 0x3600510011002a, extendPacket3 0x1a001900040024, extendPacket3 0x1806441100000000⟩], [
      ⟨0, 1, extendPacket3 0x19f00cf524a1640⟩,
      ⟨0, 2, extendPacket3 0x50130000440825c4⟩,
      ⟨0, 3, extendPacket3 0x21476ca307061458⟩,
      ⟨0, 4, extendPacket3 0x8cb2bb60000051c⟩,
      ⟨0, 5, extendPacket3 0x10ac000000002042⟩,
      ⟨1, 2, extendPacket3 0x1b0d0888031d069b⟩,
      ⟨1, 3, extendPacket3 0x1dc185302820601⟩,
      ⟨1, 4, extendPacket3 0x43019f02820ebd⟩,
      ⟨1, 5, extendPacket3 0x2821259⟩,
      ⟨2, 3, extendPacket3 0x121a0000010709b9⟩,
      ⟨2, 4, extendPacket3 0x31d019f01070000⟩,
      ⟨2, 5, extendPacket3 0x1070812⟩,
      ⟨3, 4, extendPacket3 0x88820d801070131⟩,
      ⟨3, 5, extendPacket3 0x1070000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x5f000a00680054, extendPacket3 0x17002c00100012, extendPacket3 0x483006648304830⟩,
      ⟨extendPacket3 0x4100040045001c, extendPacket3 0x100320016000a, extendPacket3 0x414148300c210780⟩,
      ⟨extendPacket3 0x22000900480066, extendPacket3 0x200390018000e, extendPacket3 0x244202d007802d00⟩,
      ⟨extendPacket3 0x6b002800740068, extendPacket3 0x70008001a0010, extendPacket3 0x61804c80411404b0⟩,
      ⟨extendPacket3 0x5f005200590012, extendPacket3 0x17000c001c0014, extendPacket3 0x60602856600⟩], [
      ⟨0, 1, extendPacket3 0x41570cc444904114⟩,
      ⟨0, 2, extendPacket3 0x654f0000051c4408⟩,
      ⟨0, 3, extendPacket3 0x2c2847210000⟩,
      ⟨0, 4, extendPacket3 0x4832bb600ac0000⟩,
      ⟨0, 5, extendPacket3 0xb5a00000000⟩,
      ⟨1, 2, extendPacket3 0x430cc403852e51⟩,
      ⟨1, 3, extendPacket3 0x480302b603b3⟩,
      ⟨1, 4, extendPacket3 0x282003408100a90⟩,
      ⟨2, 3, extendPacket3 0x27901072961⟩,
      ⟨2, 4, extendPacket3 0x282000008242864⟩,
      ⟨2, 5, extendPacket3 0xcf00000000⟩,
      ⟨3, 4, extendPacket3 0x61f800980000⟩,
      ⟨3, 5, extendPacket3 0x411400000000⟩,
      ⟨4, 5, extendPacket3 0xcf00000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x61003100720011, extendPacket3 0x9000900010001, extendPacket3 0x4444500555005500⟩,
      ⟨extendPacket3 0x280014001c0031, extendPacket3 0xc000a000a0009, extendPacket3 0x4c80502805285005⟩,
      ⟨extendPacket3 0x69004b0031005a, extendPacket3 0xd000d000c000c, extendPacket3 0x8c440a150050186⟩,
      ⟨extendPacket3 0x61006e007f004b, extendPacket3 0x9000e000f000d, extendPacket3 0x408c002d0483⟩], [
      ⟨0, 1, extendPacket3 0xcc4051c0000⟩,
      ⟨0, 2, extendPacket3 0x5dc4024d534d0483⟩,
      ⟨0, 3, extendPacket3 0x1e8146c5064554c⟩,
      ⟨0, 5, extendPacket3 0x10ac000000000000⟩,
      ⟨1, 2, extendPacket3 0x24d031d0000⟩,
      ⟨1, 3, extendPacket3 0x2c1186701070000⟩,
      ⟨2, 3, extendPacket3 0x31d003405280105⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x49006d0004002d, extendPacket3 0x5001b00320003, extendPacket3 0xa41210c48305280⟩,
      ⟨extendPacket3 0x750032006e006b, extendPacket3 0x11001c000b0005, extendPacket3 0x1441600650281980⟩,
      ⟨extendPacket3 0x16002b00260057, extendPacket3 0x12001d00130007, extendPacket3 0x1e00480318184b00⟩,
      ⟨extendPacket3 0x4900170004002d, extendPacket3 0x5001f00320003, extendPacket3 0x90900000000⟩], [
      ⟨0, 1, extendPacket3 0x51c201703851144⟩,
      ⟨0, 2, extendPacket3 0x1259225a00005050⟩,
      ⟨0, 3, extendPacket3 0x404450500000⟩,
      ⟨0, 4, extendPacket3 0x91700005bf10000⟩,
      ⟨0, 5, extendPacket3 0x41140000⟩,
      ⟨1, 2, extendPacket3 0x1b0d024d00000a90⟩,
      ⟨1, 3, extendPacket3 0x84701ab0000⟩,
      ⟨1, 4, extendPacket3 0x2c10000022e0000⟩,
      ⟨2, 3, extendPacket3 0x3400000000⟩,
      ⟨2, 4, extendPacket3 0x917016400000000⟩,
      ⟨3, 4, extendPacket3 0x1ab0000⟩,
      ⟨3, 5, extendPacket3 0x1330000⟩,
      ⟨4, 5, extendPacket3 0x8100000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x4b007700430077, extendPacket3 0xf000f000d000f, extendPacket3 0x4803122103031221⟩,
      ⟨extendPacket3 0x570079001a0079, extendPacket3 0x13001100110011, extendPacket3 0x909111111221221⟩,
      ⟨extendPacket3 0x1e005c00790077, extendPacket3 0x1600120014000f, extendPacket3 0x410a033012210000⟩], [
      ⟨0, 1, extendPacket3 0x2820847000015c7⟩,
      ⟨0, 2, extendPacket3 0x31d024d1043155d⟩,
      ⟨0, 3, extendPacket3 0x408b0279021a1041⟩,
      ⟨0, 4, extendPacket3 0x408b031d022e15c7⟩,
      ⟨1, 2, extendPacket3 0x601⟩,
      ⟨1, 3, extendPacket3 0x2821853000003b3⟩,
      ⟨1, 4, extendPacket3 0x282015000000601⟩,
      ⟨2, 3, extendPacket3 0xa0a102001330131⟩,
      ⟨2, 4, extendPacket3 0xa0a000001070000⟩,
      ⟨3, 4, extendPacket3 0x1020000001ab⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1292


namespace Levine.ChartWalshPrice.SignedPivot3_1292

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 1292 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1292 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1292


namespace Levine.ChartWalshPrice.SignedPivot3_1292

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 1292 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1292


namespace Levine.ChartWalshPrice.SignedPivot3_1292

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

end Levine.ChartWalshPrice.SignedPivot3_1292
