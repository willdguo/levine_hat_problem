import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_1351Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_1351

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_1351


namespace Levine.ChartWalshPrice.SignedPivot4_1351

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 1351 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_1351


namespace Levine.ChartWalshPrice.SignedPivot4_1351

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 2 => 22
      | 10 => 23
      | 12 => 24
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 8 => 25
      | 12 => 26
      | 14 => 27
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 2 => 28
      | 6 => 29
      | 12 => 30
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 10 => 31
      | 12 => 32
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 4 => 33
      | 8 => 34
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 0 => 35
      | 1 => 36
      | 2 => 37
      | 12 => 38
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 4 => 39
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 4 => 40
      | 8 => 41
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 10 => 42
      | 12 => 43
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 2 => 44
      | 4 => 45
      | 8 => 46
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => readGuide #[0x33000000000000003200000031000000300000002f] (j % 7)

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => match j with
      | 0 => 52
      | 1 => 53
      | 6 => 54
      | 12 => 55
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => readGuide #[0x3b00000038000000000000003a000000390000003c] (j % 7)

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => readGuide #[0x410000004200000040000000000000003f0000003e0000003d] (j % 7)

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => readGuide #[0x460000004400000000000000430000004500000047] (j % 7)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 161 => 1
      | _ => 0

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

def addr21 : ℕ → ℕ := fun j => match j with
      | 142 => 2
      | 174 => 3
      | 220 => 4
      | _ => 0

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => match j with
      | 94 => 5
      | 193 => 6
      | _ => 0

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => readGuide #[0x90000000b000000080000000a000000000000000700000000000000000000000000000000] (j % 10)

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme35 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_881dbb44acb94192

abbrev addr35 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

def addr39 : ℕ → ℕ := fun j => match j with
      | 161 => 12
      | _ => 0

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

abbrev addr40 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme41 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_eb14a9ed75c0252c

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => match j with
      | 17 => 13
      | 23 => 14
      | 30 => 15
      | 46 => 16
      | _ => 0

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme44 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_65c90a218861fe5f

abbrev addr44 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a7aa897fa89a2339

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme46 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d9cfe220d462cdf9

abbrev addr46 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme47 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_9953afa94d668d96

abbrev addr47 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme48 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d6b992f07b5a2046

def addr48 : ℕ → ℕ := fun j => match j with
      | 63 => 17
      | _ => 0

abbrev scheme49 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_59339bc3a06abb6f

def addr49 : ℕ → ℕ := fun j => match j with
      | 104 => 18
      | 110 => 19
      | 142 => 20
      | 158 => 21
      | _ => 0

abbrev scheme50 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7d424a298d87e5aa

abbrev addr50 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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
  | 1 => ⟨4, some ⟨scheme1, [18, 11, 7], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [18, 1, 0, 19], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [18, 11], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [18, 11, 20, 21], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [18, 13, 21, 22, 23], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [18, 11, 21], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [18, 11, 24, 25], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [18, 1, 26, 21], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [18, 1, 27, 7, 21], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [18, 1, 26, 21, 28], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [18, 1, 21], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [18, 1, 26, 19], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [18, 0, 22, 27], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [18, 0, 29], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [18, 0, 29, 30], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [1, 18, 19, 7, 20, 21, 8, 22, 9, 10, 23, 24], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [1, 19, 18, 24, 11, 25, 20], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [11, 18, 19, 4, 26, 24, 27, 28, 7, 29, 8, 12, 30, 31], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [11, 18, 28, 24, 32, 12, 23, 26, 33], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [11, 18, 19, 34, 31, 10, 24, 21, 35], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [11, 19, 3, 34, 26, 36, 18, 13, 33, 32, 37, 38], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [11, 18, 19, 28, 7, 24, 22, 39], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [11, 19, 1, 34, 26, 24, 39, 40], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [11, 19, 8, 36, 18, 26, 14, 7, 28, 20, 15, 41, 42, 43, 44, 45], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [11, 18, 1, 36, 26, 34, 46], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [11, 18, 28, 34, 45, 46, 1, 27, 35, 26, 36], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [11, 19, 7, 33, 46, 14, 47, 48, 49, 50, 1, 35, 42, 32, 51, 52, 53], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [11, 18, 36, 1, 47, 49, 40], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [11, 19, 18, 1, 34, 54, 47, 26], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [11, 19, 26, 54, 1, 36, 39], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [11, 18, 19, 35, 1, 26, 55, 56], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [11, 18, 19, 47, 1, 49, 55, 26, 31], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [19, 34, 1, 36, 49, 27], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [11, 19, 18, 1, 49, 46, 39], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [11, 36, 19, 18, 1], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [11, 18, 19, 47, 56, 57, 26, 58, 1, 39], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [19, 18, 54, 49, 1, 57], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [11, 39, 18, 34, 35, 47, 56, 1], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [11, 49, 55, 56, 39, 1, 47, 35], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [11, 36, 34, 33, 1, 46, 55, 56, 59, 47], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [11, 33, 49, 24, 1, 60, 38, 36, 61], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [11, 39, 5, 19, 26, 56, 55, 47, 57, 16, 42, 43, 62], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [11, 18, 59, 49, 55, 1, 57, 61, 27], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [11, 36, 1, 18, 19, 63, 55, 64], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [11, 18, 19, 1, 61, 54, 65, 47, 57, 66], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [11, 36, 18, 1, 28, 67, 68], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [11, 18, 19, 1, 33, 24, 25, 49, 47, 69], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [11, 18, 61, 1, 19, 70, 49, 71, 26, 72], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [11, 19, 61, 6, 60, 48, 65, 1, 7, 64, 42, 59, 36, 62, 45, 17, 73], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [11, 61, 33, 51, 39, 1, 49, 24, 65, 55, 71], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [18, 0, 19, 1, 20, 21], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [1, 2, 18, 0, 19, 22, 21], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [1], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [1], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [2, 18, 1, 0, 19, 22, 23], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [2, 18, 1, 19, 3, 4, 23, 5], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [1], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [1], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [1], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [1], addr60⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [5, 19, 1, 18], addr61⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [18, 1, 19, 5, 21], addr62⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [1], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [1], addr64⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [1, 18, 19, 6, 21], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x490000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

end Levine.ChartWalshPrice.SignedPivot4_1351


namespace Levine.ChartWalshPrice.SignedPivot4_1351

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

end Levine.ChartWalshPrice.SignedPivot4_1351
