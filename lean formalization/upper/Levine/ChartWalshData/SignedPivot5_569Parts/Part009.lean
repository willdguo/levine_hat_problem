import Levine.ChartWalshData.SignedPivot5_569Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot5_569

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 569 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 9 3 [0xd300d300d300d300d3017201a101b1, 0x1e801e801e800b400a401a501720162], 7, ![
    ⟨extendPacket0 0x1f101f101f1003100f101f101240124, extendPacket0 0x6e416e416e41554156416e4140684068⟩,
    ⟨extendPacket0 0x124012401240108010801c801c801c8, extendPacket0 0x40684068406847804780448044804480⟩,
    ⟨extendPacket0 0x120012001200d200120012001200f1, extendPacket0 0x66626662666265626662666266625641⟩,
    ⟨extendPacket0 0x1200120012001240124019001f10112, extendPacket0 0x381038103810406840683a446e415e62⟩,
    ⟨extendPacket0 0x190019001900090005001a401900090, extendPacket0 0x3a443a443a440244014442283a440244⟩,
    ⟨extendPacket0 0xc000c000c000e000e0012001200120, extendPacket0 0x3000300030003100310381038103810⟩,
    ⟨extendPacket0 0x1c801c801c80100010001c001c001c0, extendPacket0 0x448044804480380038003b003b003b00⟩], [
    ⟨16, [
      ⟨extendPacket0 0xd500d500d50031010800390012001d, extendPacket0 0x30003000300010002000300040007, extendPacket0 0x240924092409414107800a41066002a8⟩,
      ⟨extendPacket0 0x120012001201080012001200d50036, extendPacket0 0x40004000400020004000400090009, extendPacket0 0x6060606060600780442242420c210a0a⟩,
      ⟨extendPacket0 0xd100d100d1002c002c0061003900da, extendPacket0 0x900090009000a000a0009000a000a, extendPacket0 0x44114411441104c802a850050a4108a2⟩,
      ⟨extendPacket0 0x400040004001d003e004a0012001d, extendPacket0 0xa000a000a000b000e000e00040007, extendPacket0 0x78007800784209410a180600000000⟩], [
      ⟨0, 1, extendPacket0 0x2fc92fc92fc903070610030f006504a9⟩,
      ⟨0, 2, extendPacket0 0x609c609c609c0000061043844725476a⟩,
      ⟨0, 3, extendPacket0 0x545354535453055f000058cd4ab34afb⟩,
      ⟨0, 4, extendPacket0 0x50d050d050d000000000000000000000⟩,
      ⟨1, 2, extendPacket0 0x65006500650065030700474725438c⟩,
      ⟨1, 3, extendPacket0 0x83f083f083f43a643a611144d1d49b3⟩,
      ⟨1, 4, extendPacket0 0x43c343c343c300000000000000000000⟩,
      ⟨2, 3, extendPacket0 0x2a184603480348⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x160016001600d200e3002b00c700c7, extendPacket0 0xe000e000e000400050007000d000d, extendPacket0 0xa0a0a0a0a0a24423003480348034803⟩,
      ⟨extendPacket0 0x150015001500e300420047002b002b, extendPacket0 0x2300230023000500140015000e000e, extendPacket0 0x9090909090930036006480348034803⟩,
      ⟨extendPacket0 0x70007000700cf008d002b00c700c7, extendPacket0 0x2700270027000f001b0007000d000d, extendPacket0 0x3030303030314415005000000000000⟩], [
      ⟨0, 1, extendPacket0 0x2a002a002a5c095951091544224447⟩,
      ⟨0, 2, extendPacket0 0xb770b770b77280270c7000004830483⟩,
      ⟨0, 3, extendPacket0 0x1b061b061b065dd558c5000009150912⟩,
      ⟨0, 4, extendPacket0 0x50d050d050d0000019950dd100000000⟩,
      ⟨0, 5, extendPacket0 0x85a085a085a00000000000000000000⟩,
      ⟨1, 2, extendPacket0 0x3480348034800650000002a002a004f⟩,
      ⟨1, 3, extendPacket0 0x2a002a002a41320000000009150912⟩,
      ⟨1, 4, extendPacket0 0x43c343c343c30000004f442200000000⟩,
      ⟨1, 5, extendPacket0 0x4f004f004f00000000000000000000⟩,
      ⟨2, 3, extendPacket0 0x2a002a002a00000000000000000000⟩,
      ⟨2, 4, extendPacket0 0x2867004700000000⟩,
      ⟨2, 5, extendPacket0 0x3070307030700000000000000000000⟩,
      ⟨3, 4, extendPacket0 0x65000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xc700c700c7004200dd006c00610061, extendPacket0 0x7000700070014000b001200180014, extendPacket0 0x4b004b004b2222108902a850055005⟩,
      ⟨extendPacket0 0xc300c300c3003200cf000d008d008d, extendPacket0 0xd000d000d0024000f001b001b0017, extendPacket0 0x33003300332222108902a850055005⟩,
      ⟨extendPacket0 0xc400c400c4004200dd006c00610061, extendPacket0 0x2a002a002a0014000b001200180014, extendPacket0 0x780078007800000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0xb5d0b5d0b5d0348421840cc44474447⟩,
      ⟨0, 2, extendPacket0 0x8700870087000001add097807841697⟩,
      ⟨0, 3, extendPacket0 0x105b105b105b000040c4034803070000⟩,
      ⟨0, 4, extendPacket0 0x50d050d050d000000000440811140307⟩,
      ⟨0, 5, extendPacket0 0x85a085a085a03480000000000000000⟩,
      ⟨1, 2, extendPacket0 0x2a002a002a000002b9006d00001113⟩,
      ⟨1, 3, extendPacket0 0x83f083f083f000042320483004f0000⟩,
      ⟨1, 4, extendPacket0 0x43c343c343c30348000044221114004f⟩,
      ⟨1, 5, extendPacket0 0x2a002a002a03070000000000000000⟩,
      ⟨2, 3, extendPacket0 0x83f083f083f000002dc0dd100000000⟩,
      ⟨2, 4, extendPacket0 0x29bb0000000000000000⟩,
      ⟨2, 5, extendPacket0 0x28670000000000000000⟩,
      ⟨3, 4, extendPacket0 0x2a00000000⟩,
      ⟨3, 5, extendPacket0 0x8150815081500000000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_569

namespace Levine.ChartWalshPrice.SignedPivot5_569

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 569 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 569 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_569

namespace Levine.ChartWalshPrice.SignedPivot5_569

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 569 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_569
