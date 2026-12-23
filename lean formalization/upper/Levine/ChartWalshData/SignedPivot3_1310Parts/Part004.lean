import Levine.ChartWalshData.SignedPivot3_1310Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 1310 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 7 1 [0x760065, 0x5a005a], 5, ![
    ⟨extendPacket0 0x250049, extendPacket0 0x2c097ad1⟩,
    ⟨extendPacket0 0x2a007a, extendPacket0 0x18c24892⟩,
    ⟨extendPacket0 0x740018, extendPacket0 0x290c7fd4⟩,
    ⟨extendPacket0 0x50003c, extendPacket0 0x50500688⟩,
    ⟨extendPacket0 0x680068, extendPacket0 0x2ea02ea0⟩], [
    ⟨8, [
      ⟨extendPacket0 0x740054, extendPacket0 0x40018, extendPacket0 0x210c2828⟩,
      ⟨extendPacket0 0x500033, extendPacket0 0x80003, extendPacket0 0x50503003⟩,
      ⟨extendPacket0 0xe0075, extendPacket0 0xe0009, extendPacket0 0x1861818⟩,
      ⟨extendPacket0 0x240043, extendPacket0 0xc0017, extendPacket0 0x18180033⟩,
      ⟨extendPacket0 0x2b0054, extendPacket0 0xf0018, extendPacket0 0x48030000⟩,
      ⟨extendPacket0 0x680054, extendPacket0 0x100018, extendPacket0 0x2a800000⟩,
      ⟨extendPacket0 0x670054, extendPacket0 0x130018, extendPacket0 0xa410000⟩], [
      ⟨0, 1, extendPacket0 0x82a3248⟩,
      ⟨0, 2, extendPacket0 0x2c230483⟩,
      ⟨0, 3, extendPacket0 0x404f340c⟩,
      ⟨0, 4, extendPacket0 0x220528ad⟩,
      ⟨1, 2, extendPacket0 0x193c0052⟩,
      ⟨1, 3, extendPacket0 0x40e00295⟩,
      ⟨1, 4, extendPacket0 0x2d000af⟩,
      ⟨2, 3, extendPacket0 0x41140000⟩,
      ⟨2, 4, extendPacket0 0x48300b8⟩,
      ⟨3, 4, extendPacket0 0xaf⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x25000a, extendPacket0 0x10016, extendPacket0 0x24090186⟩,
      ⟨extendPacket0 0x2a0018, extendPacket0 0x20004, extendPacket0 0x10c20780⟩,
      ⟨extendPacket0 0x4d0062, extendPacket0 0x110006, extendPacket0 0x2a80606⟩,
      ⟨extendPacket0 0x42000a, extendPacket0 0x120016, extendPacket0 0x6600000⟩,
      ⟨extendPacket0 0x39000a, extendPacket0 0x150016, extendPacket0 0x28050000⟩,
      ⟨extendPacket0 0x36000a, extendPacket0 0x160016, extendPacket0 0x18060000⟩], [
      ⟨0, 1, extendPacket0 0x8880000⟩,
      ⟨0, 2, extendPacket0 0x20250000⟩,
      ⟨0, 3, extendPacket0 0x494⟩,
      ⟨0, 4, extendPacket0 0x26290494⟩,
      ⟨1, 2, extendPacket0 0x101f0528⟩,
      ⟨1, 3, extendPacket0 0x295⟩,
      ⟨1, 4, extendPacket0 0x16e30017⟩,
      ⟨2, 4, extendPacket0 0x104⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x7a007a, extendPacket0 0xa0002, extendPacket0 0x40924092⟩,
      ⟨extendPacket0 0x1c002b, extendPacket0 0x140007, extendPacket0 0x2a84c80⟩,
      ⟨extendPacket0 0x130046, extendPacket0 0x17000a, extendPacket0 0x22220c12⟩,
      ⟨extendPacket0 0x38007a, extendPacket0 0x180002, extendPacket0 0x78000000⟩,
      ⟨extendPacket0 0x1d007a, extendPacket0 0x190002, extendPacket0 0x10890000⟩,
      ⟨extendPacket0 0x69007a, extendPacket0 0x1d0002, extendPacket0 0x8910000⟩], [
      ⟨0, 1, extendPacket0 0x3c6e0000⟩,
      ⟨0, 2, extendPacket0 0x24094820⟩,
      ⟨0, 3, extendPacket0 0x207a0ca4⟩,
      ⟨0, 4, extendPacket0 0x2200000⟩,
      ⟨1, 2, extendPacket0 0x8da0000⟩,
      ⟨1, 3, extendPacket0 0x40b20017⟩,
      ⟨1, 4, extendPacket0 0x6a30000⟩,
      ⟨2, 3, extendPacket0 0x520483⟩,
      ⟨2, 4, extendPacket0 0x4830000⟩,
      ⟨3, 4, extendPacket0 0x40100000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0xf000f, extendPacket0 0x3000b, extendPacket0 0x4b20c1⟩,
      ⟨extendPacket0 0x10049, extendPacket0 0xd0001, extendPacket0 0x5520c1⟩,
      ⟨extendPacket0 0x7b000f, extendPacket0 0x7000b, extendPacket0 0x18060000⟩,
      ⟨extendPacket0 0x75000f, extendPacket0 0x9000b, extendPacket0 0x18180000⟩], [
      ⟨0, 1, extendPacket0 0xd224d⟩,
      ⟨0, 2, extendPacket0 0x4210000⟩,
      ⟨0, 3, extendPacket0 0x8272077⟩,
      ⟨1, 2, extendPacket0 0x18970000⟩,
      ⟨1, 3, extendPacket0 0x10400295⟩,
      ⟨2, 3, extendPacket0 0x5f0000⟩,
      ⟨2, 4, extendPacket0 0x4830000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 3 1310 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1310 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 3 1310 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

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

end Levine.ChartWalshPrice.SignedPivot3_1310
