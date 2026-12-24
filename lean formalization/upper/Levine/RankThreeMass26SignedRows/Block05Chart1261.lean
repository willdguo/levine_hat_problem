import Levine.RankThreeMass26SignedRows.Block05Chart1261Price
import Levine.RankThreeMass26SignedRows.Block05Chart1261cellGroup000
import Levine.RankThreeMass26SignedRows.Block05Chart1261cellGroup001
import Levine.RankThreeMass26SignedRows.Block05Chart1261cellGroup002
import Levine.RankThreeMass26SignedRows.Block05Chart1261cellGroup003
import Levine.RankThreeMass26SignedRows.Block05Chart1261cellGroup004
import Levine.RankThreeMass26SignedRows.Block05Chart1261cellGroup005
import Levine.RankThreeMass26SignedRows.Block05Chart1261cellGroup006
import Levine.RankThreeMass26SignedRows.Block05Chart1261cellGroup007
import Levine.RankThreeMass26SignedRows.Block05Chart1261cellGroup008
import Levine.RankThreeMass26SignedRows.Block05Chart1261cellGroup009
import Levine.RankThreeMass26SignedRows.Block05Chart1261cellGroup010
import Levine.RankThreeMass26SignedRows.Block05Chart1261cellGroup011
import Levine.RankThreeMass26SignedRows.Block05Chart1261cellGroup012
import Levine.RankThreeMass26SignedRows.Block05Chart1261cellGroup013
import Levine.RankThreeMass26SignedRows.Block05Chart1261cellGroup014
import Levine.RankThreeMass26SignedRows.Block05Chart1261cellGroup015
import Levine.RankThreeMass26SignedRows.Block05Chart1261cellGroup016
import Levine.RankThreeMass26SignedRows.Block05Chart1261cellGroup017
import Levine.RankThreeMass26SignedRows.Block05Chart1261cellGroup018
import Levine.RankThreeMass26SignedRows.Block05Chart1261cellGroup019
import Levine.RankThreeMass26SignedRows.Block05Chart1261cellGroup020
import Levine.RankThreeMass26SignedRows.Block05Chart1261cellGroup021

namespace Levine.RankThreeMass26Signed

def circuitBlock5Chart1261 : Verified := ⟨Split1261.receipt, by
  apply test_of_parts
  · exact Split1261.price_ok
  · change (Split1261.cellGroup000 ++ Split1261.cellGroup001 ++ Split1261.cellGroup002 ++ Split1261.cellGroup003 ++ Split1261.cellGroup004 ++ Split1261.cellGroup005 ++ Split1261.cellGroup006 ++ Split1261.cellGroup007 ++ Split1261.cellGroup008 ++ Split1261.cellGroup009 ++ Split1261.cellGroup010 ++ Split1261.cellGroup011 ++ Split1261.cellGroup012 ++ Split1261.cellGroup013 ++ Split1261.cellGroup014 ++ Split1261.cellGroup015 ++ Split1261.cellGroup016 ++ Split1261.cellGroup017 ++ Split1261.cellGroup018 ++ Split1261.cellGroup019 ++ Split1261.cellGroup020 ++ Split1261.cellGroup021).all (cellPart Split1261.receipt) = true
    simp only [List.all_append, Split1261.cellGroup000_ok, Split1261.cellGroup001_ok, Split1261.cellGroup002_ok, Split1261.cellGroup003_ok, Split1261.cellGroup004_ok, Split1261.cellGroup005_ok, Split1261.cellGroup006_ok, Split1261.cellGroup007_ok, Split1261.cellGroup008_ok, Split1261.cellGroup009_ok, Split1261.cellGroup010_ok, Split1261.cellGroup011_ok, Split1261.cellGroup012_ok, Split1261.cellGroup013_ok, Split1261.cellGroup014_ok, Split1261.cellGroup015_ok, Split1261.cellGroup016_ok, Split1261.cellGroup017_ok, Split1261.cellGroup018_ok, Split1261.cellGroup019_ok, Split1261.cellGroup020_ok, Split1261.cellGroup021_ok, Bool.and_self]⟩

end Levine.RankThreeMass26Signed
