import Levine.ChartWalshData.SignedPivot3_458Parts.Group011


namespace Levine.ChartWalshPrice.SignedPivot3_458

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 458 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 7 1 [0x730042, 0x50034], 5, ![
    ⟨extendPacket0 0x750031, extendPacket0 0x22395401⟩,
    ⟨extendPacket0 0x680008, extendPacket0 0x70807f80⟩,
    ⟨extendPacket0 0x120030, extendPacket0 0x66720154⟩,
    ⟨extendPacket0 0x500024, extendPacket0 0xe547938⟩,
    ⟨extendPacket0 0x600072, extendPacket0 0xf006972⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1d0009, extendPacket0 0x30007, extendPacket0 0x42090891⟩,
      ⟨extendPacket0 0x120024, extendPacket0 0x40008, extendPacket0 0x42421818⟩,
      ⟨extendPacket0 0xf001d, extendPacket0 0x7000b, extendPacket0 0x4b1089⟩], [
      ⟨0, 1, extendPacket0 0x63060904⟩,
      ⟨0, 2, extendPacket0 0x23cb0511⟩,
      ⟨0, 3, extendPacket0 0x1089⟩,
      ⟨1, 2, extendPacket0 0x60470d9b⟩,
      ⟨1, 3, extendPacket0 0x198d⟩,
      ⟨2, 3, extendPacket0 0x190⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x250008, extendPacket0 0x90002, extendPacket0 0x24095500⟩,
      ⟨extendPacket0 0x150001, extendPacket0 0x110005, extendPacket0 0x9095500⟩,
      ⟨extendPacket0 0x80008, extendPacket0 0x120002, extendPacket0 0x2d000000⟩], [
      ⟨0, 1, extendPacket0 0x6306440a⟩,
      ⟨0, 2, extendPacket0 0x46945192⟩,
      ⟨0, 3, extendPacket0 0x29991416⟩,
      ⟨0, 4, extendPacket0 0x238d0000⟩,
      ⟨1, 2, extendPacket0 0x5110511⟩,
      ⟨1, 3, extendPacket0 0x9131416⟩,
      ⟨1, 4, extendPacket0 0x3070000⟩,
      ⟨2, 3, extendPacket0 0x5110000⟩,
      ⟨2, 4, extendPacket0 0x6010000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_458
