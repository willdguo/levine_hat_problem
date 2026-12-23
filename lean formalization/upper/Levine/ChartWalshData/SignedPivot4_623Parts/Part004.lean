import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_623Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_623

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_623


namespace Levine.ChartWalshPrice.SignedPivot4_623

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 623 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_623


namespace Levine.ChartWalshPrice.SignedPivot4_623

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 4 => 46
      | 10 => 47
      | 12 => 48
      | 14 => 49
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 2 => 50
      | 4 => 51
      | 10 => 52
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 4 => 53
      | 6 => 54
      | 10 => 55
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 2 => 56
      | 4 => 57
      | 8 => 58
      | 10 => 59
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 8 => 60
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 8 => 61
      | 10 => 62
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 4 => 63
      | 10 => 64
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 4 => 65
      | 8 => 66
      | 10 => 67
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 8 => 68
      | 10 => 69
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 2 => 70
      | 4 => 71
      | 10 => 72
      | 12 => 73
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 8 => 74
      | 10 => 75
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => match j with
      | 12 => 76
      | 14 => 77
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => match j with
      | 4 => 78
      | 8 => 79
      | 12 => 80
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => match j with
      | 6 => 81
      | 8 => 82
      | 10 => 83
      | 12 => 84
      | _ => 0

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => match j with
      | 2 => 85
      | 4 => 86
      | 8 => 87
      | 10 => 88
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

def addr17 : ℕ → ℕ := fun j => match j with
      | 65 => 1
      | 73 => 2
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

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

def addr23 : ℕ → ℕ := fun j => match j with
      | 20 => 3
      | 164 => 4
      | 175 => 5
      | _ => 0

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => match j with
      | 175 => 6
      | 191 => 7
      | 228 => 8
      | _ => 0

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

def addr25 : ℕ → ℕ := fun j => match j with
      | 87 => 9
      | _ => 0

abbrev scheme26 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_74ab85ec4769ea72

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => match j with
      | 95 => 10
      | _ => 0

abbrev scheme28 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f24af0217d1636eb

def addr28 : ℕ → ℕ := fun j => match j with
      | 73 => 11
      | 89 => 12
      | 95 => 13
      | _ => 0

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

def addr29 : ℕ → ℕ := fun j => match j with
      | 163 => 14
      | 180 => 15
      | _ => 0

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

def addr32 : ℕ → ℕ := fun j => match j with
      | 163 => 16
      | _ => 0

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

def addr33 : ℕ → ℕ := fun j => match j with
      | 93 => 17
      | 173 => 18
      | 213 => 19
      | _ => 0

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

def addr34 : ℕ → ℕ := fun j => match j with
      | 84 => 20
      | _ => 0

abbrev scheme35 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_881dbb44acb94192

def addr35 : ℕ → ℕ := fun j => match j with
      | 93 => 21
      | 213 => 22
      | _ => 0

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

def addr36 : ℕ → ℕ := fun j => match j with
      | 179 => 23
      | _ => 0

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

def addr40 : ℕ → ℕ := fun j => match j with
      | 52 => 24
      | 67 => 25
      | 84 => 26
      | 212 => 27
      | _ => 0

abbrev scheme41 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_eb14a9ed75c0252c

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

abbrev addr42 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

def addr43 : ℕ → ℕ := fun j => match j with
      | 21 => 28
      | 133 => 29
      | 137 => 30
      | _ => 0

abbrev scheme44 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_65c90a218861fe5f

def addr44 : ℕ → ℕ := fun j => match j with
      | 163 => 31
      | 179 => 32
      | _ => 0

abbrev scheme45 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a7aa897fa89a2339

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme46 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d9cfe220d462cdf9

def addr46 : ℕ → ℕ := fun j => readGuide #[0x24000000000000000000000000000000230000000000000022000000260000002100000000000000000000002500000000] (j % 13)

abbrev scheme47 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_9953afa94d668d96

def addr47 : ℕ → ℕ := fun j => match j with
      | 148 => 39
      | 195 => 40
      | 212 => 41
      | _ => 0

abbrev scheme48 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d6b992f07b5a2046

abbrev addr48 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme49 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_59339bc3a06abb6f

def addr49 : ℕ → ℕ := fun j => match j with
      | 120 => 42
      | 139 => 43
      | _ => 0

abbrev scheme50 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7d424a298d87e5aa

def addr50 : ℕ → ℕ := fun j => match j with
      | 20 => 44
      | 228 => 45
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
  | 1 => ⟨4, some ⟨scheme1, [8, 0, 9, 10], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [8, 0, 11], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [8, 0, 9], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [0, 12], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [12, 0], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [12, 0], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [12, 0], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [12, 2, 0], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [12, 2], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [12, 0], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [12, 0], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [8, 0, 9, 13], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [8, 11, 1, 10, 13], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [8, 0, 9], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [8, 0, 11], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 8, 9, 10, 11, 12, 13, 14, 2], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 8, 9, 15, 14, 16, 10, 17, 18, 19], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 8, 17, 20, 9, 21, 22, 23, 24, 25], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 8, 9, 26, 23], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 8, 9, 23, 27, 28, 29, 13], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 8, 9, 10, 19, 21], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 8, 9, 23, 17, 13, 1, 2], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 8, 10, 17, 9, 1, 30, 4, 16, 31, 2], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 8, 10, 32, 33, 2, 34, 35], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 8, 9, 10, 17, 36, 5, 23, 34, 37], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 8, 9, 33, 23, 12, 17, 35, 28], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 8, 10, 32, 2, 38, 39, 40, 41], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 8, 9, 17, 10, 14, 6, 13, 16, 31, 42, 4, 34], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 8, 9, 23, 32, 10, 42, 29], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 8, 9, 23, 34, 17, 21, 43], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 8, 9, 10, 17, 44, 21, 23], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 9, 8, 23, 45, 12], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 8, 32, 2, 46, 47, 12, 33, 34], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0, 8, 32, 36, 1, 10, 2, 43, 23, 15, 16, 34, 48], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0, 8, 9, 12, 21, 7, 23, 33, 49, 1, 2, 17, 27], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 8, 36, 46, 23, 9, 50, 12, 28], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 8, 9, 10, 12, 2, 30, 28, 4, 23, 27], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0, 8, 10, 32, 15, 44, 1, 45, 50], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 8, 10, 1, 32, 23, 51, 2, 24, 52, 43], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [0, 8, 15, 10, 9, 53, 35, 16, 27, 54, 55], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [0, 8, 10, 15, 9, 38, 32, 48, 56], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0, 8, 9, 15, 50, 17, 57, 22, 16], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0, 8, 9, 10, 27, 2, 13, 58, 28, 34], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [0, 8, 32, 10, 9, 33, 30, 59, 1, 27], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [0, 8, 32, 10, 58, 2, 9, 60], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [0, 32, 8, 10, 9, 36, 61, 2, 54, 17, 49, 23, 46], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [0, 9, 36, 23, 8, 15, 16, 2, 4, 22, 42, 47, 62], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [0, 8, 10, 30, 11, 13, 28], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [0, 9, 12, 30, 16, 2, 40, 34, 10, 63, 4, 48, 28, 64, 65], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [0, 9, 15, 8, 66, 11, 67, 16, 14, 4, 27], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 8, 9], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 1, 10, 2], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 11, 1, 12, 3], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 12, 2, 13, 8], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0, 9, 1, 13, 11, 8], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0, 13, 12, 11, 4], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0, 12, 1, 2, 14, 15], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 2, 8, 10, 12], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [0, 13, 1, 10, 11, 9], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [0, 2, 10], addr60⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [0, 1, 2, 12, 3], addr61⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [0, 12, 2, 10, 1], addr62⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [0, 1, 12, 14, 11, 2, 4, 13, 10], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [0, 12, 1, 2], addr64⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [0, 1, 9, 4, 12], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x8]

end Levine.ChartWalshPrice.SignedPivot4_623


namespace Levine.ChartWalshPrice.SignedPivot4_623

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

end Levine.ChartWalshPrice.SignedPivot4_623
