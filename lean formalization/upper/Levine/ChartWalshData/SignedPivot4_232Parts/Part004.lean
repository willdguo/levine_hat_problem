import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot4_232Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_232

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_232


namespace Levine.ChartWalshPrice.SignedPivot4_232

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 232 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_232


namespace Levine.ChartWalshPrice.SignedPivot4_232

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_19e4a1af29cd2c74

def addr1 : ℕ → ℕ := fun j => readGuide #[0x17a0000016b000001620000017100000000000001680000015f00000000000001560000014d0000014400000183] (j % 12)

abbrev scheme3 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_e69a76865141c6c7

def addr3 : ℕ → ℕ := fun j => readGuide #[0x1a700000000000001a10000019800000000000000000000019e00000195000000000000018c000001c2000001b9000001b0] (j % 13)

abbrev scheme5 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0ea39a3846eac8b1

def addr5 : ℕ → ℕ := fun j => readGuide #[0x1e0000001d70000000000000000000001dd000001d400000000000001cb000001ef000001e600000000] (j % 11)

abbrev scheme6 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_9b13d0e152262461

def addr6 : ℕ → ℕ := fun j => readGuide #[0x22500000000000002160000020d0000021c00000000000002130000020a000000000000020100000000000001f80000022e] (j % 13)

abbrev scheme9 : Scheme 4 := Levine.ChartWalshSchemeCatalogue.s_0abb1d4c1a504c20

def addr9 : ℕ → ℕ := fun j => readGuide #[0x27f000002760000026d00000000000002640000025b000002520000000000000249000002400000023700000288] (j % 12)

abbrev scheme16 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_7584f4736f986cb7

def addr16 : ℕ → ℕ := fun j => match j with
      | 71 => 9
      | 116 => 10
      | 241 => 1
      | _ => 0

abbrev scheme17 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_a39c90b5ae0b293c

def addr17 : ℕ → ℕ := fun j => readGuide #[0x2d00000024000000000000002f00000030000000120000001d00000031000000000000000000000000000000000000000000000026000000140000000000000000000000000000001b0000000000000000000000000000000000000000] (j % 24)

abbrev scheme18 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f9803a60f57547e9

def addr18 : ℕ → ℕ := fun j => match j with
      | 47 => 54
      | 139 => 63
      | 184 => 68
      | 242 => 59
      | _ => 0

abbrev scheme19 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_8a59bc62e3d06019

def addr19 : ℕ → ℕ := fun j => readGuide #[0x5a00000051000000480000000000000000000000000000000000000063000000750000006c] (j % 11)

abbrev scheme23 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_35e142cadf29a663

def addr23 : ℕ → ℕ := fun j => match j with
      | 27 => 126
      | 142 => 135
      | 177 => 132
      | _ => 0

abbrev scheme25 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_f407f483a407cf4b

def addr25 : ℕ → ℕ := fun j => readGuide #[0xa90000000000000090000000a2000000990000000000000000000000a0000000000000009700000000] (j % 11)

abbrev scheme30 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_398f3527509ffb0c

def addr30 : ℕ → ℕ := fun j => readGuide #[0xc90000000000000000000000b400000000000000cf00000000000000e1000000fc000000b70000000000000000000000ab00000000000000c60000000000000000000000000000000000000000000000bd00000000000000d8000000f3000000ea00000000000000c00000000000000000000000ae0000000000000000] (j % 33)

abbrev scheme31 : Scheme 8 := Levine.ChartWalshSchemeCatalogue.s_868b66ce4c3315e2

def addr31 : ℕ → ℕ := fun j => readGuide #[0x1290000000000000000000000000000000000000000000000000000000000000105000000000000013200000000000000000000000000000000000001200000010d000001170000000000000000000000000000013b00000000000000000000010e0000011600000128] (j % 27)

abbrev scheme51 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57010ab5a912f4fe

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9e7e15cce42696a9

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e2857df161637798

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_beae82de70841666

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ea831c778923dd1d

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [0, 7, 8, 9], addr1⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [0, 10], addr3⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [6, 10, 0, 7, 11], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [0, 10, 7, 11], addr6⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [3, 10], addr9⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 7, 8, 9, 10, 11, 12, 13], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 7, 9, 14, 15, 16, 17, 18, 19], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 14, 16, 7, 20, 17, 9, 21, 11, 19, 22], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 16, 14, 1, 12, 20, 18, 23, 24], addr19⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 14, 21, 19, 17, 16, 25, 26, 27, 28, 10, 9], addr23⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 12, 29, 25, 3, 4, 30], addr25⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 25, 12, 3, 5, 17, 30, 16, 6], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0, 25, 12, 5, 23, 31, 2, 32], addr31⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 7, 8, 1], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0, 8], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [8, 2], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0, 2], addr54⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [0, 8, 2], addr59⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x2920000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 3, 0, 1, 0, 3, 1], [(1, 0), (0, 2), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_232


namespace Levine.ChartWalshPrice.SignedPivot4_232

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 232 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_232
