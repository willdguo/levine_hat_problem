import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_2560Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_2560

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 2560) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2560


namespace Levine.ChartWalshPrice.SignedPivot4_2560

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_2560


namespace Levine.ChartWalshPrice.SignedPivot4_2560

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 2560 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_2560


namespace Levine.ChartWalshPrice.SignedPivot4_2560

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => match j with
      | 3 => 184
      | 11 => 192
      | _ => 0

abbrev scheme2 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_d5c4feee6ce5d88a

def addr2 : ℕ → ℕ := fun j => match j with
      | 8 => 200
      | _ => 0

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

abbrev addr3 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme4 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_1eb34cd506b42690

def addr4 : ℕ → ℕ := fun j => match j with
      | 1 => 208
      | 12 => 216
      | _ => 0

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => match j with
      | 10 => 224
      | 12 => 232
      | _ => 0

abbrev scheme8 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_b92c539e5bb97545

def addr8 : ℕ → ℕ := fun j => match j with
      | 2 => 240
      | 4 => 248
      | _ => 0

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => match j with
      | 4 => 256
      | 7 => 264
      | 9 => 272
      | 10 => 280
      | _ => 0

abbrev scheme12 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_25b6b54486d09a97

def addr12 : ℕ → ℕ := fun j => match j with
      | 3 => 288
      | _ => 0

abbrev scheme13 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_f136ed4dba154a55

def addr13 : ℕ → ℕ := fun j => match j with
      | 6 => 296
      | _ => 0

abbrev scheme14 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_203625f9b8f1155a

def addr14 : ℕ → ℕ := fun j => match j with
      | 14 => 304
      | _ => 0

abbrev scheme15 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_6ca3909b360bd5cb

def addr15 : ℕ → ℕ := fun j => match j with
      | 5 => 312
      | 11 => 320
      | 14 => 313
      | _ => 0

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => readGuide #[0x15000000000000000000000000000000000000001d0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000d000000140000000000000005000000000000000000000000000000000000000c0000000900000000000000040000000000000001000000000000000000000000000000000000000800000000] (j % 44)

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => readGuide #[0x2000000000000000280000001800000000000000100000003000000019] (j % 9)

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_0e4c878e0170700a

def addr21 : ℕ → ℕ := fun j => readGuide #[0x39000000000000002400000038000000000000002d0000002c0000002500000000] (j % 11)

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a34a3bf8e3abf0bf

def addr24 : ℕ → ℕ := fun j => readGuide #[0x750000000000000051000000680000000000000084000000600000000000000000000000000000000000000058000000000000000000000061000000000000005000000000000000000000000000000049000000000000000000000074000000000000004100000000000000400000000000000000000000850000004800000000] (j % 33)

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a128111b2dc637fd

def addr27 : ℕ → ℕ := fun j => readGuide #[0x70000000000000003400000000000000000000000000000000000000000000007800000064000000880000000000000079000000350000006500000080] (j % 20)

abbrev scheme29 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e0dd8b5ee572a8c2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_883b64c796d9f3ec

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_637570acdb055283

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_b322b982bf2eeb1a

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_ff904a991bca8209

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_dde25466afecee27

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_e075e54caf3f06ad

def addr42 : ℕ → ℕ := fun j => readGuide #[0xa00000003c00000098000000000000006d0000000000000000000000000000006c00000000000000000000004d000000000000000000000000000000000000000000000091000000000000000000000000000000450000004c0000003d00000000000000440000000000000000000000000000000000000090] (j % 31)

abbrev scheme43 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f55a2996f543bf1e

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme44 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_65c90a218861fe5f

abbrev addr44 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a7aa897fa89a2339

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme48 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_d6b992f07b5a2046

abbrev addr48 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme49 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_59339bc3a06abb6f

def addr49 : ℕ → ℕ := fun j => readGuide #[0xa80000007d00000000000000b00000005c0000005500000054000000000000005d000000000000007c000000b1] (j % 12)

abbrev scheme50 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7d424a298d87e5aa

abbrev addr50 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [10, 0, 11, 12], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [10, 0, 11, 12, 1, 13], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [10, 0, 11, 12], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [10, 0, 11, 12, 13, 14], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [10, 0, 11, 12, 15], addr5⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [10, 0, 12, 13, 16, 17], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [10, 0, 12, 18], addr9⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [10, 0, 12, 16, 17, 13], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [10, 0, 12, 19, 20], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [10, 0, 12, 16], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [10, 0, 12], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 1, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 18, 16, 14, 20, 21], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 18, 22, 23, 24, 14, 2, 16, 3, 4, 25, 26, 27, 28], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 18, 28, 15, 29, 30], addr19⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 16, 1, 22, 18, 5, 12, 20, 31, 24, 6, 32], addr21⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 20, 24, 33, 34], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 16, 1, 22, 3, 28, 18, 23, 34, 33, 7, 35, 36], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 20, 28, 33, 23], addr25⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 22, 1, 16, 18, 37, 7, 38, 10, 28, 19, 8, 9], addr27⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 10, 39, 21, 14, 33], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 39, 38, 15, 22], addr30⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 39, 18, 38, 14, 21], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0, 39, 22, 10, 33], addr34⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 39, 22, 14], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0, 39, 40, 34, 16, 15, 33], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 39, 22, 38, 15, 20], addr39⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0, 23, 1, 18, 22, 24, 41, 42, 43, 16, 44, 45], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0, 39, 40, 33], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [0, 39, 33, 10, 21], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [0, 20, 33, 28, 34, 36], addr45⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [0, 39, 46, 33], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [0, 16, 1, 47, 8, 34, 48, 49, 22, 23, 50, 51], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [0, 39, 33, 40], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xa]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 1, 0], [(7, 6), (5, 4), (4, 5), (5, 4), (1, 3), (1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot4_2560
