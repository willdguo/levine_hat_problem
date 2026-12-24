import Levine.RankThreeMass26SignedRows.Block05Chart1488Price
import Levine.RankThreeMass26SignedRows.Block05Chart1488cellGroup000
import Levine.RankThreeMass26SignedRows.Block05Chart1488cellGroup001
import Levine.RankThreeMass26SignedRows.Block05Chart1488cellGroup002
import Levine.RankThreeMass26SignedRows.Block05Chart1488cellGroup003
import Levine.RankThreeMass26SignedRows.Block05Chart1488cellGroup004
import Levine.RankThreeMass26SignedRows.Block05Chart1488cellGroup005
import Levine.RankThreeMass26SignedRows.Block05Chart1488cellGroup006
import Levine.RankThreeMass26SignedRows.Block05Chart1488cellGroup007
import Levine.RankThreeMass26SignedRows.Block05Chart1488cellGroup008
import Levine.RankThreeMass26SignedRows.Block05Chart1488cellGroup009
import Levine.RankThreeMass26SignedRows.Block05Chart1488cellGroup010
import Levine.RankThreeMass26SignedRows.Block05Chart1488cellGroup011
import Levine.RankThreeMass26SignedRows.Block05Chart1488cellGroup012
import Levine.RankThreeMass26SignedRows.Block05Chart1488cellGroup013

namespace Levine.RankThreeMass26Signed

def circuitBlock5Chart1488 : Verified := ⟨Split1488.receipt, by
  apply test_of_parts
  · exact Split1488.price_ok
  · change (Split1488.cellGroup000 ++ Split1488.cellGroup001 ++ Split1488.cellGroup002 ++ Split1488.cellGroup003 ++ Split1488.cellGroup004 ++ Split1488.cellGroup005 ++ Split1488.cellGroup006 ++ Split1488.cellGroup007 ++ Split1488.cellGroup008 ++ Split1488.cellGroup009 ++ Split1488.cellGroup010 ++ Split1488.cellGroup011 ++ Split1488.cellGroup012 ++ Split1488.cellGroup013).all (cellPart Split1488.receipt) = true
    simp only [List.all_append, Split1488.cellGroup000_ok, Split1488.cellGroup001_ok, Split1488.cellGroup002_ok, Split1488.cellGroup003_ok, Split1488.cellGroup004_ok, Split1488.cellGroup005_ok, Split1488.cellGroup006_ok, Split1488.cellGroup007_ok, Split1488.cellGroup008_ok, Split1488.cellGroup009_ok, Split1488.cellGroup010_ok, Split1488.cellGroup011_ok, Split1488.cellGroup012_ok, Split1488.cellGroup013_ok, Bool.and_self]⟩

end Levine.RankThreeMass26Signed
