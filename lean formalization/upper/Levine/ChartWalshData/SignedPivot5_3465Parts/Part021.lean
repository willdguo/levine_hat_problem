import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_3465Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot5_3465

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

def addr1 : ℕ → ℕ := fun j => match j with
      | 11 => 8206
      | _ => 0

abbrev scheme2 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_2d927df409d12bf2

abbrev addr2 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

abbrev addr3 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

def addr4 : ℕ → ℕ := fun j => match j with
      | 10 => 8194
      | _ => 0

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

def addr5 : ℕ → ℕ := fun j => match j with
      | 5 => 12294
      | 30 => 8210
      | _ => 0

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

def addr6 : ℕ → ℕ := fun j => match j with
      | 13 => 12290
      | 28 => 8
      | _ => 0

abbrev scheme7 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_da891ff7f578d1f4

def addr7 : ℕ → ℕ := fun j => match j with
      | 12 => 12
      | 29 => 16386
      | _ => 0

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

def addr8 : ℕ → ℕ := fun j => match j with
      | 10 => 8198
      | 14 => 8202
      | 27 => 16
      | _ => 0

abbrev scheme9 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_27c4a59f3b67151c

def addr9 : ℕ → ℕ := fun j => match j with
      | 11 => 20
      | _ => 0

abbrev scheme10 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_797975336f1cab39

def addr10 : ℕ → ℕ := fun j => match j with
      | 13 => 8214
      | 28 => 24
      | _ => 0

abbrev scheme11 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_acdade51eeec4774

def addr11 : ℕ → ℕ := fun j => match j with
      | 12 => 28
      | 29 => 8218
      | _ => 0

abbrev scheme12 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_58b29b87d57a48ef

def addr12 : ℕ → ℕ := fun j => match j with
      | 14 => 32
      | _ => 0

abbrev scheme13 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_35f4487630c06014

def addr13 : ℕ → ℕ := fun j => match j with
      | 11 => 8222
      | 20 => 36
      | _ => 0

abbrev scheme14 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_723a594ee5f789cb

def addr14 : ℕ → ℕ := fun j => match j with
      | 13 => 40
      | _ => 0

abbrev scheme15 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_84cb544e5700dd1c

def addr15 : ℕ → ℕ := fun j => match j with
      | 29 => 44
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

abbrev scheme25 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_efbc0c7b950541fd

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_e6a351416b162e03

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1173f9a664dc75cb

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0dab9aff07dcd58f

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_2efab75a173da6d2

def addr29 : ℕ → ℕ := fun j => match j with
      | 938 => 2
      | _ => 0

abbrev scheme30 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c8a6a1a7c3b7efdc

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4df8334e8aad2759

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d9fe6250e4840066

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_84cf65793e980f1e

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_694ae238423bcf39

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme35 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_072e2370826cd158

abbrev addr35 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_9b9cc300c232141d

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_156fc901446f52dd

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0e5d3e81884ba53f

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d1426d0e510d69d4

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_06c677eafbcad22d

abbrev addr40 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme41 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_172027e28ca49665

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_fda2dabb4b92f0d2

abbrev addr42 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme43 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_96068c40f3e8b8e8

def addr43 : ℕ → ℕ := fun j => match j with
      | 489 => 14
      | 932 => 6
      | _ => 0

abbrev scheme44 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_23957ec2b40e6d98

def addr44 : ℕ → ℕ := fun j => match j with
      | 494 => 10
      | _ => 0

abbrev scheme45 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_57e3bb642577d9b2

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme46 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_8562b9766fc223f0

abbrev addr46 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme47 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_1f04745d9d78325c

abbrev addr47 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme48 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c79ccf170069607

def addr48 : ℕ → ℕ := fun j => match j with
      | 157 => 4098
      | 303 => 4
      | _ => 0

abbrev scheme49 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44b628e143747b68

abbrev addr49 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme50 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c752766b5cd0b0d2

def addr50 : ℕ → ℕ := fun j => match j with
      | 810 => 18
      | 866 => 4102
      | _ => 0

abbrev scheme51 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c1b80de0851c039c

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_7b766df63704c520

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_add71d47759bb606

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cad6dce33412f368

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_abd5ac363053f609

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_bb4f27c69104d582

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme57 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_5331d0bc661c15cd

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c8d970f06907a6d5

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_752e9947e1b09041

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_56e44372f6c2d7d2

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme61 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c99a52455e33129b

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_03a8f1843ae8d967

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cb022808c5055314

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme64 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_4f46b51953ba5cbd

abbrev addr64 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_ad93288ab2c11d51

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [0, 65, 25, 66, 67], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [0, 65, 22, 62, 68], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [6, 65, 69, 70, 71], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [0, 69, 68, 25, 72], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [24, 65, 69, 73], addr5⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [0, 65, 69, 70], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [0, 65, 69, 2], addr7⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [6, 65, 0, 70, 74], addr8⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [62, 69, 65, 6], addr9⟩⟩
  | 10 => ⟨5, some ⟨scheme10, [0, 65, 67], addr10⟩⟩
  | 11 => ⟨5, some ⟨scheme11, [69, 24, 70, 35, 65], addr11⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [0, 65, 3, 75, 76], addr12⟩⟩
  | 13 => ⟨5, some ⟨scheme13, [0, 69, 22, 70, 63], addr13⟩⟩
  | 14 => ⟨5, some ⟨scheme14, [0, 69, 65, 1, 6, 77], addr14⟩⟩
  | 15 => ⟨5, some ⟨scheme15, [0, 65, 3, 26, 69, 77, 64], addr15⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 65, 6, 66, 67, 68, 14, 69, 70, 71, 2, 22, 72, 17, 73], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [0, 71, 73, 22, 74, 72, 65, 23, 24, 67, 25, 75], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 71, 65, 17, 24, 74, 66, 76, 73, 12, 77, 67, 78], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [6, 71, 12, 79, 67, 65, 22, 72, 73, 80, 26, 27], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [0, 71, 65, 1, 78, 81, 82, 2, 73, 14, 83, 6, 74, 80, 28, 84], addr20⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [2, 71, 25, 73, 74, 85, 80, 29, 65, 30, 84], addr21⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [6, 71, 72, 73, 26, 30, 84, 65, 85, 70, 31, 66, 32], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [0, 71, 74, 66, 26, 22, 65, 73, 30, 2, 78], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [0, 71, 65, 86, 74, 2, 67, 87, 26], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [0, 65, 14, 79, 17, 73, 22, 84, 88, 89], addr25⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [6, 65, 2, 90, 71, 78, 79, 73, 77, 84, 22, 14], addr26⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [25, 73, 24, 22, 74, 66, 72, 87, 84], addr27⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [0, 71, 65, 73, 74, 84, 66, 70, 2, 33], addr28⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [0, 71, 22, 65, 8, 3, 34, 91, 35, 84, 92, 6, 66, 79, 36, 93], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [25, 71, 2, 3, 66, 74, 80, 67, 77, 84, 94, 69, 95, 96, 97], addr30⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [0, 71, 84, 8, 73, 4, 80, 98, 22, 67, 91, 70, 65, 82, 33, 35, 77, 76, 85, 99], addr31⟩⟩
  | 32 => ⟨10, some ⟨scheme32, [2, 65, 66, 80, 31, 91, 8, 35, 30, 99, 67, 72, 22, 71, 100, 37, 101], addr32⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [0, 71, 73, 33, 65, 36, 79, 38, 72, 67, 102, 22, 98, 103, 104], addr33⟩⟩
  | 34 => ⟨10, some ⟨scheme34, [0, 71, 65, 21, 79, 25, 83, 22, 37, 74, 24, 70, 2, 78, 73, 38, 100, 39, 105, 106], addr34⟩⟩
  | 35 => ⟨10, some ⟨scheme35, [2, 65, 24, 71, 94, 33, 100, 0, 103, 74, 98, 107], addr35⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [0, 71, 73, 79, 21, 85, 84, 65, 70, 40, 108, 74, 103], addr36⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [0, 73, 3, 71, 79, 65, 67, 103, 87, 2, 99, 91, 88, 80, 41, 109, 38, 76, 42, 22, 24, 74, 84, 86, 108, 43, 110, 111, 112, 113, 114], addr37⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [6, 71, 100, 80, 22, 115, 116, 65, 66, 87, 44, 117, 118, 1, 82, 119], addr38⟩⟩
  | 39 => ⟨10, some ⟨scheme39, [2, 71, 6, 100, 1, 33, 65, 26, 91, 45, 46, 120, 121, 122, 123, 47, 4, 74, 78, 72, 88, 48, 124, 125], addr39⟩⟩
  | 40 => ⟨10, some ⟨scheme40, [0, 71, 6, 65, 1, 103, 126, 127, 70, 84, 37, 116, 82, 46, 78, 115, 87, 109, 49, 128], addr40⟩⟩
  | 41 => ⟨10, some ⟨scheme41, [25, 71, 100, 6, 47, 74, 33, 72, 66, 65, 67, 13, 70, 8, 124, 76, 50], addr41⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [6, 2, 129, 1, 4, 70, 51, 52, 73, 84, 65, 76, 80, 53, 54, 113], addr42⟩⟩
  | 43 => ⟨10, some ⟨scheme43, [0, 71, 129, 6, 12, 65, 14, 53, 110, 108, 72, 73, 1, 21, 82, 98, 130, 33, 103, 76, 118, 125, 55], addr43⟩⟩
  | 44 => ⟨10, some ⟨scheme44, [2, 71, 65, 87, 84, 26, 69, 35, 91, 86, 106, 131, 73, 74, 103], addr44⟩⟩
  | 45 => ⟨10, some ⟨scheme45, [0, 71, 17, 70, 84, 132, 65, 32, 27, 12, 95, 133], addr45⟩⟩
  | 46 => ⟨10, some ⟨scheme46, [0, 71, 73, 26, 15, 35, 74, 84, 70, 91, 106, 134], addr46⟩⟩
  | 47 => ⟨10, some ⟨scheme47, [0, 71, 26, 91, 65, 8, 25, 103, 87, 24, 84], addr47⟩⟩
  | 48 => ⟨10, some ⟨scheme48, [0, 71, 79, 3, 14, 87, 37, 78, 1, 66, 67, 77, 56, 94, 22, 4], addr48⟩⟩
  | 49 => ⟨10, some ⟨scheme49, [24, 71, 26, 73, 3, 22, 79, 65, 57, 58, 19, 40, 84, 59, 135, 103, 74, 60, 102, 61, 136, 137], addr49⟩⟩
  | 50 => ⟨10, some ⟨scheme50, [0, 17, 6, 72, 71, 102, 83, 1, 70, 73, 20, 8, 138, 26, 56], addr50⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 65, 1, 66, 67, 68, 2], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0, 66, 67, 69, 2], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [2, 65, 66, 3, 67, 0, 70, 4], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [2, 66, 65, 3, 67, 71, 72], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [4, 1, 0, 66, 5, 71, 70, 68, 3, 6, 7, 8, 9, 73], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [0, 67, 5, 4, 66, 68, 71, 1, 8, 74, 75, 10, 76, 11, 12, 77, 78, 70, 7, 13], addr56⟩⟩
  | 57 => ⟨15, some ⟨scheme57, [0, 66, 78, 1, 74, 67, 14, 68, 69, 75, 15, 16], addr57⟩⟩
  | 58 => ⟨15, some ⟨scheme58, [0, 68, 1, 66, 67, 74, 14, 6, 78, 12, 75, 70], addr58⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [4, 3, 66, 74, 0, 70, 79, 80, 67, 8, 69], addr59⟩⟩
  | 60 => ⟨15, some ⟨scheme60, [2, 78, 6, 8, 66, 3, 72, 68, 1, 67, 81, 70, 80], addr60⟩⟩
  | 61 => ⟨15, some ⟨scheme61, [2, 71, 82, 3, 67, 72, 1, 7], addr61⟩⟩
  | 62 => ⟨15, some ⟨scheme62, [2, 70, 66, 3, 67, 17, 8, 11], addr62⟩⟩
  | 63 => ⟨15, some ⟨scheme63, [0, 8, 66, 1, 68, 67, 74, 83, 84, 3, 15], addr63⟩⟩
  | 64 => ⟨15, some ⟨scheme64, [17, 6, 3, 1, 66, 68, 13, 79, 67, 85], addr64⟩⟩
  | 65 => ⟨15, some ⟨scheme65, [4, 3, 1, 18, 66, 5, 83, 86, 70, 19, 20, 87, 21, 88], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x41]

end Levine.ChartWalshPrice.SignedPivot5_3465
