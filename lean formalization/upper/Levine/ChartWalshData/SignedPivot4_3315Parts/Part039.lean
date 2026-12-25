import Levine.ChartWalshData.SignedPivot4_3315Parts.Part038

namespace Levine.ChartWalshPrice.SignedPivot4_3315

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 8 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket6 0xd1, extendPacket6 0x1241⟩,
    ⟨extendPacket6 0x62, extendPacket6 0x6002⟩,
    ⟨extendPacket6 0x74, extendPacket6 0x7e08⟩,
    ⟨extendPacket6 0xc8, extendPacket6 0x3880⟩,
    ⟨extendPacket6 0x40, extendPacket6 0x604⟩,
    ⟨extendPacket6 0x20, extendPacket6 0x60⟩,
    ⟨extendPacket6 0x50, extendPacket6 0x610⟩,
    ⟨extendPacket6 0xc0, extendPacket6 0x4700⟩], [
    ⟨16, [
      ⟨extendPacket6 0x56, extendPacket6 0x16, extendPacket6 0x1806⟩,
      ⟨extendPacket6 0xfc, extendPacket6 0x1c, extendPacket6 0x408c⟩,
      ⟨extendPacket6 0x2d, extendPacket6 0x1d, extendPacket6 0x5280⟩,
      ⟨extendPacket6 0x2, extendPacket6 0x32, extendPacket6 0x2222⟩,
      ⟨extendPacket6 0x14, extendPacket6 0x34, extendPacket6 0x2828⟩], [
      ⟨0, 1, extendPacket6 0x7168⟩,
      ⟨0, 2, extendPacket6 0x23f6⟩,
      ⟨0, 3, extendPacket6 0x1394⟩,
      ⟨1, 2, extendPacket6 0x2802⟩,
      ⟨1, 4, extendPacket6 0x31d⟩,
      ⟨1, 5, extendPacket6 0x20eb⟩,
      ⟨2, 3, extendPacket6 0x31d⟩,
      ⟨2, 5, extendPacket6 0x2b7e⟩,
      ⟨3, 4, extendPacket6 0x31d⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x91, extendPacket6 0x11, extendPacket6 0x1441⟩,
      ⟨extendPacket6 0xf1, extendPacket6 0x21, extendPacket6 0x1221⟩,
      ⟨extendPacket6 0x42, extendPacket6 0x22, extendPacket6 0x6060⟩,
      ⟨extendPacket6 0x72, extendPacket6 0x52, extendPacket6 0x6006⟩,
      ⟨extendPacket6 0x6, extendPacket6 0x56, extendPacket6 0x606⟩], [
      ⟨0, 2, extendPacket6 0x1e00⟩,
      ⟨0, 3, extendPacket6 0x1b1c⟩,
      ⟨0, 4, extendPacket6 0x61⟩,
      ⟨0, 5, extendPacket6 0x13f5⟩,
      ⟨1, 2, extendPacket6 0x2e03⟩,
      ⟨1, 3, extendPacket6 0x6908⟩,
      ⟨1, 4, extendPacket6 0x6180⟩,
      ⟨1, 5, extendPacket6 0x61e1⟩,
      ⟨1, 6, extendPacket6 0x6180⟩,
      ⟨2, 3, extendPacket6 0x7214⟩,
      ⟨2, 4, extendPacket6 0x1394⟩,
      ⟨2, 6, extendPacket6 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x9e, extendPacket6 0x1e, extendPacket6 0x208a⟩,
      ⟨extendPacket6 0x81, extendPacket6 0x41, extendPacket6 0x1441⟩,
      ⟨extendPacket6 0x9, extendPacket6 0x59, extendPacket6 0x2244⟩,
      ⟨extendPacket6 0x1d, extendPacket6 0x6d, extendPacket6 0x1089⟩,
      ⟨extendPacket6 0x26, extendPacket6 0x76, extendPacket6 0x606⟩], [
      ⟨0, 2, extendPacket6 0x2b1f⟩,
      ⟨0, 3, extendPacket6 0x8e9⟩,
      ⟨0, 4, extendPacket6 0x15f4⟩,
      ⟨0, 5, extendPacket6 0x1089⟩,
      ⟨1, 2, extendPacket6 0x51c⟩,
      ⟨1, 3, extendPacket6 0x208a⟩,
      ⟨1, 4, extendPacket6 0x31d⟩,
      ⟨1, 5, extendPacket6 0x208a⟩,
      ⟨1, 6, extendPacket6 0x208a⟩,
      ⟨2, 3, extendPacket6 0x3003⟩,
      ⟨2, 4, extendPacket6 0x1d1d⟩,
      ⟨2, 5, extendPacket6 0x2d1e⟩,
      ⟨2, 6, extendPacket6 0x888⟩,
      ⟨3, 4, extendPacket6 0xb95⟩,
      ⟨3, 5, extendPacket6 0x888⟩,
      ⟨3, 6, extendPacket6 0x888⟩,
      ⟨4, 5, extendPacket6 0x31d⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x8e, extendPacket6 0x4e, extendPacket6 0x208a⟩,
      ⟨extendPacket6 0x12, extendPacket6 0x62, extendPacket6 0x2222⟩,
      ⟨extendPacket6 0x4, extendPacket6 0x64, extendPacket6 0x2828⟩,
      ⟨extendPacket6 0x8, extendPacket6 0x88, extendPacket6 0x2a80⟩], [
      ⟨0, 1, extendPacket6 0x37c⟩,
      ⟨0, 2, extendPacket6 0x1860⟩,
      ⟨0, 3, extendPacket6 0x1b1c⟩,
      ⟨0, 6, extendPacket6 0x1688⟩,
      ⟨0, 7, extendPacket6 0x1688⟩,
      ⟨1, 2, extendPacket6 0x208a⟩,
      ⟨1, 3, extendPacket6 0x208a⟩,
      ⟨1, 5, extendPacket6 0x20eb⟩,
      ⟨2, 3, extendPacket6 0x388b⟩,
      ⟨2, 5, extendPacket6 0x2b7e⟩,
      ⟨2, 6, extendPacket6 0x3003⟩,
      ⟨2, 7, extendPacket6 0x3003⟩,
      ⟨3, 6, extendPacket6 0x888⟩,
      ⟨3, 7, extendPacket6 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x16, extendPacket6 0x6, extendPacket6 0xa0a⟩,
      ⟨extendPacket6 0x19, extendPacket6 0x9, extendPacket6 0xa41⟩,
      ⟨extendPacket6 0xf, extendPacket6 0xf, extendPacket6 0x4b⟩], [
      ⟨0, 1, extendPacket6 0x20eb⟩,
      ⟨0, 2, extendPacket6 0x337f⟩,
      ⟨0, 3, extendPacket6 0x1b1c⟩,
      ⟨1, 2, extendPacket6 0xb95⟩,
      ⟨1, 3, extendPacket6 0x410a⟩,
      ⟨2, 3, extendPacket6 0x590b⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x22, extendPacket6 0x12, extendPacket6 0x606⟩,
      ⟨extendPacket6 0xd, extendPacket6 0x3d, extendPacket6 0x285⟩,
      ⟨extendPacket6 0x2b, extendPacket6 0x4b, extendPacket6 0x483⟩], [
      ⟨0, 1, extendPacket6 0x2397⟩,
      ⟨0, 2, extendPacket6 0x3d97⟩,
      ⟨0, 3, extendPacket6 0x1b1c⟩,
      ⟨0, 4, extendPacket6 0x1595⟩,
      ⟨0, 5, extendPacket6 0x31d⟩,
      ⟨0, 6, extendPacket6 0x601⟩,
      ⟨1, 2, extendPacket6 0xb95⟩,
      ⟨1, 3, extendPacket6 0x4982⟩,
      ⟨1, 4, extendPacket6 0x2397⟩,
      ⟨1, 6, extendPacket6 0x208a⟩,
      ⟨2, 3, extendPacket6 0x5782⟩,
      ⟨2, 4, extendPacket6 0x3d97⟩,
      ⟨2, 5, extendPacket6 0xb95⟩,
      ⟨2, 6, extendPacket6 0x2e03⟩,
      ⟨3, 4, extendPacket6 0xb95⟩,
      ⟨3, 5, extendPacket6 0x888⟩,
      ⟨3, 6, extendPacket6 0x888⟩,
      ⟨4, 5, extendPacket6 0x31d⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x2f, extendPacket6 0x2f, extendPacket6 0x483⟩,
      ⟨extendPacket6 0x1b, extendPacket6 0x3b, extendPacket6 0x483⟩], [
      ⟨0, 2, extendPacket6 0x601⟩,
      ⟨0, 4, extendPacket6 0x601⟩,
      ⟨1, 2, extendPacket6 0x2802⟩,
      ⟨1, 3, extendPacket6 0x6908⟩,
      ⟨1, 4, extendPacket6 0x208a⟩,
      ⟨2, 3, extendPacket6 0x6180⟩,
      ⟨2, 4, extendPacket6 0x2e03⟩,
      ⟨3, 4, extendPacket6 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x1f, extendPacket6 0x5f, extendPacket6 0x483⟩,
      ⟨extendPacket6 0xb, extendPacket6 0x6b, extendPacket6 0x483⟩], [
      ⟨0, 2, extendPacket6 0x601⟩,
      ⟨0, 4, extendPacket6 0x601⟩,
      ⟨0, 5, extendPacket6 0x31d⟩,
      ⟨1, 2, extendPacket6 0x2802⟩,
      ⟨1, 3, extendPacket6 0x6908⟩,
      ⟨1, 4, extendPacket6 0x208a⟩,
      ⟨1, 5, extendPacket6 0x208a⟩,
      ⟨2, 3, extendPacket6 0x6180⟩,
      ⟨2, 4, extendPacket6 0x2e03⟩,
      ⟨2, 5, extendPacket6 0x2e03⟩,
      ⟨3, 4, extendPacket6 0x888⟩,
      ⟨3, 5, extendPacket6 0x888⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3315
