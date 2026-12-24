import Levine.RankThreeMass26SignedRows.Block04Chart1020Price
import Levine.RankThreeMass26SignedRows.Block04Chart1020cellGroup000
import Levine.RankThreeMass26SignedRows.Block04Chart1020cellGroup001
import Levine.RankThreeMass26SignedRows.Block04Chart1020cellGroup002
import Levine.RankThreeMass26SignedRows.Block04Chart1020cellGroup003
import Levine.RankThreeMass26SignedRows.Block04Chart1020cellGroup004
import Levine.RankThreeMass26SignedRows.Block04Chart1020cellGroup005
import Levine.RankThreeMass26SignedRows.Block04Chart1020cellGroup006
import Levine.RankThreeMass26SignedRows.Block04Chart1020cellGroup007
import Levine.RankThreeMass26SignedRows.Block04Chart1020cellGroup008
import Levine.RankThreeMass26SignedRows.Block04Chart1020cellGroup009
import Levine.RankThreeMass26SignedRows.Block04Chart1020cellGroup010
import Levine.RankThreeMass26SignedRows.Block04Chart1020cellGroup011
import Levine.RankThreeMass26SignedRows.Block04Chart1020cellGroup012
import Levine.RankThreeMass26SignedRows.Block04Chart1020cellGroup013
import Levine.RankThreeMass26SignedRows.Block04Chart1020cellGroup014
import Levine.RankThreeMass26SignedRows.Block04Chart1020cellGroup015
import Levine.RankThreeMass26SignedRows.Block04Chart1020cellGroup016
import Levine.RankThreeMass26SignedRows.Block04Chart1020cellGroup017
import Levine.RankThreeMass26SignedRows.Block04Chart1020cellGroup018
import Levine.RankThreeMass26SignedRows.Block04Chart1020cellGroup019

namespace Levine.RankThreeMass26Signed

def circuitBlock4Chart1020 : Verified := ⟨Split1020.receipt, by
  apply test_of_parts
  · exact Split1020.price_ok
  · change (Split1020.cellGroup000 ++ Split1020.cellGroup001 ++ Split1020.cellGroup002 ++ Split1020.cellGroup003 ++ Split1020.cellGroup004 ++ Split1020.cellGroup005 ++ Split1020.cellGroup006 ++ Split1020.cellGroup007 ++ Split1020.cellGroup008 ++ Split1020.cellGroup009 ++ Split1020.cellGroup010 ++ Split1020.cellGroup011 ++ Split1020.cellGroup012 ++ Split1020.cellGroup013 ++ Split1020.cellGroup014 ++ Split1020.cellGroup015 ++ Split1020.cellGroup016 ++ Split1020.cellGroup017 ++ Split1020.cellGroup018 ++ Split1020.cellGroup019).all (cellPart Split1020.receipt) = true
    simp only [List.all_append, Split1020.cellGroup000_ok, Split1020.cellGroup001_ok, Split1020.cellGroup002_ok, Split1020.cellGroup003_ok, Split1020.cellGroup004_ok, Split1020.cellGroup005_ok, Split1020.cellGroup006_ok, Split1020.cellGroup007_ok, Split1020.cellGroup008_ok, Split1020.cellGroup009_ok, Split1020.cellGroup010_ok, Split1020.cellGroup011_ok, Split1020.cellGroup012_ok, Split1020.cellGroup013_ok, Split1020.cellGroup014_ok, Split1020.cellGroup015_ok, Split1020.cellGroup016_ok, Split1020.cellGroup017_ok, Split1020.cellGroup018_ok, Split1020.cellGroup019_ok, Bool.and_self]⟩

end Levine.RankThreeMass26Signed
