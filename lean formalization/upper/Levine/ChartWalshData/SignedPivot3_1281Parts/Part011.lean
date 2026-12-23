import Levine.ChartWalshData.SignedPivot3_1281Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot3_1281

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 7 0 0

def packet7 : Section.Packet :=
  ⟨0, masks 7 0 [], 7, ![
    ⟨extendPacket7 0x11, extendPacket7 0x5501⟩,
    ⟨extendPacket7 0x62, extendPacket7 0x4142⟩,
    ⟨extendPacket7 0x34, extendPacket7 0x7908⟩,
    ⟨extendPacket7 0x48, extendPacket7 0x5980⟩,
    ⟨extendPacket7 0x20, extendPacket7 0x124⟩,
    ⟨extendPacket7 0x30, extendPacket7 0x170⟩,
    ⟨extendPacket7 0x40, extendPacket7 0x2600⟩], [
    ⟨16, [
      ⟨extendPacket7 0x73, extendPacket7 0x3, extendPacket7 0x1441⟩,
      ⟨extendPacket7 0x48, extendPacket7 0x8, extendPacket7 0x1980⟩,
      ⟨extendPacket7 0x2a, extendPacket7 0xa, extendPacket7 0x10c2⟩,
      ⟨extendPacket7 0x42, extendPacket7 0x12, extendPacket7 0x66⟩,
      ⟨extendPacket7 0x5, extendPacket7 0x15, extendPacket7 0x505⟩,
      ⟨extendPacket7 0x4, extendPacket7 0x24, extendPacket7 0x1860⟩], [
      ⟨0, 1, extendPacket7 0x601⟩,
      ⟨0, 2, extendPacket7 0x1717⟩,
      ⟨0, 4, extendPacket7 0x1717⟩,
      ⟨0, 5, extendPacket7 0x1144⟩,
      ⟨1, 2, extendPacket7 0x945⟩,
      ⟨1, 3, extendPacket7 0x8da⟩,
      ⟨1, 4, extendPacket7 0x66⟩,
      ⟨1, 5, extendPacket7 0x1cd⟩,
      ⟨2, 3, extendPacket7 0x917⟩,
      ⟨2, 4, extendPacket7 0x1116⟩,
      ⟨2, 5, extendPacket7 0x923⟩,
      ⟨4, 5, extendPacket7 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x25, extendPacket7 0x5, extendPacket7 0x2409⟩,
      ⟨extendPacket7 0xf, extendPacket7 0xf, extendPacket7 0x3003⟩,
      ⟨extendPacket7 0xa, extendPacket7 0x1a, extendPacket7 0x1980⟩,
      ⟨extendPacket7 0xb, extendPacket7 0x2b, extendPacket7 0x483⟩,
      ⟨extendPacket7 0x7, extendPacket7 0x47, extendPacket7 0x909⟩], [
      ⟨0, 1, extendPacket7 0x1745⟩,
      ⟨0, 2, extendPacket7 0x1717⟩,
      ⟨0, 3, extendPacket7 0x888⟩,
      ⟨0, 4, extendPacket7 0x4120⟩,
      ⟨0, 5, extendPacket7 0x667⟩,
      ⟨0, 6, extendPacket7 0x19f⟩,
      ⟨1, 2, extendPacket7 0x331e⟩,
      ⟨1, 4, extendPacket7 0x4120⟩,
      ⟨1, 5, extendPacket7 0x1ab⟩,
      ⟨2, 3, extendPacket7 0x917⟩,
      ⟨2, 4, extendPacket7 0x1801⟩,
      ⟨2, 6, extendPacket7 0x888⟩,
      ⟨3, 4, extendPacket7 0x1ab⟩,
      ⟨3, 5, extendPacket7 0x1ab⟩,
      ⟨3, 6, extendPacket7 0x2409⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x72, extendPacket7 0x32, extendPacket7 0x4114⟩,
      ⟨extendPacket7 0x8, extendPacket7 0x48, extendPacket7 0x5500⟩,
      ⟨extendPacket7 0x3, extendPacket7 0x63, extendPacket7 0x1212⟩,
      ⟨extendPacket7 0x6, extendPacket7 0x76, extendPacket7 0x606⟩], [
      ⟨0, 1, extendPacket7 0x468a⟩,
      ⟨0, 2, extendPacket7 0x2a80⟩,
      ⟨0, 3, extendPacket7 0x5f14⟩,
      ⟨0, 4, extendPacket7 0x5002⟩,
      ⟨0, 5, extendPacket7 0x579c⟩,
      ⟨0, 6, extendPacket7 0x631c⟩,
      ⟨1, 2, extendPacket7 0x1116⟩,
      ⟨1, 4, extendPacket7 0x52⟩,
      ⟨2, 4, extendPacket7 0x1116⟩,
      ⟨2, 6, extendPacket7 0x601⟩,
      ⟨4, 5, extendPacket7 0x52⟩,
      ⟨4, 6, extendPacket7 0x635⟩,
      ⟨5, 6, extendPacket7 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x11, extendPacket7 0x1, extendPacket7 0x5500⟩,
      ⟨extendPacket7 0x1, extendPacket7 0x31, extendPacket7 0x505⟩,
      ⟨extendPacket7 0xd, extendPacket7 0x5d, extendPacket7 0x5005⟩], [
      ⟨0, 2, extendPacket7 0x5915⟩,
      ⟨0, 3, extendPacket7 0x5915⟩,
      ⟨0, 4, extendPacket7 0x1688⟩,
      ⟨0, 5, extendPacket7 0x601⟩,
      ⟨0, 6, extendPacket7 0x519d⟩,
      ⟨1, 4, extendPacket7 0x40d9⟩,
      ⟨2, 4, extendPacket7 0x917⟩,
      ⟨3, 4, extendPacket7 0x917⟩,
      ⟨4, 5, extendPacket7 0x1cd⟩,
      ⟨4, 6, extendPacket7 0x19f⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xe, extendPacket7 0x3e, extendPacket7 0x1e⟩,
      ⟨extendPacket7 0x2, extendPacket7 0x52, extendPacket7 0x66⟩,
      ⟨extendPacket7 0xc, extendPacket7 0x6c, extendPacket7 0x78⟩], [
      ⟨0, 1, extendPacket7 0x1144⟩,
      ⟨0, 4, extendPacket7 0x1122⟩,
      ⟨0, 5, extendPacket7 0x66⟩,
      ⟨1, 2, extendPacket7 0x10db⟩,
      ⟨1, 3, extendPacket7 0x52⟩,
      ⟨1, 4, extendPacket7 0x1f9⟩,
      ⟨1, 5, extendPacket7 0x52⟩,
      ⟨1, 6, extendPacket7 0x19f⟩,
      ⟨2, 4, extendPacket7 0x10bd⟩,
      ⟨2, 6, extendPacket7 0x19f⟩,
      ⟨3, 4, extendPacket7 0x34⟩,
      ⟨4, 5, extendPacket7 0x34⟩,
      ⟨4, 6, extendPacket7 0x34⟩,
      ⟨5, 6, extendPacket7 0x34⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x5c, extendPacket7 0x1c, extendPacket7 0x210c⟩,
      ⟨extendPacket7 0x2e, extendPacket7 0x2e, extendPacket7 0x4092⟩,
      ⟨extendPacket7 0x6c, extendPacket7 0x3c, extendPacket7 0x2094⟩,
      ⟨extendPacket7 0x22, extendPacket7 0x42, extendPacket7 0x2442⟩,
      ⟨extendPacket7 0x33, extendPacket7 0x43, extendPacket7 0x3003⟩,
      ⟨extendPacket7 0x74, extendPacket7 0x44, extendPacket7 0x1e00⟩,
      ⟨extendPacket7 0x16, extendPacket7 0x46, extendPacket7 0xa0a⟩,
      ⟨extendPacket7 0x7b, extendPacket7 0x4b, extendPacket7 0x4141⟩], [
      ⟨0, 1, extendPacket7 0x52⟩,
      ⟨0, 2, extendPacket7 0x7594⟩,
      ⟨0, 3, extendPacket7 0x601⟩,
      ⟨0, 4, extendPacket7 0x1122⟩,
      ⟨0, 5, extendPacket7 0x4120⟩,
      ⟨0, 6, extendPacket7 0x4114⟩,
      ⟨1, 2, extendPacket7 0x1089⟩,
      ⟨1, 3, extendPacket7 0x8da⟩,
      ⟨1, 5, extendPacket7 0x19f⟩,
      ⟨1, 6, extendPacket7 0x79e⟩,
      ⟨2, 3, extendPacket7 0x2208⟩,
      ⟨2, 4, extendPacket7 0x19aa⟩,
      ⟨2, 5, extendPacket7 0x23a3⟩,
      ⟨2, 6, extendPacket7 0x19f⟩,
      ⟨3, 4, extendPacket7 0x888⟩,
      ⟨3, 6, extendPacket7 0x2409⟩,
      ⟨4, 5, extendPacket7 0x19f⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x19, extendPacket7 0x49, extendPacket7 0x2a80⟩,
      ⟨extendPacket7 0x63, extendPacket7 0x33, extendPacket7 0x1414⟩,
      ⟨extendPacket7 0x58, extendPacket7 0x38, extendPacket7 0x1144⟩,
      ⟨extendPacket7 0x3a, extendPacket7 0x3a, extendPacket7 0x1806⟩,
      ⟨extendPacket7 0x7d, extendPacket7 0x3d, extendPacket7 0x55⟩,
      ⟨extendPacket7 0x1f, extendPacket7 0x3f, extendPacket7 0x483⟩,
      ⟨extendPacket7 0x51, extendPacket7 0x41, extendPacket7 0x3300⟩], [
      ⟨0, 1, extendPacket7 0x19f⟩,
      ⟨0, 2, extendPacket7 0xf16⟩,
      ⟨0, 4, extendPacket7 0x5002⟩,
      ⟨0, 5, extendPacket7 0x1144⟩,
      ⟨0, 6, extendPacket7 0x1116⟩,
      ⟨1, 2, extendPacket7 0x52⟩,
      ⟨1, 3, extendPacket7 0x888⟩,
      ⟨1, 4, extendPacket7 0x4120⟩,
      ⟨1, 5, extendPacket7 0x34⟩,
      ⟨2, 3, extendPacket7 0x2397⟩,
      ⟨2, 4, extendPacket7 0x917⟩,
      ⟨2, 5, extendPacket7 0x917⟩,
      ⟨2, 6, extendPacket7 0x917⟩,
      ⟨3, 4, extendPacket7 0x19f⟩,
      ⟨3, 5, extendPacket7 0x19f⟩,
      ⟨3, 6, extendPacket7 0x79e⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x78, extendPacket7 0x28, extendPacket7 0x5050⟩,
      ⟨extendPacket7 0x3f, extendPacket7 0x2f, extendPacket7 0x3003⟩,
      ⟨extendPacket7 0x35, extendPacket7 0x35, extendPacket7 0x2805⟩,
      ⟨extendPacket7 0x49, extendPacket7 0x39, extendPacket7 0x55⟩,
      ⟨extendPacket7 0x2b, extendPacket7 0x3b, extendPacket7 0x4803⟩], [
      ⟨0, 1, extendPacket7 0x4114⟩,
      ⟨0, 2, extendPacket7 0x1116⟩,
      ⟨0, 3, extendPacket7 0x601⟩,
      ⟨0, 4, extendPacket7 0x1089⟩,
      ⟨0, 5, extendPacket7 0x52⟩,
      ⟨1, 2, extendPacket7 0x3b96⟩,
      ⟨1, 4, extendPacket7 0x408b⟩,
      ⟨2, 3, extendPacket7 0x917⟩,
      ⟨2, 4, extendPacket7 0x3b96⟩,
      ⟨3, 4, extendPacket7 0x917⟩,
      ⟨3, 6, extendPacket7 0x2409⟩,
      ⟨4, 5, extendPacket7 0x52⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x9, extendPacket7 0x79, extendPacket7 0x8c4⟩,
      ⟨extendPacket7 0x1e, extendPacket7 0xe, extendPacket7 0x6180⟩,
      ⟨extendPacket7 0x53, extendPacket7 0x13, extendPacket7 0x1144⟩,
      ⟨extendPacket7 0x14, extendPacket7 0x14, extendPacket7 0x7800⟩], [
      ⟨0, 1, extendPacket7 0x4114⟩,
      ⟨0, 2, extendPacket7 0x1116⟩,
      ⟨0, 3, extendPacket7 0x499c⟩,
      ⟨0, 4, extendPacket7 0x5002⟩,
      ⟨1, 2, extendPacket7 0x3281⟩,
      ⟨1, 3, extendPacket7 0x1cd⟩,
      ⟨1, 4, extendPacket7 0x1cd⟩,
      ⟨1, 5, extendPacket7 0x1cd⟩,
      ⟨1, 6, extendPacket7 0x1cd⟩,
      ⟨2, 3, extendPacket7 0x2a80⟩,
      ⟨2, 4, extendPacket7 0x3ba2⟩,
      ⟨2, 5, extendPacket7 0x923⟩,
      ⟨2, 6, extendPacket7 0x917⟩,
      ⟨3, 4, extendPacket7 0x8bc⟩,
      ⟨3, 5, extendPacket7 0x1ab⟩,
      ⟨3, 6, extendPacket7 0x19f⟩,
      ⟨4, 5, extendPacket7 0x1cd⟩,
      ⟨4, 6, extendPacket7 0x19f⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x67, extendPacket7 0x17, extendPacket7 0x2424⟩,
      ⟨extendPacket7 0x4d, extendPacket7 0x1d, extendPacket7 0x5005⟩,
      ⟨extendPacket7 0x21, extendPacket7 0x21, extendPacket7 0x4411⟩,
      ⟨extendPacket7 0x66, extendPacket7 0x26, extendPacket7 0x3030⟩], [
      ⟨0, 1, extendPacket7 0x1688⟩,
      ⟨0, 2, extendPacket7 0x6d95⟩,
      ⟨0, 3, extendPacket7 0x5915⟩,
      ⟨0, 4, extendPacket7 0x5603⟩,
      ⟨0, 5, extendPacket7 0x5637⟩,
      ⟨1, 4, extendPacket7 0x34⟩,
      ⟨1, 5, extendPacket7 0x34⟩,
      ⟨2, 4, extendPacket7 0x2a80⟩,
      ⟨2, 5, extendPacket7 0x2397⟩,
      ⟨3, 4, extendPacket7 0x917⟩,
      ⟨4, 5, extendPacket7 0x1ab⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x6d, extendPacket7 0xd, extendPacket7 0x3480⟩,
      ⟨extendPacket7 0x68, extendPacket7 0x18, extendPacket7 0x10a4⟩,
      ⟨extendPacket7 0x3e, extendPacket7 0x1e, extendPacket7 0x6006⟩,
      ⟨extendPacket7 0x77, extendPacket7 0x27, extendPacket7 0x4422⟩], [
      ⟨0, 1, extendPacket7 0x79e⟩,
      ⟨0, 2, extendPacket7 0x3b96⟩,
      ⟨0, 3, extendPacket7 0x499c⟩,
      ⟨0, 4, extendPacket7 0x4120⟩,
      ⟨0, 5, extendPacket7 0x468a⟩,
      ⟨1, 2, extendPacket7 0x2a80⟩,
      ⟨1, 3, extendPacket7 0x917⟩,
      ⟨1, 4, extendPacket7 0x19f⟩,
      ⟨1, 5, extendPacket7 0x1ab⟩,
      ⟨2, 3, extendPacket7 0x2397⟩,
      ⟨2, 4, extendPacket7 0x32b5⟩,
      ⟨3, 4, extendPacket7 0x1ab⟩,
      ⟨3, 6, extendPacket7 0x2409⟩,
      ⟨4, 5, extendPacket7 0x1ab⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x15, extendPacket7 0x25, extendPacket7 0x2828⟩,
      ⟨extendPacket7 0x1a, extendPacket7 0x2a, extendPacket7 0x1980⟩,
      ⟨extendPacket7 0x4c, extendPacket7 0x2c, extendPacket7 0x1e0⟩,
      ⟨extendPacket7 0x5d, extendPacket7 0x2d, extendPacket7 0x3048⟩], [
      ⟨0, 1, extendPacket7 0x1144⟩,
      ⟨0, 2, extendPacket7 0x1116⟩,
      ⟨0, 3, extendPacket7 0xf16⟩,
      ⟨0, 4, extendPacket7 0x1122⟩,
      ⟨1, 3, extendPacket7 0x888⟩,
      ⟨2, 3, extendPacket7 0x888⟩,
      ⟨2, 4, extendPacket7 0x1801⟩,
      ⟨3, 4, extendPacket7 0x923⟩,
      ⟨3, 6, extendPacket7 0x2409⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x34, extendPacket7 0x4, extendPacket7 0x7800⟩,
      ⟨extendPacket7 0x56, extendPacket7 0x6, extendPacket7 0x3048⟩,
      ⟨extendPacket7 0x47, extendPacket7 0x7, extendPacket7 0x4848⟩], [
      ⟨0, 1, extendPacket7 0x5050⟩,
      ⟨0, 2, extendPacket7 0x888⟩,
      ⟨1, 2, extendPacket7 0x2a80⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x3b, extendPacket7 0xb, extendPacket7 0x4803⟩,
      ⟨extendPacket7 0x31, extendPacket7 0x11, extendPacket7 0x5005⟩,
      ⟨extendPacket7 0x76, extendPacket7 0x16, extendPacket7 0x1806⟩], [
      ⟨0, 1, extendPacket7 0x51cf⟩,
      ⟨0, 2, extendPacket7 0x1116⟩,
      ⟨0, 3, extendPacket7 0x4803⟩,
      ⟨0, 4, extendPacket7 0x40bf⟩,
      ⟨0, 5, extendPacket7 0x66⟩,
      ⟨1, 2, extendPacket7 0x917⟩,
      ⟨1, 3, extendPacket7 0x917⟩,
      ⟨1, 4, extendPacket7 0x19f⟩,
      ⟨2, 3, extendPacket7 0x917⟩,
      ⟨2, 4, extendPacket7 0x917⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x2f, extendPacket7 0x1f, extendPacket7 0x483⟩,
      ⟨extendPacket7 0x43, extendPacket7 0x23, extendPacket7 0x33⟩,
      ⟨extendPacket7 0x69, extendPacket7 0x29, extendPacket7 0x4b0⟩], [
      ⟨0, 1, extendPacket7 0x1688⟩,
      ⟨0, 2, extendPacket7 0x601⟩,
      ⟨0, 3, extendPacket7 0x601⟩,
      ⟨0, 4, extendPacket7 0x601⟩,
      ⟨0, 5, extendPacket7 0x601⟩,
      ⟨1, 2, extendPacket7 0x1116⟩,
      ⟨1, 3, extendPacket7 0x19f⟩,
      ⟨1, 4, extendPacket7 0x1ab⟩,
      ⟨1, 5, extendPacket7 0x19f⟩,
      ⟨2, 3, extendPacket7 0x2397⟩,
      ⟨3, 4, extendPacket7 0x1ab⟩,
      ⟨3, 5, extendPacket7 0x19f⟩,
      ⟨3, 6, extendPacket7 0x2409⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x5e, extendPacket7 0x4e, extendPacket7 0x348⟩,
      ⟨extendPacket7 0x4f, extendPacket7 0x4f, extendPacket7 0x4b⟩,
      ⟨extendPacket7 0x13, extendPacket7 0x53, extendPacket7 0x303⟩], [
      ⟨0, 2, extendPacket7 0x2409⟩,
      ⟨0, 3, extendPacket7 0x601⟩,
      ⟨0, 4, extendPacket7 0x4721⟩,
      ⟨0, 5, extendPacket7 0x66⟩,
      ⟨0, 6, extendPacket7 0x2208⟩,
      ⟨1, 2, extendPacket7 0x917⟩,
      ⟨1, 3, extendPacket7 0x917⟩,
      ⟨1, 4, extendPacket7 0x408b⟩,
      ⟨2, 6, extendPacket7 0x601⟩,
      ⟨3, 6, extendPacket7 0x601⟩,
      ⟨4, 6, extendPacket7 0x601⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x71, extendPacket7 0x51, extendPacket7 0x5005⟩,
      ⟨extendPacket7 0x36, extendPacket7 0x56, extendPacket7 0x1806⟩,
      ⟨extendPacket7 0x27, extendPacket7 0x57, extendPacket7 0x4803⟩], [
      ⟨0, 1, extendPacket7 0x51cf⟩,
      ⟨0, 2, extendPacket7 0x5915⟩,
      ⟨0, 4, extendPacket7 0x5036⟩,
      ⟨0, 5, extendPacket7 0x66⟩,
      ⟨1, 4, extendPacket7 0x4114⟩,
      ⟨2, 4, extendPacket7 0x1116⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x79, extendPacket7 0x19, extendPacket7 0xc21⟩,
      ⟨extendPacket7 0x1b, extendPacket7 0x1b, extendPacket7 0xc21⟩], [
      ⟨0, 1, extendPacket7 0x1745⟩,
      ⟨0, 4, extendPacket7 0x4120⟩,
      ⟨0, 5, extendPacket7 0x66⟩,
      ⟨1, 2, extendPacket7 0x1801⟩,
      ⟨1, 4, extendPacket7 0x4120⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x24, extendPacket7 0x34, extendPacket7 0x1818⟩,
      ⟨extendPacket7 0x46, extendPacket7 0x36, extendPacket7 0x1818⟩], [
      ⟨0, 1, extendPacket7 0x1144⟩,
      ⟨0, 4, extendPacket7 0x4120⟩,
      ⟨0, 5, extendPacket7 0x66⟩,
      ⟨1, 2, extendPacket7 0x888⟩,
      ⟨1, 4, extendPacket7 0x4120⟩,
      ⟨1, 5, extendPacket7 0x34⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1281


namespace Levine.ChartWalshPrice.SignedPivot3_1281

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet7_ok : packet7.valid 3 1281 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1281 ledger0.rates packet7 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1281


namespace Levine.ChartWalshPrice.SignedPivot3_1281

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block7 : Section.Block 3 1281 := ⟨ledger0, packet7, ⟨packet7_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1281


namespace Levine.ChartWalshPrice.SignedPivot3_1281

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid7 : Section.Scores.paid block7 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1281
