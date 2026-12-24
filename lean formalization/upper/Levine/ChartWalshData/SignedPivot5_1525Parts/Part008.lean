import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_1525Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot5_1525

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 1525) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1525


namespace Levine.ChartWalshPrice.SignedPivot5_1525

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_1525


namespace Levine.ChartWalshPrice.SignedPivot5_1525

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 1525 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_1525


namespace Levine.ChartWalshPrice.SignedPivot5_1525

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

def addr1 : ℕ → ℕ := fun j => match j with
      | 11 => 320
      | 25 => 328
      | _ => 0

abbrev scheme2 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_2d927df409d12bf2

def addr2 : ℕ → ℕ := fun j => match j with
      | 28 => 336
      | _ => 0

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

abbrev addr3 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

def addr4 : ℕ → ℕ := fun j => match j with
      | 1 => 344
      | _ => 0

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

def addr5 : ℕ → ℕ := fun j => match j with
      | 25 => 352
      | _ => 0

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

def addr6 : ℕ → ℕ := fun j => match j with
      | 15 => 360
      | 28 => 368
      | _ => 0

abbrev scheme7 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_da891ff7f578d1f4

def addr7 : ℕ → ℕ := fun j => match j with
      | 3 => 376
      | _ => 0

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

def addr8 : ℕ → ℕ := fun j => match j with
      | 26 => 384
      | _ => 0

abbrev scheme11 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_acdade51eeec4774

abbrev addr11 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme12 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_58b29b87d57a48ef

def addr12 : ℕ → ℕ := fun j => readGuide #[0x19800000000000000000000000000000000000001a8000001a000000000000000000000019000000188000001b0] (j % 12)

abbrev scheme15 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_84cb544e5700dd1c

def addr15 : ℕ → ℕ := fun j => match j with
      | 11 => 440
      | _ => 0

abbrev scheme16 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_a0da6f2c4ce54321

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_374ef983d9565a69

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_119bb312fbf87acd

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c96c981818fb51c

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_daded06d489ef055

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0d5e2a435eb1064c

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_984e5efddf1716ec

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_353dd0886b3d4990

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44d4236c8fc4550c

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_e6a351416b162e03

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1173f9a664dc75cb

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0dab9aff07dcd58f

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_2efab75a173da6d2

def addr29 : ℕ → ℕ := fun j => readGuide #[0x100000000000000028000000000000002000000000000000000000000000000034000000300000000000000018000000380000002d0000000d0000002c0000000c0000000000000000] (j % 20)

abbrev scheme30 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c8a6a1a7c3b7efdc

def addr30 : ℕ → ℕ := fun j => match j with
      | 167 => 64
      | 398 => 72
      | 695 => 80
      | 724 => 88
      | _ => 0

abbrev scheme31 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4df8334e8aad2759

def addr31 : ℕ → ℕ := fun j => readGuide #[0x6100000000000000700000001500000000000000710000000000000000000000140000006800000060] (j % 13)

abbrev scheme32 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d9fe6250e4840066

def addr32 : ℕ → ℕ := fun j => readGuide #[0xa0000000900000008000000000000000000000000000000000000000a8000000000000000000000098000000880000000000000000000000000000000000000000000000000000007800000000000000000000000000000000] (j % 23)

abbrev scheme37 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_156fc901446f52dd

def addr37 : ℕ → ℕ := fun j => readGuide #[0xb900000000000000b80000000400000000000000000000000500000000000000b10000000000000000000000b0] (j % 12)

abbrev scheme42 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_fda2dabb4b92f0d2

def addr42 : ℕ → ℕ := fun j => readGuide #[0xd0000000d8000000c8000000e0000000d9000000e100000000000000c1000000c000000000] (j % 12)

abbrev scheme44 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_23957ec2b40e6d98

abbrev addr44 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_57e3bb642577d9b2

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme47 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1f04745d9d78325c

abbrev addr47 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme48 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c79ccf170069607

def addr48 : ℕ → ℕ := fun j => readGuide #[0x138000000000000000000000000000000000000000000000130000000000000000000000000000000000000000000000000000000000000000000000000000000250000001d000000240000001c000000e80000000000000120000000000000012800000000000001180000000000000110000000000000010800000000000001010000000000000100000000000000000000000000000000f800000000000000f100000000000000f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000] (j % 56)

abbrev scheme49 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44b628e143747b68

abbrev addr49 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c1b80de0851c039c

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_7b766df63704c520

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_add71d47759bb606

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cad6dce33412f368

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_abd5ac363053f609

def addr55 : ℕ → ℕ := fun j => match j with
      | 30618 => 8
      | 31738 => 1
      | _ => 0

abbrev scheme56 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_bb4f27c69104d582

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_752e9947e1b09041

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_56e44372f6c2d7d2

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme61 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c99a52455e33129b

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_03a8f1843ae8d967

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_ad93288ab2c11d51

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [0, 7, 8, 9], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [0, 10, 11], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [0, 7], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [0, 10], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [0, 7, 11, 8], addr5⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [0, 10], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [0, 7, 11, 8], addr7⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [0, 10], addr8⟩⟩
  | 11 => ⟨5, some ⟨scheme11, [0, 7, 11, 8, 10, 12], addr11⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [0, 10, 6], addr12⟩⟩
  | 15 => ⟨5, some ⟨scheme15, [0, 7, 12, 10], addr15⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 7], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [0, 7], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 7], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 7], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [0, 7], addr20⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [0, 7], addr21⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [0, 7], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [0, 7], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [0, 7], addr24⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [0, 7], addr26⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [0, 7], addr27⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [0, 7], addr28⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [0, 8, 1, 9, 10, 2, 11, 12], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [0, 8, 1, 13, 14], addr30⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [0, 8, 1, 9, 4, 11, 13, 5, 15, 16], addr31⟩⟩
  | 32 => ⟨10, some ⟨scheme32, [0, 8, 1, 9, 13, 11, 6, 17], addr32⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [0, 8, 9, 18, 13, 14, 2, 11], addr37⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [0, 8, 1, 9, 13, 15], addr42⟩⟩
  | 44 => ⟨10, some ⟨scheme44, [0, 8], addr44⟩⟩
  | 45 => ⟨10, some ⟨scheme45, [0, 8, 9], addr45⟩⟩
  | 47 => ⟨10, some ⟨scheme47, [0, 9, 8], addr47⟩⟩
  | 48 => ⟨10, some ⟨scheme48, [0, 8, 1, 17, 7, 9, 16, 19], addr48⟩⟩
  | 49 => ⟨10, some ⟨scheme49, [0, 8, 11], addr49⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [0, 7, 8, 9, 10, 11, 12, 1, 13, 2], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [0, 1, 8, 11, 10, 14, 15, 16, 13, 17, 3], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [0, 9, 8, 11, 15, 18, 17, 14, 1, 19, 4, 20], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [0, 1, 21, 11, 19, 14, 18, 15, 16], addr56⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [0, 8, 1, 14, 18, 15, 17], addr59⟩⟩
  | 60 => ⟨15, some ⟨scheme60, [0, 1, 8, 11, 14, 18, 9, 22], addr60⟩⟩
  | 61 => ⟨15, some ⟨scheme61, [0], addr61⟩⟩
  | 62 => ⟨15, some ⟨scheme62, [0], addr62⟩⟩
  | 65 => ⟨15, some ⟨scheme65, [0, 3, 8, 11, 15, 17, 9, 23], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x0]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[2, 3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], [(5, 6), (3, 1), (3, 0), (2, 1), (2, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot5_1525
