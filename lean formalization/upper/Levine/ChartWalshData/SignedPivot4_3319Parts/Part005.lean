import Levine.ChartWalshData.SignedPivot4_3319Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_3319

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket1 0xd1, extendPacket1 0x1041⟩,
    ⟨extendPacket1 0x62, extendPacket1 0x6002⟩,
    ⟨extendPacket1 0x74, extendPacket1 0x7e08⟩,
    ⟨extendPacket1 0xc8, extendPacket1 0x3a80⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x604⟩,
    ⟨extendPacket1 0x20, extendPacket1 0x60⟩,
    ⟨extendPacket1 0x50, extendPacket1 0x610⟩,
    ⟨extendPacket1 0xc0, extendPacket1 0x4500⟩], [
    ⟨16, [
      ⟨extendPacket1 0x70, extendPacket1 0x60, extendPacket1 0x660⟩,
      ⟨extendPacket1 0x5c, extendPacket1 0xac, extendPacket1 0x1e0⟩,
      ⟨extendPacket1 0xf2, extendPacket1 0xc2, extendPacket1 0x2112⟩,
      ⟨extendPacket1 0x23, extendPacket1 0xc3, extendPacket1 0x3300⟩,
      ⟨extendPacket1 0x2c, extendPacket1 0xcc, extendPacket1 0x198⟩,
      ⟨extendPacket1 0xd0, extendPacket1 0xd0, extendPacket1 0x4114⟩,
      ⟨extendPacket1 0x1, extendPacket1 0xd1, extendPacket1 0x5500⟩,
      ⟨extendPacket1 0xe, extendPacket1 0xde, extendPacket1 0x1e⟩], [
      ⟨0, 1, extendPacket1 0x6180⟩,
      ⟨0, 2, extendPacket1 0x780⟩,
      ⟨1, 2, extendPacket1 0x329f⟩,
      ⟨1, 3, extendPacket1 0x2216⟩,
      ⟨1, 4, extendPacket1 0x2216⟩,
      ⟨2, 3, extendPacket1 0x2216⟩,
      ⟨2, 4, extendPacket1 0x351f⟩,
      ⟨2, 5, extendPacket1 0x61⟩,
      ⟨2, 6, extendPacket1 0x780⟩,
      ⟨3, 4, extendPacket1 0x51c⟩,
      ⟨3, 5, extendPacket1 0x2fd⟩,
      ⟨3, 6, extendPacket1 0x780⟩,
      ⟨5, 6, extendPacket1 0x61⟩,
      ⟨5, 7, extendPacket1 0x57d⟩,
      ⟨6, 7, extendPacket1 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xc1, extendPacket1 0x51, extendPacket1 0x55⟩,
      ⟨extendPacket1 0x72, extendPacket1 0x52, extendPacket1 0x6006⟩,
      ⟨extendPacket1 0x9, extendPacket1 0x59, extendPacket1 0x891⟩,
      ⟨extendPacket1 0x1f, extendPacket1 0x5f, extendPacket1 0x4c8⟩,
      ⟨extendPacket1 0x12, extendPacket1 0x62, extendPacket1 0x4422⟩,
      ⟨extendPacket1 0x4, extendPacket1 0x64, extendPacket1 0x2828⟩], [
      ⟨0, 2, extendPacket1 0xf08⟩,
      ⟨0, 3, extendPacket1 0x61⟩,
      ⟨0, 4, extendPacket1 0x29c⟩,
      ⟨1, 2, extendPacket1 0x29c⟩,
      ⟨1, 3, extendPacket1 0x6180⟩,
      ⟨1, 4, extendPacket1 0x4396⟩,
      ⟨1, 5, extendPacket1 0x416b⟩,
      ⟨2, 3, extendPacket1 0x6e88⟩,
      ⟨2, 4, extendPacket1 0x270a⟩,
      ⟨2, 5, extendPacket1 0x2d7f⟩,
      ⟨3, 4, extendPacket1 0xf08⟩,
      ⟨3, 6, extendPacket1 0x51c⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x29, extendPacket1 0x79, extendPacket1 0x2a80⟩,
      ⟨extendPacket1 0x11, extendPacket1 0x81, extendPacket1 0x5500⟩,
      ⟨extendPacket1 0x1e, extendPacket1 0x8e, extendPacket1 0x6180⟩,
      ⟨extendPacket1 0x27, extendPacket1 0xa7, extendPacket1 0x303⟩,
      ⟨extendPacket1 0x28, extendPacket1 0xa8, extendPacket1 0x1e00⟩,
      ⟨extendPacket1 0x13, extendPacket1 0xb3, extendPacket1 0x303⟩], [
      ⟨0, 1, extendPacket1 0x6180⟩,
      ⟨0, 2, extendPacket1 0x1801⟩,
      ⟨0, 3, extendPacket1 0x29c⟩,
      ⟨0, 4, extendPacket1 0x1089⟩,
      ⟨0, 7, extendPacket1 0x51c⟩,
      ⟨1, 2, extendPacket1 0x2216⟩,
      ⟨1, 3, extendPacket1 0x29c⟩,
      ⟨1, 4, extendPacket1 0x208a⟩,
      ⟨1, 7, extendPacket1 0x6180⟩,
      ⟨2, 3, extendPacket1 0x5183⟩,
      ⟨2, 4, extendPacket1 0x1f81⟩,
      ⟨2, 5, extendPacket1 0x3783⟩,
      ⟨2, 6, extendPacket1 0x2802⟩,
      ⟨2, 7, extendPacket1 0x4e02⟩,
      ⟨3, 4, extendPacket1 0x780⟩,
      ⟨3, 5, extendPacket1 0x29c⟩,
      ⟨3, 6, extendPacket1 0x780⟩,
      ⟨3, 7, extendPacket1 0x780⟩,
      ⟨4, 7, extendPacket1 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x19, extendPacket1 0x9, extendPacket1 0x2a80⟩,
      ⟨extendPacket1 0x2f, extendPacket1 0x2f, extendPacket1 0x3003⟩,
      ⟨extendPacket1 0x60, extendPacket1 0x30, extendPacket1 0x660⟩,
      ⟨extendPacket1 0x14, extendPacket1 0x34, extendPacket1 0x1860⟩,
      ⟨extendPacket1 0x1b, extendPacket1 0x3b, extendPacket1 0x483⟩], [
      ⟨0, 2, extendPacket1 0x1f81⟩,
      ⟨0, 4, extendPacket1 0x1089⟩,
      ⟨1, 2, extendPacket1 0x3783⟩,
      ⟨1, 3, extendPacket1 0x29c⟩,
      ⟨1, 4, extendPacket1 0x208a⟩,
      ⟨2, 3, extendPacket1 0x1801⟩,
      ⟨2, 4, extendPacket1 0x2802⟩,
      ⟨2, 5, extendPacket1 0x2863⟩,
      ⟨3, 4, extendPacket1 0x780⟩,
      ⟨3, 5, extendPacket1 0x29c⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1c, extendPacket1 0xbc, extendPacket1 0x780⟩,
      ⟨extendPacket1 0x6c, extendPacket1 0xdc, extendPacket1 0x198⟩,
      ⟨extendPacket1 0x3, extendPacket1 0xe3, extendPacket1 0x303⟩,
      ⟨extendPacket1 0x21, extendPacket1 0xf1, extendPacket1 0x505⟩,
      ⟨extendPacket1 0x2e, extendPacket1 0xfe, extendPacket1 0x1e⟩], [
      ⟨0, 1, extendPacket1 0x3003⟩,
      ⟨0, 2, extendPacket1 0x2596⟩,
      ⟨0, 4, extendPacket1 0x1215⟩,
      ⟨1, 2, extendPacket1 0x351f⟩,
      ⟨1, 3, extendPacket1 0x2216⟩,
      ⟨1, 4, extendPacket1 0x2216⟩,
      ⟨1, 6, extendPacket1 0x29c⟩,
      ⟨1, 7, extendPacket1 0x51c⟩,
      ⟨2, 3, extendPacket1 0x2216⟩,
      ⟨2, 4, extendPacket1 0x3d97⟩,
      ⟨2, 5, extendPacket1 0x51c⟩,
      ⟨3, 4, extendPacket1 0xa14⟩,
      ⟨3, 5, extendPacket1 0x29c⟩,
      ⟨3, 6, extendPacket1 0x780⟩,
      ⟨4, 7, extendPacket1 0x780⟩,
      ⟨5, 6, extendPacket1 0x29c⟩,
      ⟨5, 7, extendPacket1 0x51c⟩,
      ⟨6, 7, extendPacket1 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x16, extendPacket1 0x6, extendPacket1 0xa0a⟩,
      ⟨extendPacket1 0xc8, extendPacket1 0x8, extendPacket1 0x2a80⟩,
      ⟨extendPacket1 0x22, extendPacket1 0x12, extendPacket1 0x6006⟩,
      ⟨extendPacket1 0xfc, extendPacket1 0x1c, extendPacket1 0x408c⟩], [
      ⟨1, 2, extendPacket1 0x4b1e⟩,
      ⟨1, 3, extendPacket1 0x631c⟩,
      ⟨1, 4, extendPacket1 0x2216⟩,
      ⟨2, 3, extendPacket1 0x888⟩,
      ⟨2, 4, extendPacket1 0x29c⟩,
      ⟨3, 4, extendPacket1 0x29c⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xf, extendPacket1 0xf, extendPacket1 0x3003⟩,
      ⟨extendPacket1 0x2d, extendPacket1 0x1d, extendPacket1 0x5005⟩,
      ⟨extendPacket1 0x42, extendPacket1 0x22, extendPacket1 0x6060⟩,
      ⟨extendPacket1 0x2, extendPacket1 0x32, extendPacket1 0x66⟩], [
      ⟨0, 1, extendPacket1 0x5183⟩,
      ⟨0, 2, extendPacket1 0x2216⟩,
      ⟨0, 4, extendPacket1 0x1215⟩,
      ⟨1, 2, extendPacket1 0x4396⟩,
      ⟨1, 3, extendPacket1 0x410a⟩,
      ⟨1, 4, extendPacket1 0x4396⟩,
      ⟨1, 5, extendPacket1 0x410a⟩,
      ⟨2, 3, extendPacket1 0x2216⟩,
      ⟨2, 4, extendPacket1 0xa14⟩,
      ⟨2, 5, extendPacket1 0x2216⟩,
      ⟨3, 4, extendPacket1 0xa14⟩,
      ⟨4, 5, extendPacket1 0x2fd⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xde, extendPacket1 0xe, extendPacket1 0x208a⟩,
      ⟨extendPacket1 0x56, extendPacket1 0x16, extendPacket1 0x1806⟩,
      ⟨extendPacket1 0xd, extendPacket1 0x3d, extendPacket1 0x408c⟩,
      ⟨extendPacket1 0x24, extendPacket1 0x44, extendPacket1 0x7800⟩], [
      ⟨0, 1, extendPacket1 0x6180⟩,
      ⟨0, 2, extendPacket1 0x208a⟩,
      ⟨0, 3, extendPacket1 0x29c⟩,
      ⟨0, 4, extendPacket1 0x29c⟩,
      ⟨1, 2, extendPacket1 0x1a9d⟩,
      ⟨1, 3, extendPacket1 0x208a⟩,
      ⟨1, 4, extendPacket1 0x4396⟩,
      ⟨1, 5, extendPacket1 0x6180⟩,
      ⟨1, 6, extendPacket1 0x6180⟩,
      ⟨2, 3, extendPacket1 0x4416⟩,
      ⟨2, 4, extendPacket1 0x1089⟩,
      ⟨2, 5, extendPacket1 0x208a⟩,
      ⟨2, 6, extendPacket1 0x1801⟩,
      ⟨3, 4, extendPacket1 0xd94⟩,
      ⟨3, 5, extendPacket1 0x29c⟩,
      ⟨4, 5, extendPacket1 0x29c⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x7, extendPacket1 0x87, extendPacket1 0x303⟩,
      ⟨extendPacket1 0x8, extendPacket1 0x88, extendPacket1 0x780⟩,
      ⟨extendPacket1 0x25, extendPacket1 0x95, extendPacket1 0x505⟩,
      ⟨extendPacket1 0x2a, extendPacket1 0x9a, extendPacket1 0x186⟩], [
      ⟨0, 1, extendPacket1 0x3003⟩,
      ⟨0, 2, extendPacket1 0x2596⟩,
      ⟨0, 4, extendPacket1 0x1215⟩,
      ⟨1, 2, extendPacket1 0x3003⟩,
      ⟨1, 3, extendPacket1 0x208a⟩,
      ⟨1, 4, extendPacket1 0x2216⟩,
      ⟨2, 3, extendPacket1 0x2216⟩,
      ⟨2, 4, extendPacket1 0x3d97⟩,
      ⟨3, 4, extendPacket1 0xd94⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x46, extendPacket1 0x46, extendPacket1 0x1818⟩,
      ⟨extendPacket1 0x2b, extendPacket1 0x4b, extendPacket1 0xc12⟩,
      ⟨extendPacket1 0x6, extendPacket1 0x56, extendPacket1 0x140a⟩], [
      ⟨0, 1, extendPacket1 0x208a⟩,
      ⟨0, 2, extendPacket1 0x2f82⟩,
      ⟨0, 6, extendPacket1 0x29c⟩,
      ⟨1, 2, extendPacket1 0x2216⟩,
      ⟨1, 3, extendPacket1 0x2216⟩,
      ⟨1, 4, extendPacket1 0x208a⟩,
      ⟨2, 3, extendPacket1 0x2802⟩,
      ⟨2, 4, extendPacket1 0x3f0b⟩,
      ⟨2, 6, extendPacket1 0xa14⟩,
      ⟨3, 4, extendPacket1 0xf08⟩,
      ⟨3, 6, extendPacket1 0xa14⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xb, extendPacket1 0x6b, extendPacket1 0x483⟩,
      ⟨extendPacket1 0x1d, extendPacket1 0x6d, extendPacket1 0x1089⟩,
      ⟨extendPacket1 0x26, extendPacket1 0x76, extendPacket1 0x140a⟩], [
      ⟨0, 1, extendPacket1 0x3003⟩,
      ⟨0, 2, extendPacket1 0x351f⟩,
      ⟨1, 2, extendPacket1 0x208a⟩,
      ⟨1, 3, extendPacket1 0x208a⟩,
      ⟨1, 4, extendPacket1 0x208a⟩,
      ⟨2, 3, extendPacket1 0x329f⟩,
      ⟨2, 4, extendPacket1 0x3f0b⟩,
      ⟨3, 4, extendPacket1 0xf08⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x5, extendPacket1 0xb5, extendPacket1 0x2d⟩,
      ⟨extendPacket1 0xa, extendPacket1 0xba, extendPacket1 0x66⟩,
      ⟨extendPacket1 0x17, extendPacket1 0xd7, extendPacket1 0x4b⟩], [
      ⟨0, 1, extendPacket1 0x20eb⟩,
      ⟨0, 2, extendPacket1 0x2216⟩,
      ⟨0, 4, extendPacket1 0x29c⟩,
      ⟨0, 5, extendPacket1 0x61⟩,
      ⟨0, 6, extendPacket1 0x61⟩,
      ⟨1, 2, extendPacket1 0x208a⟩,
      ⟨1, 3, extendPacket1 0x2216⟩,
      ⟨1, 4, extendPacket1 0x29c⟩,
      ⟨1, 5, extendPacket1 0x20eb⟩,
      ⟨1, 6, extendPacket1 0x208a⟩,
      ⟨2, 3, extendPacket1 0x2216⟩,
      ⟨2, 4, extendPacket1 0xa14⟩,
      ⟨2, 5, extendPacket1 0x20eb⟩,
      ⟨2, 6, extendPacket1 0x208a⟩,
      ⟨3, 4, extendPacket1 0xa14⟩,
      ⟨3, 5, extendPacket1 0x61⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x1a, extendPacket1 0xea, extendPacket1 0x1860⟩,
      ⟨extendPacket1 0xc, extendPacket1 0xec, extendPacket1 0x660⟩,
      ⟨extendPacket1 0xb3, extendPacket1 0x3, extendPacket1 0x3003⟩,
      ⟨extendPacket1 0x74, extendPacket1 0x4, extendPacket1 0x6600⟩,
      ⟨extendPacket1 0x7b, extendPacket1 0xb, extendPacket1 0x4803⟩], [
      ⟨0, 1, extendPacket1 0x6180⟩,
      ⟨0, 2, extendPacket1 0xa14⟩,
      ⟨0, 3, extendPacket1 0x1215⟩,
      ⟨1, 2, extendPacket1 0x780⟩,
      ⟨1, 3, extendPacket1 0x2216⟩,
      ⟨1, 5, extendPacket1 0x61⟩,
      ⟨1, 7, extendPacket1 0x649c⟩,
      ⟨2, 3, extendPacket1 0x6600⟩,
      ⟨2, 5, extendPacket1 0x1fe0⟩,
      ⟨2, 6, extendPacket1 0x1f81⟩,
      ⟨2, 7, extendPacket1 0x7e01⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0xc7, extendPacket1 0x7, extendPacket1 0xa41⟩,
      ⟨extendPacket1 0xaa, extendPacket1 0xa, extendPacket1 0x5280⟩,
      ⟨extendPacket1 0x34, extendPacket1 0x14, extendPacket1 0x7800⟩,
      ⟨extendPacket1 0x59, extendPacket1 0x19, extendPacket1 0x20c1⟩], [
      ⟨0, 1, extendPacket1 0x61⟩,
      ⟨0, 2, extendPacket1 0x2863⟩,
      ⟨0, 3, extendPacket1 0x2fd⟩,
      ⟨0, 4, extendPacket1 0x61⟩,
      ⟨1, 2, extendPacket1 0x7981⟩,
      ⟨1, 3, extendPacket1 0x6180⟩,
      ⟨1, 4, extendPacket1 0x6180⟩,
      ⟨2, 3, extendPacket1 0x1215⟩,
      ⟨2, 4, extendPacket1 0x3003⟩,
      ⟨3, 4, extendPacket1 0x888⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x18, extendPacket1 0xd8, extendPacket1 0x4b00⟩,
      ⟨extendPacket1 0x15, extendPacket1 0xe5, extendPacket1 0x909⟩,
      ⟨extendPacket1 0xa5, extendPacket1 0x5, extendPacket1 0x4209⟩], [
      ⟨0, 1, extendPacket1 0x6180⟩,
      ⟨0, 2, extendPacket1 0x2f82⟩,
      ⟨0, 5, extendPacket1 0x1089⟩,
      ⟨0, 6, extendPacket1 0x1089⟩,
      ⟨0, 7, extendPacket1 0x1595⟩,
      ⟨1, 2, extendPacket1 0x6600⟩,
      ⟨1, 3, extendPacket1 0x631c⟩,
      ⟨1, 4, extendPacket1 0x6180⟩,
      ⟨1, 6, extendPacket1 0x6180⟩,
      ⟨1, 7, extendPacket1 0x649c⟩,
      ⟨2, 3, extendPacket1 0x2802⟩,
      ⟨2, 4, extendPacket1 0x2f82⟩,
      ⟨2, 5, extendPacket1 0x1d1d⟩,
      ⟨2, 6, extendPacket1 0x388b⟩,
      ⟨2, 7, extendPacket1 0x351f⟩,
      ⟨3, 6, extendPacket1 0xf08⟩,
      ⟨3, 7, extendPacket1 0x51c⟩,
      ⟨4, 7, extendPacket1 0x780⟩,
      ⟨5, 7, extendPacket1 0x51c⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x6d, extendPacket1 0xd, extendPacket1 0x1441⟩,
      ⟨extendPacket1 0x91, extendPacket1 0x11, extendPacket1 0x1441⟩], [
      ⟨0, 2, extendPacket1 0x61⟩,
      ⟨0, 3, extendPacket1 0x61⟩,
      ⟨0, 4, extendPacket1 0x61⟩,
      ⟨2, 3, extendPacket1 0x1215⟩,
      ⟨2, 4, extendPacket1 0x1f81⟩,
      ⟨3, 4, extendPacket1 0xf08⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3319


namespace Levine.ChartWalshPrice.SignedPivot4_3319

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 3319 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3319 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3319


namespace Levine.ChartWalshPrice.SignedPivot4_3319

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 3319 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3319


namespace Levine.ChartWalshPrice.SignedPivot4_3319

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3319
