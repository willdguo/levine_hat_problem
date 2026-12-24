import Levine.RankThreeMass26SignedRows.Block05Chart1154Price
import Levine.RankThreeMass26SignedRows.Block05Chart1154cellGroup000
import Levine.RankThreeMass26SignedRows.Block05Chart1154cellGroup001
import Levine.RankThreeMass26SignedRows.Block05Chart1154cellGroup002
import Levine.RankThreeMass26SignedRows.Block05Chart1154cellGroup003
import Levine.RankThreeMass26SignedRows.Block05Chart1154cellGroup004
import Levine.RankThreeMass26SignedRows.Block05Chart1154cellGroup005
import Levine.RankThreeMass26SignedRows.Block05Chart1154cellGroup006
import Levine.RankThreeMass26SignedRows.Block05Chart1154cellGroup007
import Levine.RankThreeMass26SignedRows.Block05Chart1154cellGroup008
import Levine.RankThreeMass26SignedRows.Block05Chart1154cellGroup009
import Levine.RankThreeMass26SignedRows.Block05Chart1154cellGroup010
import Levine.RankThreeMass26SignedRows.Block05Chart1154cellGroup011
import Levine.RankThreeMass26SignedRows.Block05Chart1154cellGroup012
import Levine.RankThreeMass26SignedRows.Block05Chart1154cellGroup013
import Levine.RankThreeMass26SignedRows.Block05Chart1154cellGroup014
import Levine.RankThreeMass26SignedRows.Block05Chart1154cellGroup015
import Levine.RankThreeMass26SignedRows.Block05Chart1154cellGroup016

namespace Levine.RankThreeMass26Signed

def circuitBlock5Chart1154 : Verified := ⟨Split1154.receipt, by
  apply test_of_parts
  · exact Split1154.price_ok
  · change (Split1154.cellGroup000 ++ Split1154.cellGroup001 ++ Split1154.cellGroup002 ++ Split1154.cellGroup003 ++ Split1154.cellGroup004 ++ Split1154.cellGroup005 ++ Split1154.cellGroup006 ++ Split1154.cellGroup007 ++ Split1154.cellGroup008 ++ Split1154.cellGroup009 ++ Split1154.cellGroup010 ++ Split1154.cellGroup011 ++ Split1154.cellGroup012 ++ Split1154.cellGroup013 ++ Split1154.cellGroup014 ++ Split1154.cellGroup015 ++ Split1154.cellGroup016).all (cellPart Split1154.receipt) = true
    simp only [List.all_append, Split1154.cellGroup000_ok, Split1154.cellGroup001_ok, Split1154.cellGroup002_ok, Split1154.cellGroup003_ok, Split1154.cellGroup004_ok, Split1154.cellGroup005_ok, Split1154.cellGroup006_ok, Split1154.cellGroup007_ok, Split1154.cellGroup008_ok, Split1154.cellGroup009_ok, Split1154.cellGroup010_ok, Split1154.cellGroup011_ok, Split1154.cellGroup012_ok, Split1154.cellGroup013_ok, Split1154.cellGroup014_ok, Split1154.cellGroup015_ok, Split1154.cellGroup016_ok, Bool.and_self]⟩

end Levine.RankThreeMass26Signed
