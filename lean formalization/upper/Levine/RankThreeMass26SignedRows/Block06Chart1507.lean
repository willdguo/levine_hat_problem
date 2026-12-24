import Levine.RankThreeMass26SignedRows.Block06Chart1507Price
import Levine.RankThreeMass26SignedRows.Block06Chart1507cellGroup000
import Levine.RankThreeMass26SignedRows.Block06Chart1507cellGroup001
import Levine.RankThreeMass26SignedRows.Block06Chart1507cellGroup002
import Levine.RankThreeMass26SignedRows.Block06Chart1507cellGroup003
import Levine.RankThreeMass26SignedRows.Block06Chart1507cellGroup004
import Levine.RankThreeMass26SignedRows.Block06Chart1507cellGroup005
import Levine.RankThreeMass26SignedRows.Block06Chart1507cellGroup006
import Levine.RankThreeMass26SignedRows.Block06Chart1507cellGroup007
import Levine.RankThreeMass26SignedRows.Block06Chart1507cellGroup008
import Levine.RankThreeMass26SignedRows.Block06Chart1507cellGroup009
import Levine.RankThreeMass26SignedRows.Block06Chart1507cellGroup010
import Levine.RankThreeMass26SignedRows.Block06Chart1507cellGroup011

namespace Levine.RankThreeMass26Signed

def circuitBlock6Chart1507 : Verified := ⟨Split1507.receipt, by
  apply test_of_parts
  · exact Split1507.price_ok
  · change (Split1507.cellGroup000 ++ Split1507.cellGroup001 ++ Split1507.cellGroup002 ++ Split1507.cellGroup003 ++ Split1507.cellGroup004 ++ Split1507.cellGroup005 ++ Split1507.cellGroup006 ++ Split1507.cellGroup007 ++ Split1507.cellGroup008 ++ Split1507.cellGroup009 ++ Split1507.cellGroup010 ++ Split1507.cellGroup011).all (cellPart Split1507.receipt) = true
    simp only [List.all_append, Split1507.cellGroup000_ok, Split1507.cellGroup001_ok, Split1507.cellGroup002_ok, Split1507.cellGroup003_ok, Split1507.cellGroup004_ok, Split1507.cellGroup005_ok, Split1507.cellGroup006_ok, Split1507.cellGroup007_ok, Split1507.cellGroup008_ok, Split1507.cellGroup009_ok, Split1507.cellGroup010_ok, Split1507.cellGroup011_ok, Bool.and_self]⟩

end Levine.RankThreeMass26Signed
