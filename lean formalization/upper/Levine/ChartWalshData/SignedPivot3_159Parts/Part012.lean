import Levine.ChartWalshData.SignedPivot3_159Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot3_159

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot3_159


namespace Levine.ChartWalshPrice.SignedPivot3_159

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 3 159 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot3_159


namespace Levine.ChartWalshPrice.SignedPivot3_159

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def scheme1 : Scheme 3 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr1 : ℕ → ℕ := fun j => match j with
      | 2 => 12298
      | _ => 0

def scheme2 : Scheme 3 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr2 : ℕ → ℕ := fun j => match j with
      | 4 => 52
      | 6 => 16386
      | _ => 0

def scheme3 : Scheme 3 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun j => match j with
      | 0 => 56
      | 2 => 60
      | 4 => 12290
      | 6 => 20482
      | _ => 0

def scheme4 : Scheme 3 := ⟨[4], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr4 : ℕ → ℕ := fun j => match j with
      | 2 => 12310
      | 4 => 64
      | _ => 0

def scheme5 : Scheme 3 := ⟨[5], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr5 : ℕ → ℕ := fun j => match j with
      | 0 => 12294
      | _ => 0

def scheme6 : Scheme 3 := ⟨[6], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr6 : ℕ → ℕ := fun j => match j with
      | 0 => 68
      | _ => 0

def scheme7 : Scheme 3 := ⟨[7], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr7 : ℕ → ℕ := fun j => match j with
      | 4 => 72
      | _ => 0

def scheme8 : Scheme 3 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr8 : ℕ → ℕ := fun j => match j with
      | 2 => 76
      | _ => 0

def scheme9 : Scheme 3 := ⟨[9], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr9 : ℕ → ℕ := fun j => match j with
      | 0 => 80
      | _ => 0

def scheme10 : Scheme 3 := ⟨[10], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr10 : ℕ → ℕ := fun j => match j with
      | 4 => 12302
      | _ => 0

def scheme11 : Scheme 3 := ⟨[11], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr11 : ℕ → ℕ := fun j => match j with
      | 0 => 84
      | _ => 0

def scheme12 : Scheme 3 := ⟨[12], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr12 : ℕ → ℕ := fun j => match j with
      | 2 => 88
      | 4 => 92
      | _ => 0

def scheme13 : Scheme 3 := ⟨[13], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr13 : ℕ → ℕ := fun j => match j with
      | 2 => 12306
      | 6 => 96
      | _ => 0

def scheme14 : Scheme 3 := ⟨[14], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr14 : ℕ → ℕ := fun j => match j with
      | 4 => 12314
      | 6 => 100
      | _ => 0

def scheme15 : Scheme 3 := ⟨[15], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr15 : ℕ → ℕ := fun j => match j with
      | 4 => 104
      | 6 => 16390
      | _ => 0

def scheme16 : Scheme 6 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr16 : ℕ → ℕ := fun j => readGuide #[0x20000004e000000000000004200000000000000000000000000000000000000000000004a0000000000000000000000be00000046] (j % 15)

def scheme17 : Scheme 6 := ⟨[1, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr17 : ℕ → ℕ := fun j => readGuide #[0x520000010200000056000000000000000000000006000000c2000000000000005a000000000000000000000000] (j % 12)

def scheme18 : Scheme 6 := ⟨[2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr18 : ℕ → ℕ := fun j => match j with
      | 17 => 10
      | 19 => 94
      | 46 => 98
      | 62 => 102
      | _ => 0

def scheme19 : Scheme 6 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr19 : ℕ → ℕ := fun j => match j with
      | 46 => 14
      | 60 => 18
      | 62 => 106
      | _ => 0

def scheme20 : Scheme 6 := ⟨[3, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr20 : ℕ → ℕ := fun j => match j with
      | 30 => 22
      | 60 => 26
      | _ => 0

def scheme21 : Scheme 6 := ⟨[2, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr21 : ℕ → ℕ := fun j => match j with
      | 3 => 30
      | 46 => 198
      | _ => 0

def scheme22 : Scheme 6 := ⟨[1, 6], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr22 : ℕ → ℕ := fun j => match j with
      | 10 => 110
      | 58 => 202
      | _ => 0

def scheme23 : Scheme 6 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr23 : ℕ → ℕ := fun j => match j with
      | 9 => 4
      | 26 => 306
      | 42 => 310
      | 58 => 314
      | _ => 0

def scheme24 : Scheme 6 := ⟨[2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr24 : ℕ → ℕ := fun j => match j with
      | 30 => 206
      | 41 => 262
      | 46 => 210
      | _ => 0

def scheme25 : Scheme 6 := ⟨[3, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr25 : ℕ → ℕ := fun j => readGuide #[0x2200000072000000d6000000260000013e] (j % 5)

def scheme26 : Scheme 6 := ⟨[3, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr26 : ℕ → ℕ := fun j => match j with
      | 28 => 42
      | 46 => 118
      | _ => 0

def scheme27 : Scheme 6 := ⟨[2, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr27 : ℕ → ℕ := fun j => match j with
      | 12 => 8
      | 14 => 46
      | 44 => 12
      | 62 => 50
      | _ => 0

def scheme28 : Scheme 6 := ⟨[1, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr28 : ℕ → ℕ := fun j => match j with
      | 33 => 322
      | 39 => 122
      | 42 => 326
      | _ => 0

def scheme29 : Scheme 6 := ⟨[4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr29 : ℕ → ℕ := fun j => match j with
      | 19 => 16
      | 26 => 218
      | 42 => 266
      | _ => 0

def scheme30 : Scheme 6 := ⟨[5, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr30 : ℕ → ℕ := fun j => match j with
      | 1 => 20
      | 8 => 4098
      | _ => 0

def scheme31 : Scheme 6 := ⟨[6, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr31 : ℕ → ℕ := fun j => match j with
      | 35 => 126
      | 37 => 330
      | _ => 0

def scheme32 : Scheme 6 := ⟨[7, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr32 : ℕ → ℕ := fun _ => 0

def scheme33 : Scheme 6 := ⟨[5, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr33 : ℕ → ℕ := fun j => match j with
      | 8 => 4102
      | 40 => 130
      | 47 => 134
      | 61 => 138
      | _ => 0

def scheme34 : Scheme 6 := ⟨[4, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr34 : ℕ → ℕ := fun j => match j with
      | 1 => 24
      | 11 => 410
      | 26 => 418
      | 47 => 334
      | _ => 0

def scheme35 : Scheme 6 := ⟨[7, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr35 : ℕ → ℕ := fun j => match j with
      | 37 => 338
      | 61 => 342
      | _ => 0

def scheme36 : Scheme 6 := ⟨[6, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr36 : ℕ → ℕ := fun j => match j with
      | 11 => 142
      | 25 => 270
      | _ => 0

def scheme37 : Scheme 6 := ⟨[1, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr37 : ℕ → ℕ := fun j => match j with
      | 58 => 146
      | _ => 0

def scheme38 : Scheme 6 := ⟨[6, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr38 : ℕ → ℕ := fun j => match j with
      | 31 => 346
      | 41 => 222
      | 59 => 8194
      | _ => 0

def scheme39 : Scheme 6 := ⟨[7, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr39 : ℕ → ℕ := fun j => match j with
      | 13 => 350
      | 44 => 28
      | 59 => 354
      | _ => 0

def scheme40 : Scheme 6 := ⟨[4, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr40 : ℕ → ℕ := fun j => readGuide #[0x9a000000000000011200000096000000000000016e000000000000016a000000000000019e0000000000000000000000000000016600000000] (j % 15)

def scheme41 : Scheme 6 := ⟨[5, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr41 : ℕ → ℕ := fun j => match j with
      | 31 => 278
      | 41 => 32
      | _ => 0

def scheme42 : Scheme 6 := ⟨[2, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr42 : ℕ → ℕ := fun j => readGuide #[0x2400000000000000e6000000000000000000000172000000e2000000000000000000000028] (j % 11)

def scheme43 : Scheme 6 := ⟨[3, 13], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr43 : ℕ → ℕ := fun j => readGuide #[0xa60000000000000000000000a20000011a0000011e0000000000000000000000000000009e00000176] (j % 13)

def scheme44 : Scheme 6 := ⟨[7, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr44 : ℕ → ℕ := fun j => match j with
      | 29 => 378
      | 43 => 234
      | _ => 0

def scheme45 : Scheme 6 := ⟨[6, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr45 : ℕ → ℕ := fun j => match j with
      | 15 => 382
      | 43 => 386
      | 57 => 290
      | _ => 0

def scheme46 : Scheme 6 := ⟨[5, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr46 : ℕ → ℕ := fun j => match j with
      | 29 => 390
      | 37 => 394
      | 40 => 54
      | _ => 0

def scheme47 : Scheme 6 := ⟨[4, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr47 : ℕ → ℕ := fun j => match j with
      | 10 => 58
      | 15 => 398
      | 26 => 62
      | _ => 0

def scheme48 : Scheme 6 := ⟨[3, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr48 : ℕ → ℕ := fun j => match j with
      | 12 => 402
      | 14 => 294
      | 15 => 406
      | 62 => 170
      | _ => 0

def scheme49 : Scheme 6 := ⟨[2, 13], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr49 : ℕ → ℕ := fun j => readGuide #[0xb6000000000000012a000000ba000001a600000000000000b2000000ae000000ee0000002c00000030] (j % 11)

def scheme50 : Scheme 6 := ⟨[1, 14], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr50 : ℕ → ℕ := fun j => readGuide #[0x1aa000000f20000000000000000000000fe000000000000012e0000000000000000000000f600000000000000fa] (j % 13)

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨3, some ⟨scheme1, [11, 5, 12], addr1⟩⟩
  | 2 => ⟨3, some ⟨scheme2, [11, 5, 13], addr2⟩⟩
  | 3 => ⟨3, some ⟨scheme3, [11], addr3⟩⟩
  | 4 => ⟨3, some ⟨scheme4, [11, 5], addr4⟩⟩
  | 5 => ⟨3, some ⟨scheme5, [11, 5, 14, 15], addr5⟩⟩
  | 6 => ⟨3, some ⟨scheme6, [11, 5, 16, 17], addr6⟩⟩
  | 7 => ⟨3, some ⟨scheme7, [11, 5, 17], addr7⟩⟩
  | 8 => ⟨3, some ⟨scheme8, [11, 5, 14, 15], addr8⟩⟩
  | 9 => ⟨3, some ⟨scheme9, [11, 5, 18], addr9⟩⟩
  | 10 => ⟨3, some ⟨scheme10, [11, 5, 14, 13], addr10⟩⟩
  | 11 => ⟨3, some ⟨scheme11, [11, 5, 16, 19], addr11⟩⟩
  | 12 => ⟨3, some ⟨scheme12, [11, 5], addr12⟩⟩
  | 13 => ⟨3, some ⟨scheme13, [11, 5, 15], addr13⟩⟩
  | 14 => ⟨3, some ⟨scheme14, [11, 5, 20], addr14⟩⟩
  | 15 => ⟨3, some ⟨scheme15, [11, 5, 21], addr15⟩⟩
  | 16 => ⟨6, some ⟨scheme16, [0, 11, 12, 13, 14, 1, 15], addr16⟩⟩
  | 17 => ⟨6, some ⟨scheme17, [0, 11, 16, 2, 17], addr17⟩⟩
  | 18 => ⟨6, some ⟨scheme18, [0, 11, 18, 17, 13, 19], addr18⟩⟩
  | 19 => ⟨6, some ⟨scheme19, [0, 11, 13, 15, 18, 20, 14, 3, 4], addr19⟩⟩
  | 20 => ⟨6, some ⟨scheme20, [0, 11, 16, 5, 19, 13, 18, 21], addr20⟩⟩
  | 21 => ⟨6, some ⟨scheme21, [5, 11, 0, 15, 20, 14, 22, 23], addr21⟩⟩
  | 22 => ⟨6, some ⟨scheme22, [5, 11, 0, 21, 13, 24, 12, 25], addr22⟩⟩
  | 23 => ⟨6, some ⟨scheme23, [0, 11, 18, 26], addr23⟩⟩
  | 24 => ⟨6, some ⟨scheme24, [0, 11, 18, 26, 23, 27, 1, 28], addr24⟩⟩
  | 25 => ⟨6, some ⟨scheme25, [0, 11, 18, 13, 29, 30, 27], addr25⟩⟩
  | 26 => ⟨6, some ⟨scheme26, [4, 11, 18, 13, 30, 23, 6, 31], addr26⟩⟩
  | 27 => ⟨6, some ⟨scheme27, [0, 18, 11, 32, 31, 13], addr27⟩⟩
  | 28 => ⟨6, some ⟨scheme28, [0, 11, 27, 13, 12, 7, 23], addr28⟩⟩
  | 29 => ⟨6, some ⟨scheme29, [1, 11, 28, 33, 21, 27], addr29⟩⟩
  | 30 => ⟨6, some ⟨scheme30, [1, 11, 30, 27, 0], addr30⟩⟩
  | 31 => ⟨6, some ⟨scheme31, [1, 11, 27, 13, 0, 29], addr31⟩⟩
  | 32 => ⟨6, some ⟨scheme32, [5, 11, 27, 1, 34, 0, 24], addr32⟩⟩
  | 33 => ⟨6, some ⟨scheme33, [0, 11, 26, 8, 35, 36], addr33⟩⟩
  | 34 => ⟨6, some ⟨scheme34, [0, 11, 18, 17, 8], addr34⟩⟩
  | 35 => ⟨6, some ⟨scheme35, [5, 11, 37, 0, 17, 26, 27, 38], addr35⟩⟩
  | 36 => ⟨6, some ⟨scheme36, [0, 11, 18, 13, 39], addr36⟩⟩
  | 37 => ⟨6, some ⟨scheme37, [1, 11, 27, 18, 0, 2, 8], addr37⟩⟩
  | 38 => ⟨6, some ⟨scheme38, [0, 11, 18, 21, 13, 26, 32], addr38⟩⟩
  | 39 => ⟨6, some ⟨scheme39, [5, 11, 0, 24, 35, 12, 9], addr39⟩⟩
  | 40 => ⟨6, some ⟨scheme40, [0, 11, 18, 24, 40, 17, 37, 27], addr40⟩⟩
  | 41 => ⟨6, some ⟨scheme41, [0, 11, 18, 30, 41, 42, 6, 31, 32, 43], addr41⟩⟩
  | 42 => ⟨6, some ⟨scheme42, [6, 11, 18, 24, 27, 0, 1, 12, 10], addr42⟩⟩
  | 43 => ⟨6, some ⟨scheme43, [0, 11, 14, 13, 44, 9, 16], addr43⟩⟩
  | 44 => ⟨6, some ⟨scheme44, [5, 11, 37, 0, 26, 17], addr44⟩⟩
  | 45 => ⟨6, some ⟨scheme45, [1, 18, 11, 35, 13, 17], addr45⟩⟩
  | 46 => ⟨6, some ⟨scheme46, [1, 11, 37, 27, 45, 4, 30], addr46⟩⟩
  | 47 => ⟨6, some ⟨scheme47, [0, 11, 18, 46, 13, 40, 17, 47], addr47⟩⟩
  | 48 => ⟨6, some ⟨scheme48, [1, 11, 37, 13, 48, 0, 24, 20], addr48⟩⟩
  | 49 => ⟨6, some ⟨scheme49, [0, 11, 37, 46, 1, 12], addr49⟩⟩
  | 50 => ⟨6, some ⟨scheme50, [0, 11, 18, 24, 12, 17, 37, 32], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xb]

end Levine.ChartWalshPrice.SignedPivot3_159


namespace Levine.ChartWalshPrice.SignedPivot3_159

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidImage0 : Star.test rotation3 plan pool guard hints bank ⟨0, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage1 : Star.test rotation3 plan pool guard hints bank ⟨1, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage2 : Star.test rotation3 plan pool guard hints bank ⟨2, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage3 : Star.test rotation3 plan pool guard hints bank ⟨3, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage4 : Star.test rotation3 plan pool guard hints bank ⟨4, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage5 : Star.test rotation3 plan pool guard hints bank ⟨5, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage6 : Star.test rotation3 plan pool guard hints bank ⟨6, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage7 : Star.test rotation3 plan pool guard hints bank ⟨7, by decide⟩ = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_159
