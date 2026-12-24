import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_891Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_891

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 891) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_891


namespace Levine.ChartWalshPrice.SignedPivot4_891

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_891


namespace Levine.ChartWalshPrice.SignedPivot4_891

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 891 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_891


namespace Levine.ChartWalshPrice.SignedPivot4_891

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 12 => 4
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 10 => 8
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => match j with
      | 12 => 12
      | _ => 0

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

abbrev addr4 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 12 => 16
      | _ => 0

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => match j with
      | 8 => 20
      | _ => 0

abbrev scheme7 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_73e5f17bd7aae0af

def addr7 : ℕ → ℕ := fun j => match j with
      | 12 => 24
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 8 => 28
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 12 => 32
      | _ => 0

abbrev scheme10 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1041d7e6ae7d474a

def addr10 : ℕ → ℕ := fun j => match j with
      | 10 => 36
      | _ => 0

abbrev scheme11 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_8405f811101fee93

def addr11 : ℕ → ℕ := fun j => match j with
      | 12 => 40
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => match j with
      | 2 => 44
      | 8 => 48
      | 10 => 52
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

abbrev addr13 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => match j with
      | 8 => 56
      | _ => 0

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => match j with
      | 12 => 60
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

def addr19 : ℕ → ℕ := fun j => match j with
      | 115 => 14
      | _ => 0

abbrev scheme20 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e3c33c55f7329820

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0ca117e94f8d8a5f

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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
      | 43 => 30
      | _ => 0

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_31d0a63780a3ccca

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

def addr33 : ℕ → ℕ := fun j => match j with
      | 191 => 6
      | _ => 0

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme35 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_881dbb44acb94192

abbrev addr35 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b253186a028ec7ff

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

def addr38 : ℕ → ℕ := fun j => match j with
      | 43 => 10
      | _ => 0

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_139f402765a2ec50

abbrev addr40 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme41 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_eb14a9ed75c0252c

def addr41 : ℕ → ℕ := fun j => match j with
      | 191 => 18
      | _ => 0

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => match j with
      | 246 => 22
      | _ => 0

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

def addr43 : ℕ → ℕ := fun j => match j with
      | 79 => 2
      | _ => 0

abbrev scheme44 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_65c90a218861fe5f

def addr44 : ℕ → ℕ := fun j => match j with
      | 43 => 34
      | _ => 0

abbrev scheme45 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a7aa897fa89a2339

def addr45 : ℕ → ℕ := fun j => match j with
      | 212 => 38
      | _ => 0

abbrev scheme46 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d9cfe220d462cdf9

def addr46 : ℕ → ℕ := fun j => match j with
      | 111 => 42
      | _ => 0

abbrev scheme47 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_9953afa94d668d96

def addr47 : ℕ → ℕ := fun j => match j with
      | 43 => 26
      | _ => 0

abbrev scheme48 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d6b992f07b5a2046

abbrev addr48 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme49 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_59339bc3a06abb6f

abbrev addr49 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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
  | 1 => ⟨4, some ⟨scheme1, [9, 0, 10, 5], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [9, 0, 10, 11], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [10, 0], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [9, 0, 10, 12, 13], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [10, 0], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [9, 0, 10, 14], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [9, 0, 10], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [9, 0, 6, 14, 10], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [9, 0, 10], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [9, 0, 2, 10, 15], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [10, 0, 9], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [9, 0, 10], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [10, 0, 12, 9], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [9, 0, 14], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [9, 0, 10], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 9, 10, 5, 11, 2, 12, 13], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 9, 11, 1, 14, 15, 16, 12], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 9, 14, 17, 18, 19, 12], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 11, 20, 21, 16, 22, 23], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 9, 11, 14, 12, 1], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 9, 20, 11, 12, 24, 5, 25], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 9, 2, 11, 14, 12, 5, 1, 26], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 9, 11, 2, 16], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 9, 18, 21, 2, 27, 14], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 9, 20, 11, 28, 5, 13], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 9, 11, 23, 29, 12], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 9, 20, 12, 30, 1], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 9, 11, 31, 2], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 9, 12, 14, 18, 32], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 20, 11, 18, 14], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 9, 14, 27, 18, 33], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0, 9, 14, 18, 30, 34], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 9, 20, 35, 6, 12, 7], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0, 9, 20, 2, 14, 21], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0, 9, 11, 36, 2], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 9, 20, 24, 2], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 9, 14, 5, 37, 34, 21], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [9, 38, 27, 2, 14, 39, 40], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 9, 20, 2, 39, 41], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [0, 9, 2, 27, 42, 14, 39, 40, 43], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [0, 9, 20, 15, 39, 8, 18, 44], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0, 9, 18, 14, 27, 45, 5, 21], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0, 9, 11, 18, 16, 6, 13, 20], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [0, 9, 38, 12, 18, 46], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [0, 9, 20, 6, 12], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [0, 9, 31, 6, 47, 16], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [0, 9, 14, 11, 8], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [0, 9, 14, 11, 41, 48, 49, 6], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [0, 9, 18, 45, 17, 6], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [0, 9, 2, 50, 41, 16], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 1, 9, 10], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 1, 10, 9], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0, 2, 1], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [2], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [2, 9, 3], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [2], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 4, 9, 1, 5], addr58⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [1, 10, 9, 2, 6], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [2, 11, 1], addr60⟩⟩
  | 61 => ⟨12, some ⟨scheme61, [0, 2], addr61⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [0, 2], addr62⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [2, 5], addr63⟩⟩
  | 64 => ⟨12, some ⟨scheme64, [0, 5], addr64⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [0, 2], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x410000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

end Levine.ChartWalshPrice.SignedPivot4_891
