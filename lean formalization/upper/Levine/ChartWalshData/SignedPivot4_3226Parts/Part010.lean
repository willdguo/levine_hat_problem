import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_3226Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_3226

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 3226) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3226


namespace Levine.ChartWalshPrice.SignedPivot4_3226

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_3226


namespace Levine.ChartWalshPrice.SignedPivot4_3226

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 3226 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_3226


namespace Levine.ChartWalshPrice.SignedPivot4_3226

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x34000000400000003c0000100200000038] (j % 6)

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => readGuide #[0x4c000000540000005000000048000000440000000000000000] (j % 9)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 6 => 88
      | 7 => 92
      | 10 => 96
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => readGuide #[0x740000000000000070000000000000006c00000000000000680000007c000000000000006400000078] (j % 11)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 2 => 128
      | 10 => 132
      | 14 => 136
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 2 => 140
      | 5 => 144
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 6 => 148
      | 12 => 152
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => readGuide #[0xb0000000ac00000000000000a8000000a40000009c000000a0] (j % 8)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 10 => 180
      | 12 => 184
      | 14 => 188
      | 15 => 192
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => readGuide #[0xd00000000000000000000000cc00000000000000d8000000d4000000c800000000000000c4] (j % 10)

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 2 => 220
      | 6 => 224
      | 10 => 228
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => readGuide #[0xf400000000000000f0000000fc000000ec00000000000000f8000000e800000000] (j % 9)

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => match j with
      | 2 => 256
      | 10 => 260
      | 12 => 264
      | 15 => 268
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => readGuide #[0x11c0000011800000114000001100000012000000000] (j % 8)

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => match j with
      | 6 => 292
      | 7 => 296
      | 9 => 8194
      | 12 => 300
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

def addr17 : ℕ → ℕ := fun j => match j with
      | 97 => 38
      | _ => 0

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

def addr22 : ℕ → ℕ := fun j => match j with
      | 177 => 2
      | 225 => 6
      | _ => 0

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

def addr23 : ℕ → ℕ := fun j => readGuide #[0x4000000120000000a0000003e0000000e00000000000000000000000000000000] (j % 9)

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

def addr29 : ℕ → ℕ := fun j => match j with
      | 113 => 8
      | 118 => 12
      | _ => 0

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

def addr30 : ℕ → ℕ := fun j => match j with
      | 50 => 16
      | _ => 0

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

def addr31 : ℕ → ℕ := fun j => match j with
      | 159 => 20
      | _ => 0

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

def addr33 : ℕ → ℕ := fun j => match j with
      | 18 => 24
      | 19 => 28
      | 35 => 42
      | _ => 0

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

def addr34 : ℕ → ℕ := fun j => match j with
      | 49 => 32
      | _ => 0

abbrev scheme35 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_881dbb44acb94192

abbrev addr35 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

def addr37 : ℕ → ℕ := fun j => match j with
      | 19 => 36
      | 49 => 50
      | 97 => 54
      | _ => 0

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

abbrev addr40 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme41 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_eb14a9ed75c0252c

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => match j with
      | 111 => 40
      | _ => 0

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

def addr43 : ℕ → ℕ := fun j => match j with
      | 43 => 44
      | _ => 0

abbrev scheme44 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_65c90a218861fe5f

def addr44 : ℕ → ℕ := fun j => match j with
      | 43 => 22
      | 58 => 26
      | _ => 0

abbrev scheme45 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a7aa897fa89a2339

def addr45 : ℕ → ℕ := fun j => match j with
      | 111 => 46
      | 126 => 58
      | _ => 0

abbrev scheme46 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d9cfe220d462cdf9

abbrev addr46 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme47 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_9953afa94d668d96

abbrev addr47 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme48 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d6b992f07b5a2046

abbrev addr48 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme49 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_59339bc3a06abb6f

abbrev addr49 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme50 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7d424a298d87e5aa

def addr50 : ℕ → ℕ := fun j => match j with
      | 150 => 48
      | 177 => 30
      | 246 => 34
      | _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [21, 19, 22, 23, 24], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [0, 21, 25, 26, 22], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [8, 25, 22, 21, 24], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [26, 3, 22, 21, 27, 28], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [13, 26, 22, 19, 21, 28], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [15, 25, 23, 22], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [7, 25, 23, 22, 24], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [21, 24, 29, 3, 27, 28], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [19, 21, 22, 23, 24, 26], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [25, 26, 3, 22, 21, 30], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [25, 10, 22, 21, 24, 31, 32], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [26, 3, 22, 27, 21, 28, 20], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [29, 19, 14, 22, 21, 28, 24, 33], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [25, 5, 21, 22, 23], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [25, 16, 23, 26, 22, 31], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [21, 22, 0, 1, 23, 2, 24], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [2, 22, 21, 1, 3, 25, 26], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [22, 2, 21, 4, 5, 27, 28], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [5, 21, 22, 6, 29], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [5, 21, 22, 27, 29, 28], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [5, 21, 22, 0], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [5, 21, 1, 22, 7, 8], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [8, 22, 25, 3, 30, 26, 31, 32, 9], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [8, 22, 25, 4, 27, 28, 5, 3], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [8, 22, 25, 4, 29, 26, 21], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [5, 21, 22, 3, 10, 27, 25, 29], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [5, 22, 21, 0, 10], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [8, 22, 21, 5, 23, 3, 1, 33, 10, 24], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [22, 3, 21, 26, 27, 30, 33, 11, 12], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [8, 21, 22, 3, 25, 27, 33], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [8, 22, 21, 3, 29, 4, 25], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [5, 22, 21, 34, 3, 10], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [21, 22, 3, 27, 5], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [5, 22, 25, 13, 26, 14], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [5, 22, 21, 4, 34], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [5, 21, 22, 10, 34, 14, 25], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [8, 21, 22, 3, 27, 11, 7, 2, 25, 33], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [5, 22, 21, 3, 28, 35, 24], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [5, 22, 21, 7, 26, 35, 36, 37], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [5, 22, 21, 4, 12, 38, 27, 28], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [5, 21, 22, 10, 25, 27, 37], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [5, 22, 21, 3, 34, 0, 39], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [5, 21, 22, 34, 39, 37, 14], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [22, 21, 13, 3, 35, 28, 15, 40], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [5, 22, 2, 21, 13, 16, 8, 41], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [8, 22, 21, 4, 17, 25, 42, 43], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [5, 22, 21, 16, 10, 44, 25], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [8, 22, 21, 17, 3, 29, 43, 15, 11], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [5, 22, 21, 16, 38, 14], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [8, 22, 21, 5, 17, 18, 35, 37, 34], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x1310000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

end Levine.ChartWalshPrice.SignedPivot4_3226
