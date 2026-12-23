import Levine.ChartWalshData.SignedPivot5_3852Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot5_3852

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3852 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 9 1 [0x1010101, 0xd200d2, 0xb40074], 6, ![
    ⟨extendPacket0 0x80008, extendPacket0 0x7f807f80⟩,
    ⟨extendPacket0 0xa20062, extendPacket0 0x7e226022⟩,
    ⟨extendPacket0 0xe000e0, extendPacket0 0x1e441e44⟩,
    ⟨extendPacket0 0x700074, extendPacket0 0x6507e28⟩,
    ⟨extendPacket0 0xb400b0, extendPacket0 0x60281850⟩,
    ⟨extendPacket0 0x17101b1, extendPacket0 0x33012d01⟩], [
    ⟨16, [
      ⟨extendPacket0 0x80008, extendPacket0 0x10001, extendPacket0 0x52807800⟩,
      ⟨extendPacket0 0x4a0082, extendPacket0 0x70006, extendPacket0 0x8a22222⟩,
      ⟨extendPacket0 0xd20016, extendPacket0 0xa000a, extendPacket0 0x48300a0a⟩,
      ⟨extendPacket0 0x1600d2, extendPacket0 0x120012, extendPacket0 0xa0a4830⟩,
      ⟨extendPacket0 0x240024, extendPacket0 0x1c001c, extendPacket0 0x18181818⟩], [
      ⟨0, 1, extendPacket0 0x6887630c⟩,
      ⟨0, 2, extendPacket0 0x10d3351b⟩,
      ⟨0, 3, extendPacket0 0x5a483017⟩,
      ⟨0, 4, extendPacket0 0x30265a07⟩,
      ⟨0, 5, extendPacket0 0x6600⟩,
      ⟨1, 2, extendPacket0 0x2c302f2⟩,
      ⟨1, 3, extendPacket0 0x54208b⟩,
      ⟨1, 4, extendPacket0 0x208b0054⟩,
      ⟨1, 5, extendPacket0 0x6180⟩,
      ⟨2, 3, extendPacket0 0xa1102d8⟩,
      ⟨2, 4, extendPacket0 0x2e90a11⟩,
      ⟨2, 5, extendPacket0 0x780⟩,
      ⟨3, 4, extendPacket0 0x7e007e⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xda001e, extendPacket0 0xb000b, extendPacket0 0x330208a⟩,
      ⟨extendPacket0 0x3200da, extendPacket0 0xe0013, extendPacket0 0x22220330⟩,
      ⟨extendPacket0 0x1e0032, extendPacket0 0x130016, extendPacket0 0x208a2222⟩,
      ⟨extendPacket0 0x2c002c, extendPacket0 0x1d001d, extendPacket0 0x1980198⟩], [
      ⟨0, 1, extendPacket0 0x23b72386⟩,
      ⟨0, 2, extendPacket0 0x23c929c3⟩,
      ⟨0, 3, extendPacket0 0x2ace0327⟩,
      ⟨0, 4, extendPacket0 0x3162ace⟩,
      ⟨1, 2, extendPacket0 0x2c302f2⟩,
      ⟨1, 3, extendPacket0 0x7e208b⟩,
      ⟨1, 4, extendPacket0 0x208b007e⟩,
      ⟨2, 3, extendPacket0 0xa1102d8⟩,
      ⟨2, 4, extendPacket0 0x2e90a11⟩,
      ⟨3, 4, extendPacket0 0x7e007e⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3852
