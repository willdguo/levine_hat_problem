import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot6_470Parts.Part032

namespace Levine.ChartWalshPrice.SignedPivot6_470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_50a949e052c4201b

abbrev addr1 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme2 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_c99f6e3d59b99a3c

abbrev addr2 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme3 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_f55e7c12bae5dbbb

def addr3 : ℕ → ℕ := fun j => match j with
      | 57 => 4102
      | _ => 0

abbrev scheme4 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_acb43fe6b3eeb8c5

abbrev addr4 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme5 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_8251af93c27cb012

def addr5 : ℕ → ℕ := fun j => match j with
      | 50 => 4098
      | 53 => 680
      | 57 => 684
      | _ => 0

abbrev scheme6 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_f8627b76ebaed6c3

abbrev addr6 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme7 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_ae8e75c30b8c9b69

def addr7 : ℕ → ℕ := fun j => match j with
      | 53 => 688
      | 54 => 4114
      | 57 => 4106
      | _ => 0

abbrev scheme8 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_8ec2db3490b656b0

def addr8 : ℕ → ℕ := fun j => match j with
      | 22 => 692
      | _ => 0

abbrev scheme9 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_bf90f40a728b6c9b

def addr9 : ℕ → ℕ := fun j => match j with
      | 53 => 4110
      | 57 => 696
      | _ => 0

abbrev scheme10 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_a98ce0a38c0c6511

abbrev addr10 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme11 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_2f73e6aa9d30bd08

abbrev addr11 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme12 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_589bac0bd4a0783e

abbrev addr12 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme13 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_547d1dee183e8cfb

abbrev addr13 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme14 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_50cf973ada4a083f

abbrev addr14 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme15 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_e1d421cc799579d2

abbrev addr15 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_7c21e8870a53aac3

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_3c11b64cb9f4a589

def addr17 : ℕ → ℕ := fun j => match j with
      | 1021 => 4
      | 2391 => 78
      | 2651 => 82
      | 2846 => 8
      | _ => 0

abbrev scheme18 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_6bf63e47dfd30fd4

def addr18 : ℕ → ℕ := fun j => match j with
      | 871 => 86
      | 1014 => 12
      | 2985 => 16
      | 3341 => 20
      | _ => 0

abbrev scheme19 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_7b1f90abe9dc6149

def addr19 : ℕ → ℕ := fun j => readGuide #[0x5e000000000000002c000000000000005a000000000000000000000000000000000000005c000000000000000000000000000000000000000000000000000000000000006a0000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000002000000000000000000000001c00000000000000380000000000000034000000000000003c000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000fa0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000240000000000000000000000000000000000000000000000000000000000000018000000000000000000000054000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000005000000000000000000000014a000000000000000000000000000000000000000000000000000000000000000000000066000000000000006200000000000000000000004c000000f60000000000000000000000480000000000000000000000000000000000000000000000000000004400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f200000000000000580000006e] (j % 146)

abbrev scheme20 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_d581fd186c25d4ae

def addr20 : ℕ → ℕ := fun j => readGuide #[0x600000008000000102000000000000007000000076000000680000000000000000000000000000007400000064000000000000014e0000007800000000000000fe00000000000000720000000000000000000000000000006c0000007c000000000000000000000000] (j % 30)

abbrev scheme21 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_5d1a1f20096b26f1

def addr21 : ℕ → ℕ := fun j => readGuide #[0x8c0000008400000088000000000000007e0000000000000000000000000000007a0000000000000000000000000000000000000000] (j % 14)

abbrev scheme22 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_f1d51031f10e3ab1

def addr22 : ℕ → ℕ := fun j => readGuide #[0x106000000000000000000000000000000000000009400000090000000a80000010a00000000000000ac00000098000000000000000000000000000000000000000000000082000000000000000000000000000000000000009c00000000000000a400000000000000000000000000000000000000a0000000000000000000000000] (j % 33)

abbrev scheme23 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57d5d5331ce37fd6

def addr23 : ℕ → ℕ := fun j => readGuide #[0x116000000b80000010e000000bc000000b00000000000000112000000b40000000000000086] (j % 12)

abbrev scheme24 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ac655a24c07ad398

def addr24 : ℕ → ℕ := fun j => match j with
      | 1741 => 192
      | 3433 => 196
      | 3817 => 386
      | 3881 => 200
      | _ => 0

abbrev scheme25 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_793cf3fcf9749efd

def addr25 : ℕ → ℕ := fun j => readGuide #[0x100000000000000000000000000000000fc0000017200000092000000e80000000000000000000000d8000000e4000000f800000000000000000000000000000000000000000000016e0000008e00000000000000f40000011a0000000000000000000000f000000000000000000000012200000000000000000000000000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000ec0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001520000010c0000000000000000000000000000011e0000000000000000000000000000008a000000000000000000000000000000000000000000000000000000d4000000000000000000000000000000000000000000000000000000000000000000000000000000d0000000000000000000000000000000000000000000000000000001080000000000000000000000dc0000000000000000000000000000010400000000000000cc00000000000000000000000000000000] (j % 108)

abbrev scheme26 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_73a4e2741c496f50

def addr26 : ℕ → ℕ := fun j => readGuide #[0x110000000000000011400000000000001200000011800000000000001560000011c] (j % 10)

abbrev scheme27 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c8463234dbd63d8c

def addr27 : ℕ → ℕ := fun j => readGuide #[0x12c0000013000000000000001280000000000000000000000000000000200000000000000000000012400000096000000000000000600000000] (j % 17)

abbrev scheme28 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_8a315e0bab7f2203

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_3893178e4d8d96bf

def addr29 : ℕ → ℕ := fun j => match j with
      | 3407 => 308
      | 3865 => 312
      | _ => 0

abbrev scheme30 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_32a94e5b60bea2f0

def addr30 : ℕ → ℕ := fun j => readGuide #[0x1440000013c0000015400000000000001400000014c0000015000000000000000000000000000000000000000000000000000000000000000000000009e0000016000000000000000000000015c0000000000000000000000000000000e000000000000014800000126000000000000000a000001580000000000000000000000000000009a] (j % 34)

abbrev scheme31 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_d754448abb15d022

def addr31 : ℕ → ℕ := fun j => readGuide #[0x12e0000000000000000000000000000016c00000164000000000000012a00000000000001680000000000000000000000000000000000000000000000000000017400000000000000000000000000000000000000aa00000000000000a6000000a200000170000000000000000000000000] (j % 30)

abbrev scheme32 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_b9044fdae1853cf9

def addr32 : ℕ → ℕ := fun j => match j with
      | 1010 => 376
      | 3698 => 380
      | _ => 0

abbrev scheme33 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_de8d179a944a7f7d

def addr33 : ℕ → ℕ := fun j => readGuide #[0xae0000000000000000000001840000018c000001980000000000000000000001940000000000000000000000b200000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000001200000000000000160000018800000000000001800000019000000000] (j % 31)

abbrev scheme34 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e5eaea70aa3476ec

def addr34 : ℕ → ℕ := fun j => readGuide #[0x19c000000000000000000000000000000b6000001a40000015a0000000000000000000001a0000000000000015e00000000000001b0000000ba000000000000000000000000000000000000000000000000000000000000000000000000000001b4000001ac000000000000000000000000000000000000000000000000000001a8] (j % 33)

abbrev scheme35 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9a7bd2f40b8b4bf8

def addr35 : ℕ → ℕ := fun j => readGuide #[0xbe000000000000000000000000000001d0000001cc000001c8000000c20000000000000000000001b800000000000001bc000001c0000001c4] (j % 17)

abbrev scheme36 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_83e629b4ec102aac

def addr36 : ℕ → ℕ := fun j => match j with
      | 490 => 390
      | _ => 0

abbrev scheme37 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c1d3d2235859bc2e

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e0f8efc533f819db

def addr38 : ℕ → ℕ := fun j => match j with
      | 1450 => 468
      | 1468 => 472
      | 3562 => 198
      | _ => 0

abbrev scheme39 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_4312e2679ae9b1db

def addr39 : ℕ → ℕ := fun j => readGuide #[0x1e400000000000001e800000000000000000000000000000000000000000000016200000000000001f0000000000000000000000000000001ec000000000000000000000000000001f4000001dc0000000000000000000000000000000000000132000000000000000000000000000000000000000000000000000001fc00000000000000ce00000000000000ca000001e0000000000000000000000136000001f80000000000000000] (j % 43)

abbrev scheme40 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_0c8f2a079f15c793

def addr40 : ℕ → ℕ := fun j => match j with
      | 935 => 512
      | 1165 => 358
      | 1167 => 210
      | 1359 => 516
      | _ => 0

abbrev scheme41 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_93ffeb8745fb4376

def addr41 : ℕ → ℕ := fun j => readGuide #[0x2140000021000000000000002080000000000000000000000000000020c0000001e000000d6000000000000000000000022] (j % 13)

abbrev scheme42 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_3ce8454a6dbfbcd5

def addr42 : ℕ → ℕ := fun j => match j with
      | 3947 => 536
      | _ => 0

abbrev scheme43 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_32df1a1fc81ee662

def addr43 : ℕ → ℕ := fun j => readGuide #[0xda000002200000021c0000013a000000000000022400000000] (j % 7)

abbrev scheme44 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_709d807bfb60e5b9

def addr44 : ℕ → ℕ := fun j => readGuide #[0x234000000000000000000000230000000000000002a0000000000000000000000000000022c000002380000023c000002280000000000000000000000000000000000000026] (j % 19)

abbrev scheme45 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_feff5560ef495726

def addr45 : ℕ → ℕ := fun j => readGuide #[0x3e000000000000024000000000000000000000026400000260000000000000000000000000000002580000000000000000000000000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000000000000000000000000000000000000000027c0000000000000000000000000000025c0000000000000000000000000000000000000278000000000000024c00000000000000000000000000000000000000000000000000000000000000e6000001420000000000000250000002700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e20000026c0000000000000274000000000000013e0000000000000000000002440000016a000000000000000000000000000000de000000000000017600000000000000320000000000000000000000000000000000000000000000000000002e000000000000017a0000000000000000000000000000000000000268000000000000003600000000000000000000004200000000000002540000024800000000000000000000003a] (j % 111)

abbrev scheme46 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_520c750c4cb46653

def addr46 : ℕ → ℕ := fun j => readGuide #[0x2900000000000000000000000000000029c000000460000028c00000000000000000000029400000000000000000000004a0000000000000000000000000000000000000000000000000000017e000000000000000000000000000000ea0000028800000000000000ee00000298000000000000000000000000000000000000028400000000000000000000000000000000] (j % 37)

abbrev scheme47 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_1243c8aca172f038

abbrev addr47 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme48 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_67f295c6df6000a9

def addr48 : ℕ → ℕ := fun j => match j with
      | 1002 => 672
      | 3562 => 676
      | _ => 0

abbrev scheme49 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_cd88204cef2a2bfb

abbrev addr49 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme50 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9f81a3131bf34d9e

def addr50 : ℕ → ℕ := fun j => match j with
      | 1866 => 326
      | _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨6, some ⟨scheme1, [5], addr1⟩⟩
  | 2 => ⟨6, some ⟨scheme2, [0, 2], addr2⟩⟩
  | 3 => ⟨6, some ⟨scheme3, [0, 25], addr3⟩⟩
  | 4 => ⟨6, some ⟨scheme4, [5], addr4⟩⟩
  | 5 => ⟨6, some ⟨scheme5, [0], addr5⟩⟩
  | 6 => ⟨6, some ⟨scheme6, [0, 25], addr6⟩⟩
  | 7 => ⟨6, some ⟨scheme7, [0, 25], addr7⟩⟩
  | 8 => ⟨6, some ⟨scheme8, [0, 25], addr8⟩⟩
  | 9 => ⟨6, some ⟨scheme9, [0, 25], addr9⟩⟩
  | 10 => ⟨6, some ⟨scheme10, [0], addr10⟩⟩
  | 11 => ⟨6, some ⟨scheme11, [5], addr11⟩⟩
  | 12 => ⟨6, some ⟨scheme12, [0, 18], addr12⟩⟩
  | 13 => ⟨6, some ⟨scheme13, [21], addr13⟩⟩
  | 14 => ⟨6, some ⟨scheme14, [0, 25], addr14⟩⟩
  | 15 => ⟨6, some ⟨scheme15, [0], addr15⟩⟩
  | 16 => ⟨12, some ⟨scheme16, [0, 1, 25, 26, 2, 27, 3, 28], addr16⟩⟩
  | 17 => ⟨12, some ⟨scheme17, [0, 1, 29, 4, 25, 26, 30, 5, 31, 6, 32, 33], addr17⟩⟩
  | 18 => ⟨12, some ⟨scheme18, [5, 0, 31, 30, 26, 34, 1, 33, 2, 28, 35], addr18⟩⟩
  | 19 => ⟨12, some ⟨scheme19, [0, 29, 25, 33, 7, 36, 37, 1, 4, 27, 30, 8, 9, 38, 39, 40], addr19⟩⟩
  | 20 => ⟨12, some ⟨scheme20, [0, 30, 29, 36, 10, 37, 26, 5, 25, 38, 6, 39, 11, 12, 13, 14, 41, 42], addr20⟩⟩
  | 21 => ⟨12, some ⟨scheme21, [0, 2, 36, 41, 25, 30, 26, 12, 40, 6, 13, 29, 38, 34, 28, 33, 43], addr21⟩⟩
  | 22 => ⟨12, some ⟨scheme22, [0, 26, 36, 39, 15, 25, 37, 5, 30, 28, 35, 31, 38, 42, 16, 44], addr22⟩⟩
  | 23 => ⟨12, some ⟨scheme23, [0, 8, 25, 26, 30, 17, 38, 32, 3, 14, 29, 28, 45, 46], addr23⟩⟩
  | 24 => ⟨12, some ⟨scheme24, [0, 5, 25, 2, 30, 11, 37, 14, 45, 27], addr24⟩⟩
  | 25 => ⟨12, some ⟨scheme25, [0, 25, 27, 36, 26, 30, 11, 41, 38, 47, 10, 34, 33, 48, 49, 50, 51], addr25⟩⟩
  | 26 => ⟨12, some ⟨scheme26, [0, 30, 8, 37, 25, 1, 45, 26, 38, 28], addr26⟩⟩
  | 27 => ⟨12, some ⟨scheme27, [0, 14, 25, 2, 26, 30, 11, 17, 12, 32, 29, 27, 28, 52], addr27⟩⟩
  | 28 => ⟨12, some ⟨scheme28, [8, 14, 0, 37, 25, 10, 11, 17], addr28⟩⟩
  | 29 => ⟨12, some ⟨scheme29, [1, 0, 29, 28, 26, 31, 11, 14, 45, 53], addr29⟩⟩
  | 30 => ⟨12, some ⟨scheme30, [0, 29, 37, 4, 25, 18, 30, 40, 12, 38, 39, 34, 33], addr30⟩⟩
  | 31 => ⟨12, some ⟨scheme31, [0, 18, 38, 30, 2, 8, 47, 34, 37, 31, 19, 11, 35], addr31⟩⟩
  | 32 => ⟨12, some ⟨scheme32, [5, 26, 0, 49, 12, 25, 18, 41, 38, 37, 28, 42, 54], addr32⟩⟩
  | 33 => ⟨12, some ⟨scheme33, [0, 25, 6, 30, 28, 8, 37, 4, 5, 40, 45, 27, 36, 34, 55], addr33⟩⟩
  | 34 => ⟨12, some ⟨scheme34, [0, 30, 12, 4, 29, 37, 38, 25, 26, 14, 17, 27, 48, 36, 34, 28, 20, 56], addr34⟩⟩
  | 35 => ⟨12, some ⟨scheme35, [0, 26, 8, 49, 5, 10, 25, 30, 37, 41, 38, 11, 13, 1, 54, 33], addr35⟩⟩
  | 36 => ⟨12, some ⟨scheme36, [1, 26, 8, 36, 19, 31, 33, 0, 29, 38], addr36⟩⟩
  | 37 => ⟨12, some ⟨scheme37, [0, 14, 37, 31, 26, 8, 28], addr37⟩⟩
  | 38 => ⟨12, some ⟨scheme38, [0, 15, 38, 30, 8, 31, 26, 47, 5, 27, 1], addr38⟩⟩
  | 39 => ⟨12, some ⟨scheme39, [0, 26, 12, 49, 15, 30, 38, 29, 37, 33, 19, 14, 42, 25, 39, 34, 41], addr39⟩⟩
  | 40 => ⟨12, some ⟨scheme40, [11, 30, 12, 25, 0, 37, 14, 1, 26, 57], addr40⟩⟩
  | 41 => ⟨12, some ⟨scheme41, [0, 29, 4, 31, 8, 27, 37, 5, 38, 33, 10, 15, 32, 26, 50], addr41⟩⟩
  | 42 => ⟨12, some ⟨scheme42, [0, 5, 30, 26, 2, 10], addr42⟩⟩
  | 43 => ⟨12, some ⟨scheme43, [0, 30, 21, 28, 26, 25, 48, 37, 11, 19, 58], addr43⟩⟩
  | 44 => ⟨12, some ⟨scheme44, [0, 37, 5, 22, 27, 4, 25, 26, 41, 38, 12, 34, 29, 43, 30], addr44⟩⟩
  | 45 => ⟨12, some ⟨scheme45, [0, 25, 8, 30, 14, 37, 22, 5, 29, 59, 7, 12, 36, 11, 1, 35, 26, 23, 60], addr45⟩⟩
  | 46 => ⟨12, some ⟨scheme46, [0, 25, 30, 38, 4, 11, 37, 5, 22, 27, 39, 34, 33, 61], addr46⟩⟩
  | 47 => ⟨12, some ⟨scheme47, [21, 11, 25, 37, 0, 22, 19], addr47⟩⟩
  | 48 => ⟨12, some ⟨scheme48, [0, 29, 18, 37, 25, 26, 12, 21, 38, 60, 24, 62], addr48⟩⟩
  | 49 => ⟨12, some ⟨scheme49, [21, 0, 14, 30, 26, 25, 24], addr49⟩⟩
  | 50 => ⟨12, some ⟨scheme50, [21, 5, 29, 37, 25, 30, 26, 36, 24], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x0]

end Levine.ChartWalshPrice.SignedPivot6_470
