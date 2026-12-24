import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_817Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_817

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_817


namespace Levine.ChartWalshPrice.SignedPivot4_817

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 817 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_817


namespace Levine.ChartWalshPrice.SignedPivot4_817

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x46000000470000004500000000000000440000000000000048] (j % 7)

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x490000004b0000004d0000004a0000004c] (j % 5)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 0 => 78
      | 10 => 79
      | 12 => 80
      | 14 => 81
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => readGuide #[0x53000000560000005200000055000000000000005400000057] (j % 7)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 2 => 88
      | 12 => 89
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 2 => 90
      | 6 => 91
      | 10 => 92
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 0 => 93
      | 12 => 94
      | 14 => 95
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0x62000000650000006100000064000000600000006300000000] (j % 7)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 0 => 102
      | 12 => 103
      | 14 => 104
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => readGuide #[0x6a00000000000000690000006c000000000000006b0000006d] (j % 7)

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => readGuide #[0x7200000070000000710000006f000000000000006e] (j % 9)

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => readGuide #[0x7300000075000000770000007400000076] (j % 5)

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => match j with
      | 2 => 120
      | 10 => 121
      | 12 => 122
      | 14 => 123
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => match j with
      | 4 => 124
      | 6 => 125
      | 8 => 126
      | 10 => 127
      | _ => 0

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => readGuide #[0x83000000850000008200000084000000810000000000000080] (j % 9)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => match j with
      | 203 => 1
      | _ => 0

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 54 => 2
      | 65 => 3
      | 180 => 4
      | _ => 0

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

def addr21 : ℕ → ℕ := fun j => match j with
      | 92 => 5
      | 156 => 6
      | _ => 0

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => readGuide #[0xb000000070000000a00000009000000000000000c000000000000000000000008] (j % 13)

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => match j with
      | 119 => 13
      | 250 => 14
      | _ => 0

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

def addr28 : ℕ → ℕ := fun j => match j with
      | 85 => 15
      | _ => 0

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

def addr29 : ℕ → ℕ := fun j => match j with
      | 27 => 16
      | 67 => 17
      | 115 => 18
      | 177 => 19
      | _ => 0

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

def addr30 : ℕ → ℕ := fun j => match j with
      | 9 => 20
      | 115 => 21
      | _ => 0

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

def addr31 : ℕ → ℕ := fun j => match j with
      | 27 => 22
      | 177 => 23
      | _ => 0

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

def addr32 : ℕ → ℕ := fun j => match j with
      | 9 => 24
      | _ => 0

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

def addr33 : ℕ → ℕ := fun j => match j with
      | 77 => 25
      | _ => 0

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

def addr34 : ℕ → ℕ := fun j => match j with
      | 3 => 26
      | _ => 0

abbrev scheme35 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_881dbb44acb94192

abbrev addr35 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

def addr37 : ℕ → ℕ := fun j => match j with
      | 67 => 27
      | _ => 0

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

def addr38 : ℕ → ℕ := fun j => match j with
      | 77 => 28
      | 157 => 29
      | _ => 0

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

def addr39 : ℕ → ℕ := fun j => match j with
      | 9 => 30
      | _ => 0

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

def addr40 : ℕ → ℕ := fun j => match j with
      | 23 => 31
      | 81 => 32
      | 83 => 33
      | 115 => 34
      | _ => 0

abbrev scheme41 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_eb14a9ed75c0252c

def addr41 : ℕ → ℕ := fun j => match j with
      | 9 => 35
      | 23 => 36
      | 83 => 37
      | _ => 0

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => readGuide #[0x2600000028000000290000002c000000270000002a0000002b] (j % 7)

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

def addr43 : ℕ → ℕ := fun j => match j with
      | 9 => 45
      | _ => 0

abbrev scheme44 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_65c90a218861fe5f

def addr44 : ℕ → ℕ := fun j => match j with
      | 102 => 46
      | 171 => 47
      | _ => 0

abbrev scheme45 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a7aa897fa89a2339

def addr45 : ℕ → ℕ := fun j => match j with
      | 119 => 48
      | 255 => 49
      | _ => 0

abbrev scheme46 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d9cfe220d462cdf9

def addr46 : ℕ → ℕ := fun j => match j with
      | 171 => 50
      | 221 => 51
      | _ => 0

abbrev scheme47 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_9953afa94d668d96

def addr47 : ℕ → ℕ := fun j => readGuide #[0x3900000037000000000000000000000035000000360000003400000038] (j % 9)

abbrev scheme48 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d6b992f07b5a2046

def addr48 : ℕ → ℕ := fun j => match j with
      | 153 => 58
      | 171 => 59
      | _ => 0

abbrev scheme49 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_59339bc3a06abb6f

def addr49 : ℕ → ℕ := fun j => readGuide #[0x3e00000000000000000000003f000000400000003d00000000000000000000003c00000000] (j % 10)

abbrev scheme50 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7d424a298d87e5aa

def addr50 : ℕ → ℕ := fun j => match j with
      | 21 => 65
      | 85 => 66
      | 153 => 67
      | _ => 0

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9e7e15cce42696a9

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e2857df161637798

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_beae82de70841666

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_b22d269109495c83

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e5dc0571836b89b2

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme57 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c8f2169fc2d0ad55

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_bc707a7627ca46a9

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ea831c778923dd1d

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_92a0b87bc05db073

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme61 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_204ce0ffcee97d57

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e665ce405d1e3da5

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e21cc90f1cb3b15c

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme64 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_dbde4308a1e176d1

abbrev addr64 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ccf3541d7555bf6b

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [14, 2, 15], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [14, 2, 16, 17], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [14, 0, 17], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [14, 2, 17], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [14, 0, 17, 18], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [14, 2, 17, 19], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [14, 12, 17, 18], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [14, 2, 17], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [14, 0, 16, 17], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [14, 0, 19], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [14, 2, 17, 18], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [14, 2, 17, 18], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [14, 9, 19, 17], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [14, 0, 17, 18], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [14, 2, 17], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 14, 3, 15, 16, 17, 18, 19, 20, 7, 21, 22, 23, 24], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 14, 15, 3, 25, 16, 26, 27, 2, 4], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 14, 15, 28, 16, 29, 7, 30, 31, 27, 32, 33, 34, 35, 36], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 14, 31, 26, 6, 37, 38], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 14, 15, 18, 16, 8, 39, 40, 41], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 14, 33, 38, 42, 21, 43, 39, 30, 28, 34, 44], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 14, 1, 15, 45, 2, 37, 21, 29], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 14, 15, 1, 33, 2, 45, 46, 39, 34, 31, 47], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 15, 14, 16, 43, 2, 25, 18, 48, 47, 49, 50, 7, 1, 39, 30, 51], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 14, 16, 15, 9, 45, 52, 53, 3, 40, 33, 46], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 14, 15, 1, 16, 18, 51, 39, 40, 10, 54, 28, 47], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 14, 15, 7, 33, 31, 45, 39, 54, 34, 18, 41, 48, 55], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 15, 2, 16, 50, 52, 7, 33, 56, 28], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 15, 16, 2, 18, 10, 47, 57, 7, 4, 39, 28, 43, 58, 59, 60, 61, 62], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 14, 15, 33, 56, 63, 34, 2, 64, 65], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 14, 15, 8, 16, 9, 29, 25, 66, 33, 52, 11, 67, 68], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 14, 15, 7, 55, 57, 1, 40, 61, 2, 8, 51, 64, 34, 66, 69, 70], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 14, 15, 8, 51, 16, 18, 46, 11, 71, 9, 39], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0, 14, 15, 46, 6, 26, 16, 64, 31, 72, 73], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0, 14, 8, 45, 15, 41, 56, 6, 9, 26, 16], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 14, 15, 7, 33, 56, 2, 10, 55, 22], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 14, 15, 3, 56, 59, 19, 8, 33, 66, 2, 28, 68, 74, 75], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0, 14, 15, 10, 60, 59, 50, 8, 11, 18, 30, 47, 76], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 14, 45, 15, 50, 26, 2, 33], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [0, 14, 15, 2, 77, 43, 52, 58, 25, 78], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [0, 14, 15, 69, 33, 32, 18, 79, 7, 45, 31], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0, 14, 15, 41, 42, 28, 34, 2, 5, 33, 43, 12], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0, 14, 45, 8, 15, 33, 2, 63, 60, 27, 36, 65, 50], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [0, 14, 18, 15, 74, 2, 51, 80, 60, 57, 10, 1, 81, 82, 83], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [0, 14, 15, 2, 60, 73, 43, 56, 3, 10, 40, 80, 13], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [0, 14, 15, 10, 43, 60, 46, 77, 25, 2, 39, 84, 5, 85, 86, 87], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [0, 14, 15, 2, 54, 10, 43, 88, 80, 89, 18], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [0, 14, 15, 2, 5, 39, 43, 80, 90, 7, 40, 81, 89, 60, 36, 62, 91], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [0, 14, 15, 65, 16, 5, 8, 71, 92, 93, 84, 94, 95, 6, 21, 68, 50, 96, 97], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [0, 14, 10, 15, 60, 31, 80, 2, 50, 73, 26, 21, 32], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 14, 1, 15, 16, 17, 18], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [14, 1, 2], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [2], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 1, 14, 15], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [2, 0, 3], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [2, 14, 1, 19, 20, 3], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [2, 1, 19, 21, 22], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 2, 19, 3, 23, 1], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [0, 14, 17, 2, 24, 25, 4], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [2, 1, 15, 5, 18], addr60⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [0, 1, 19, 2, 16, 6, 23], addr61⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [2, 0], addr62⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [0, 23, 2, 19, 1, 24, 17, 26], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [2], addr64⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [2, 0], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x870000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

end Levine.ChartWalshPrice.SignedPivot4_817


namespace Levine.ChartWalshPrice.SignedPivot4_817

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidImage0 : Star.test grid4.rotate plan pool guard hints bank ⟨0, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage1 : Star.test grid4.rotate plan pool guard hints bank ⟨1, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage2 : Star.test grid4.rotate plan pool guard hints bank ⟨2, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage3 : Star.test grid4.rotate plan pool guard hints bank ⟨3, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage4 : Star.test grid4.rotate plan pool guard hints bank ⟨4, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage5 : Star.test grid4.rotate plan pool guard hints bank ⟨5, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage6 : Star.test grid4.rotate plan pool guard hints bank ⟨6, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage7 : Star.test grid4.rotate plan pool guard hints bank ⟨7, by decide⟩ = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_817
