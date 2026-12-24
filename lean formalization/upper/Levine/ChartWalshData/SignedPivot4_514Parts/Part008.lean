import Levine.ChartWalshData.SignedPivot4_514Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 514 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 514 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 514 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 2 0

def packet3 : Section.Packet :=
  ⟨2, masks 8 2 [0x16001600170037, 0xbb00bb00ba009a], 6, ![
    ⟨extendPacket3 0xf500f500910091, extendPacket3 0x3309330948014801⟩,
    ⟨extendPacket3 0xb200b200b20052, extendPacket3 0x7b027b027b026522⟩,
    ⟨extendPacket3 0x740074007400f0, extendPacket3 0x7b0c7b0c7b0c1e24⟩,
    ⟨extendPacket3 0xc800c800c80064, extendPacket3 0x6190619061907b08⟩,
    ⟨extendPacket3 0x40004000400040, extendPacket3 0x340034003400340⟩,
    ⟨extendPacket3 0xe000e000e000c8, extendPacket3 0x1e201e201e206190⟩], [
    ⟨16, [
      ⟨extendPacket3 0xd300d300230033, extendPacket3 0x27002700030007, extendPacket3 0x2d002d0033003300⟩,
      ⟨extendPacket3 0x28002800c80036, extendPacket3 0x2800280008000a, extendPacket3 0x78007806180140a⟩,
      ⟨extendPacket3 0xdd00dd002d0005, extendPacket3 0x290029000d000d, extendPacket3 0x891089110890528⟩,
      ⟨extendPacket3 0x1b001b00d10012, extendPacket3 0x2f002f00110012, extendPacket3 0x3300330a412222⟩,
      ⟨extendPacket3 0x12001200340033, extendPacket3 0x32003200140007, extendPacket3 0x2222222248480000⟩], [
      ⟨0, 1, extendPacket3 0x82b082b69702560⟩,
      ⟨0, 2, extendPacket3 0x28312831401b1240⟩,
      ⟨0, 3, extendPacket3 0x1ca01ca09e1015a⟩,
      ⟨0, 4, extendPacket3 0x3030303041410000⟩,
      ⟨0, 5, extendPacket3 0x420042000000000⟩,
      ⟨1, 2, extendPacket3 0x82b082b18012560⟩,
      ⟨1, 3, extendPacket3 0xb160b167800015a⟩,
      ⟨1, 4, extendPacket3 0x102710270330201a⟩,
      ⟨1, 5, extendPacket3 0x710071000000000⟩,
      ⟨2, 3, extendPacket3 0x15a015a01ca102a⟩,
      ⟨2, 4, extendPacket3 0x15a0330⟩,
      ⟨2, 5, extendPacket3 0x420042000000000⟩,
      ⟨3, 5, extendPacket3 0x420042000000000⟩,
      ⟨4, 5, extendPacket3 0x330033000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x470047000e00d1, extendPacket3 0x30003000e0011, extendPacket3 0x4803480340920a41⟩,
      ⟨extendPacket3 0x3d003d00170021, extendPacket3 0x9000900170015, extendPacket3 0x1089108948035005⟩,
      ⟨extendPacket3 0xe000e00190024, extendPacket3 0xe000e00190018, extendPacket3 0x208a208a08917800⟩,
      ⟨extendPacket3 0x340034000e00d4, extendPacket3 0x140014000e001c, extendPacket3 0x7800780000002244⟩], [
      ⟨0, 1, extendPacket3 0x682768270827017c⟩,
      ⟨0, 2, extendPacket3 0x102a102a0971527d⟩,
      ⟨0, 3, extendPacket3 0x30ad30ad41d14816⟩,
      ⟨0, 4, extendPacket3 0x303030304830494c⟩,
      ⟨1, 2, extendPacket3 0x496a496a00002140⟩,
      ⟨1, 3, extendPacket3 0x1c701c708b70330⟩,
      ⟨1, 4, extendPacket3 0x483048300827430d⟩,
      ⟨2, 3, extendPacket3 0x1ca01ca00901266⟩,
      ⟨2, 4, extendPacket3 0x15a⟩,
      ⟨3, 4, extendPacket3 0x900957⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x3a003a00630038, extendPacket3 0x1a001a00130024, extendPacket3 0x942094230033300⟩,
      ⟨extendPacket3 0x90009003a000e, extendPacket3 0x1d001d001a002e, extendPacket3 0xa410a4110c22112⟩,
      ⟨extendPacket3 0x15001500df00da, extendPacket3 0x210021001f0032, extendPacket3 0x909090920c102d0⟩,
      ⟨extendPacket3 0x2600260063002a, extendPacket3 0x26002600130036, extendPacket3 0xa0a0a0a000010c2⟩], [
      ⟨0, 1, extendPacket3 0x330033058160000⟩,
      ⟨0, 2, extendPacket3 0x82b082b09710000⟩,
      ⟨0, 3, extendPacket3 0x267026740870000⟩,
      ⟨0, 4, extendPacket3 0x227d227d01560000⟩,
      ⟨0, 5, extendPacket3 0xa410a4100000000⟩,
      ⟨1, 2, extendPacket3 0x15a015a28311240⟩,
      ⟨1, 3, extendPacket3 0x267026770272256⟩,
      ⟨1, 4, extendPacket3 0x157015728310316⟩,
      ⟨1, 5, extendPacket3 0x157015700000000⟩,
      ⟨2, 3, extendPacket3 0x3a00000⟩,
      ⟨2, 4, extendPacket3 0x15a015a09711240⟩,
      ⟨2, 5, extendPacket3 0x90⟩,
      ⟨3, 4, extendPacket3 0x2327232723260000⟩,
      ⟨3, 5, extendPacket3 0x316⟩,
      ⟨4, 5, extendPacket3 0x316⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x330033000500b5, extendPacket3 0x7000700250019, extendPacket3 0x3003300324243048⟩,
      ⟨extendPacket3 0xb500b50026003d, extendPacket3 0x11001100260029, extendPacket3 0x3048304806061089⟩,
      ⟨extendPacket3 0x7000700120019, extendPacket3 0x13001300320031, extendPacket3 0x4b004b222220c1⟩], [
      ⟨0, 1, extendPacket3 0x7800780021400000⟩,
      ⟨0, 2, extendPacket3 0x3941394101560000⟩,
      ⟨0, 3, extendPacket3 0x4326432600004141⟩,
      ⟨0, 4, extendPacket3 0x102710270000401b⟩,
      ⟨0, 5, extendPacket3 0x420494c⟩,
      ⟨1, 2, extendPacket3 0x15a015a20160000⟩,
      ⟨1, 3, extendPacket3 0x6001⟩,
      ⟨1, 4, extendPacket3 0x15701572016403d⟩,
      ⟨1, 5, extendPacket3 0x4206001⟩,
      ⟨2, 4, extendPacket3 0x102a⟩,
      ⟨2, 5, extendPacket3 0x3301801⟩,
      ⟨3, 4, extendPacket3 0x232723270000015a⟩,
      ⟨3, 5, extendPacket3 0x1ca⟩,
      ⟨4, 5, extendPacket3 0x33001ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xd400d4000b0017, extendPacket3 0x340034002b001f, extendPacket3 0x4444444400334803⟩,
      ⟨extendPacket3 0x210021001c000b, extendPacket3 0x350035003c0023, extendPacket3 0x4444444400784803⟩,
      ⟨extendPacket3 0xd400d4003f0017, extendPacket3 0x340034003f001f, extendPacket3 0x4b0000⟩], [
      ⟨0, 1, extendPacket3 0x4830⟩,
      ⟨0, 2, extendPacket3 0x8260826082b082b⟩,
      ⟨0, 3, extendPacket3 0x4326432601560957⟩,
      ⟨0, 4, extendPacket3 0x214021400971080d⟩,
      ⟨0, 5, extendPacket3 0xc060c0648304141⟩,
      ⟨1, 2, extendPacket3 0xb1b4a5a⟩,
      ⟨1, 3, extendPacket3 0x3304257⟩,
      ⟨1, 4, extendPacket3 0x2a57401b⟩,
      ⟨1, 5, extendPacket3 0x48300026⟩,
      ⟨2, 3, extendPacket3 0x3300000⟩,
      ⟨2, 5, extendPacket3 0x330082b⟩,
      ⟨3, 4, extendPacket3 0x2327232720160000⟩,
      ⟨4, 5, extendPacket3 0x3300000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514
