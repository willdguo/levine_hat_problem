import Levine.RankSixSigned.HubAssembly
import Levine.ChartWalshFixed
import Levine.ChartWalshSpaces

namespace Levine.FixedSpaces

open ChartWalshPrice.Adaptive.Pivot

namespace Row6_251_

def target : ℕ := RankSixSigned.hubMask 0

theorem safe : Spaces.Safe 6 251 (GraphCutSpan.Fixed.gate target) := by
  intro n i j different _odd chart rank a b rep pass f high
  simp only [GraphCutSpan.Fixed.gate, beq_iff_eq] at pass
  subst b
  exact RankSixSigned.four_masks (d := 0) (by decide) different chart rank rep high

end Row6_251_

namespace Row6_251_36

def target : ℕ := RankSixSigned.hubMask 36

theorem safe : Spaces.Safe 6 251 (GraphCutSpan.Fixed.gate target) := by
  intro n i j different _odd chart rank a b rep pass f high
  simp only [GraphCutSpan.Fixed.gate, beq_iff_eq] at pass
  subst b
  exact RankSixSigned.four_masks (d := 36) (by decide) different chart rank rep high

end Row6_251_36

namespace Row6_251_52

def target : ℕ := RankSixSigned.hubMask 52

theorem safe : Spaces.Safe 6 251 (GraphCutSpan.Fixed.gate target) := by
  intro n i j different _odd chart rank a b rep pass f high
  simp only [GraphCutSpan.Fixed.gate, beq_iff_eq] at pass
  subst b
  exact RankSixSigned.four_masks (d := 52) (by decide) different chart rank rep high

end Row6_251_52

namespace Row6_251_136

def target : ℕ := RankSixSigned.hubMask 136

theorem safe : Spaces.Safe 6 251 (GraphCutSpan.Fixed.gate target) := by
  intro n i j different _odd chart rank a b rep pass f high
  simp only [GraphCutSpan.Fixed.gate, beq_iff_eq] at pass
  subst b
  exact RankSixSigned.four_masks (d := 136) (by decide) different chart rank rep high

end Row6_251_136

end Levine.FixedSpaces
