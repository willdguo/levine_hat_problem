import Levine.RankThreeCircuitCharts
import Levine.RankThreeUniformLayouts

namespace Levine.RankThreeMass26Signed

open SpaceCensus PhysicalChartRanks RankThreeCircuitCharts

private def layout (i : ℕ) := (RankThreeSigned.signedLayout i).val.stars

def test (p : Receipt) := p.testWith layout

abbrev Verified := {p : Receipt // test p = true}

theorem checkedRow (p : Verified) (hk : p.val.cube.val.chart < Archive.count 3) :
    Checked (Archive.basis 3 p.val.cube.val.chart) :=
  p.val.checkedWith hk layout p.property (fun t _ _ _ dist pat f =>
    RankThreeSigned.rejects (RankThreeSigned.signedLayout t) dist pat f)

end Levine.RankThreeMass26Signed
