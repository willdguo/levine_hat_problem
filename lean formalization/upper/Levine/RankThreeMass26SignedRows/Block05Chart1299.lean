import Levine.RankThreeMass26SignedRows.Block05Chart1299Price
import Levine.RankThreeMass26SignedRows.Block05Chart1299cellGroup000
import Levine.RankThreeMass26SignedRows.Block05Chart1299cellGroup001
import Levine.RankThreeMass26SignedRows.Block05Chart1299cellGroup002
import Levine.RankThreeMass26SignedRows.Block05Chart1299cellGroup003
import Levine.RankThreeMass26SignedRows.Block05Chart1299cellGroup004
import Levine.RankThreeMass26SignedRows.Block05Chart1299cellGroup005
import Levine.RankThreeMass26SignedRows.Block05Chart1299cellGroup006
import Levine.RankThreeMass26SignedRows.Block05Chart1299cellGroup007
import Levine.RankThreeMass26SignedRows.Block05Chart1299cellGroup008
import Levine.RankThreeMass26SignedRows.Block05Chart1299cellGroup009
import Levine.RankThreeMass26SignedRows.Block05Chart1299cellGroup010
import Levine.RankThreeMass26SignedRows.Block05Chart1299cellGroup011
import Levine.RankThreeMass26SignedRows.Block05Chart1299cellGroup012
import Levine.RankThreeMass26SignedRows.Block05Chart1299cellGroup013
import Levine.RankThreeMass26SignedRows.Block05Chart1299cellGroup014
import Levine.RankThreeMass26SignedRows.Block05Chart1299cellGroup015
import Levine.RankThreeMass26SignedRows.Block05Chart1299cellGroup016
import Levine.RankThreeMass26SignedRows.Block05Chart1299cellGroup017
import Levine.RankThreeMass26SignedRows.Block05Chart1299cellGroup018
import Levine.RankThreeMass26SignedRows.Block05Chart1299cellGroup019
import Levine.RankThreeMass26SignedRows.Block05Chart1299cellGroup020
import Levine.RankThreeMass26SignedRows.Block05Chart1299cellGroup021

namespace Levine.RankThreeMass26Signed

def circuitBlock5Chart1299 : Verified := ⟨Split1299.receipt, by
  apply test_of_parts
  · exact Split1299.price_ok
  · change (Split1299.cellGroup000 ++ Split1299.cellGroup001 ++ Split1299.cellGroup002 ++ Split1299.cellGroup003 ++ Split1299.cellGroup004 ++ Split1299.cellGroup005 ++ Split1299.cellGroup006 ++ Split1299.cellGroup007 ++ Split1299.cellGroup008 ++ Split1299.cellGroup009 ++ Split1299.cellGroup010 ++ Split1299.cellGroup011 ++ Split1299.cellGroup012 ++ Split1299.cellGroup013 ++ Split1299.cellGroup014 ++ Split1299.cellGroup015 ++ Split1299.cellGroup016 ++ Split1299.cellGroup017 ++ Split1299.cellGroup018 ++ Split1299.cellGroup019 ++ Split1299.cellGroup020 ++ Split1299.cellGroup021).all (cellPart Split1299.receipt) = true
    simp only [List.all_append, Split1299.cellGroup000_ok, Split1299.cellGroup001_ok, Split1299.cellGroup002_ok, Split1299.cellGroup003_ok, Split1299.cellGroup004_ok, Split1299.cellGroup005_ok, Split1299.cellGroup006_ok, Split1299.cellGroup007_ok, Split1299.cellGroup008_ok, Split1299.cellGroup009_ok, Split1299.cellGroup010_ok, Split1299.cellGroup011_ok, Split1299.cellGroup012_ok, Split1299.cellGroup013_ok, Split1299.cellGroup014_ok, Split1299.cellGroup015_ok, Split1299.cellGroup016_ok, Split1299.cellGroup017_ok, Split1299.cellGroup018_ok, Split1299.cellGroup019_ok, Split1299.cellGroup020_ok, Split1299.cellGroup021_ok, Bool.and_self]⟩

end Levine.RankThreeMass26Signed
