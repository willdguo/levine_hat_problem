import Levine.ChartWalshData.SignedPivot4_4892Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_4892

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4892 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4892 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4892


namespace Levine.ChartWalshPrice.SignedPivot4_4892

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 4892 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4892


namespace Levine.ChartWalshPrice.SignedPivot4_4892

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

end Levine.ChartWalshPrice.SignedPivot4_4892


namespace Levine.ChartWalshPrice.SignedPivot4_4892

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0xc900f400fb00ee], 7, ![
    ⟨extendPacket1 0xe2005100990099, extendPacket1 0x7322530138813881⟩,
    ⟨extendPacket1 0x340062003400e2, extendPacket1 0x7928616279287322⟩,
    ⟨extendPacket1 0x5100c800e20034, extendPacket1 0x53016b8073227928⟩,
    ⟨extendPacket1 0x6800a000a000a0, extendPacket1 0x7884130413041304⟩,
    ⟨extendPacket1 0x780030007800b0, extendPacket1 0x7890015078901310⟩,
    ⟨extendPacket1 0x4800b400480048, extendPacket1 0x79c06b6879c079c0⟩,
    ⟨extendPacket1 0xc000c000c000c0, extendPacket1 0x1400140014001400⟩], [
    ⟨16, [
      ⟨extendPacket1 0xd600c8004200d6, extendPacket1 0x30004000c0006, extendPacket1 0xa0a2a8060060a0a⟩,
      ⟨extendPacket1 0x8700d6000e0042, extendPacket1 0x70022001e000a, extendPacket1 0x9090a0a210c6006⟩,
      ⟨extendPacket1 0x8a008700d1000d, extendPacket1 0x900230021000d, extendPacket1 0x924480341414224⟩,
      ⟨extendPacket1 0x19001400070084, extendPacket1 0x24002800270014, extendPacket1 0xa412828004b2828⟩,
      ⟨extendPacket1 0xc2008d004200d6, extendPacket1 0x29002d000c0006, extendPacket1 0x6640a100000000⟩], [
      ⟨0, 1, extendPacket1 0x917602b7d496a74⟩,
      ⟨0, 2, extendPacket1 0x2296b9b1cd73414⟩,
      ⟨0, 3, extendPacket1 0x14b408b00003414⟩,
      ⟨0, 4, extendPacket1 0x28022802⟩,
      ⟨0, 5, extendPacket1 0x362031200000000⟩,
      ⟨1, 2, extendPacket1 0x22921155d12554b⟩,
      ⟨1, 3, extendPacket1 0x20a0413e1717⟩,
      ⟨1, 4, extendPacket1 0x8880000⟩,
      ⟨1, 5, extendPacket1 0x239841ef0000⟩,
      ⟨2, 3, extendPacket1 0x888002a0174⟩,
      ⟨2, 4, extendPacket1 0x2a⟩,
      ⟨2, 5, extendPacket1 0x14b08a200fb0000⟩,
      ⟨3, 4, extendPacket1 0x14e0000⟩,
      ⟨3, 5, extendPacket1 0x85c002a00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xd00c200d6001d, extendPacket1 0xe000a00060015, extendPacket1 0x40a100660a0a1089⟩,
      ⟨extendPacket1 0xcb000a000a0016, extendPacket1 0x15000e002c0046, extendPacket1 0x4803006608a2140a⟩,
      ⟨extendPacket1 0xcf00c20004008f, extendPacket1 0x27000a00320047, extendPacket1 0x208a000000780483⟩,
      ⟨extendPacket1 0x1400c20009001d, extendPacket1 0x2a000a00390015, extendPacket1 0x2828000002d00000⟩], [
      ⟨0, 1, extendPacket1 0x554b23985d121da3⟩,
      ⟨0, 2, extendPacket1 0x211535101688002a⟩,
      ⟨0, 3, extendPacket1 0x7d49000000000000⟩,
      ⟨0, 4, extendPacket1 0x41ea000048d2358b⟩,
      ⟨0, 5, extendPacket1 0x2a0000014e0000⟩,
      ⟨0, 6, extendPacket1 0x34d5⟩,
      ⟨1, 2, extendPacket1 0x93d0362153b0849⟩,
      ⟨1, 3, extendPacket1 0x148b00000b110000⟩,
      ⟨1, 4, extendPacket1 0x8a2000008592061⟩,
      ⟨1, 5, extendPacket1 0x8590000⟩,
      ⟨1, 6, extendPacket1 0x2061⟩,
      ⟨2, 3, extendPacket1 0x14b140503620000⟩,
      ⟨2, 4, extendPacket1 0x14b0000022c002a⟩,
      ⟨2, 5, extendPacket1 0x2060000⟩,
      ⟨2, 6, extendPacket1 0x2a⟩,
      ⟨3, 4, extendPacket1 0xd10000⟩,
      ⟨3, 5, extendPacket1 0x888000000d10000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x4c0003000d00cb, extendPacket1 0x120013000b0013, extendPacket1 0x198003302a80033⟩,
      ⟨extendPacket1 0x1d00cb004c0083, extendPacket1 0x16001700120033, extendPacket1 0x40a1003301980033⟩,
      ⟨extendPacket1 0x40003000300cb, extendPacket1 0x32001300150013, extendPacket1 0x6018000003300000⟩,
      ⟨extendPacket1 0x830003000d00cb, extendPacket1 0x350013000b0013, extendPacket1 0x2121000000000000⟩], [
      ⟨0, 1, extendPacket1 0x2b6023985d380000⟩,
      ⟨0, 2, extendPacket1 0x6001211514a40000⟩,
      ⟨0, 3, extendPacket1 0x888000008880000⟩,
      ⟨0, 4, extendPacket1 0x161000048d215c0⟩,
      ⟨0, 5, extendPacket1 0x40a1000000001501⟩,
      ⟨1, 2, extendPacket1 0x203036214750000⟩,
      ⟨1, 3, extendPacket1 0xb3b0000⟩,
      ⟨1, 4, extendPacket1 0x8a2000008591501⟩,
      ⟨1, 5, extendPacket1 0x88800000000152b⟩,
      ⟨2, 3, extendPacket1 0x3480000⟩,
      ⟨2, 4, extendPacket1 0x5a02fd0000⟩,
      ⟨2, 5, extendPacket1 0x19f000000000000⟩,
      ⟨3, 4, extendPacket1 0x888000000000000⟩,
      ⟨3, 5, extendPacket1 0x888000000000000⟩,
      ⟨4, 5, extendPacket1 0x19f00000000019f⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4892
