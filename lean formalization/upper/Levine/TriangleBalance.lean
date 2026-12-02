import Levine.TriangleBoxes
import Levine.TriangleBalance.Band00
import Levine.TriangleBalance.Band01
import Levine.TriangleBalance.Band02
import Levine.TriangleBalance.Band03
import Levine.TriangleBalance.Band04
import Levine.TriangleBalance.Band05
import Levine.TriangleBalance.Band06
import Levine.TriangleBalance.Band07
import Levine.TriangleBalance.Band08
import Levine.TriangleBalance.Band09
import Levine.TriangleBalance.Band10
import Levine.TriangleBalance.Band11
import Levine.TriangleBalance.Band12
import Levine.TriangleBalance.Band13
import Levine.TriangleBalance.Band14
import Levine.TriangleBalance.Band15

/-! The entire error and residual-mass domain is covered, including
all shared subdivision boundaries and arbitrarily small positive light weights. -/

namespace Levine.Triangle.Numerics

theorem continuous_balance {η : ℝ} (hη : 0 ≤ η) (hηmax : η ≤ 3/80) : Balance η := by
  have hlo : (gridEta 0 : ℝ) ≤ η := by simpa [gridEta] using hη
  have hhi : η ≤ (gridEta 512 : ℝ) := by norm_num [gridEta]; exact hηmax
  have cert : Certified η := by
    rcases le_total η (gridEta 256 : ℝ) with h256 | h256
    · rcases le_total η (gridEta 128 : ℝ) with h128 | h128
      · rcases le_total η (gridEta 64 : ℝ) with h64 | h64
        · rcases le_total η (gridEta 32 : ℝ) with h32 | h32
          · exact Band00.cover hlo h32
          · exact Band01.cover h32 h64
        · rcases le_total η (gridEta 96 : ℝ) with h96 | h96
          · exact Band02.cover h64 h96
          · exact Band03.cover h96 h128
      · rcases le_total η (gridEta 192 : ℝ) with h192 | h192
        · rcases le_total η (gridEta 160 : ℝ) with h160 | h160
          · exact Band04.cover h128 h160
          · exact Band05.cover h160 h192
        · rcases le_total η (gridEta 224 : ℝ) with h224 | h224
          · exact Band06.cover h192 h224
          · exact Band07.cover h224 h256
    · rcases le_total η (gridEta 384 : ℝ) with h384 | h384
      · rcases le_total η (gridEta 320 : ℝ) with h320 | h320
        · rcases le_total η (gridEta 288 : ℝ) with h288 | h288
          · exact Band08.cover h256 h288
          · exact Band09.cover h288 h320
        · rcases le_total η (gridEta 352 : ℝ) with h352 | h352
          · exact Band10.cover h320 h352
          · exact Band11.cover h352 h384
      · rcases le_total η (gridEta 448 : ℝ) with h448 | h448
        · rcases le_total η (gridEta 416 : ℝ) with h416 | h416
          · exact Band12.cover h384 h416
          · exact Band13.cover h416 h448
        · rcases le_total η (gridEta 480 : ℝ) with h480 | h480
          · exact Band14.cover h448 h480
          · exact Band15.cover h480 hhi
  obtain ⟨i, s, ok, h₀, h₁⟩ := cert
  exact slab_sound s ok h₀ h₁

end Levine.Triangle.Numerics
