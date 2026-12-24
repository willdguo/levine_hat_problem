import Levine.RankThreeMass26SignedRows.Block04Chart1011Price
import Levine.RankThreeMass26SignedRows.Block04Chart1011cellGroup000
import Levine.RankThreeMass26SignedRows.Block04Chart1011cellGroup001
import Levine.RankThreeMass26SignedRows.Block04Chart1011cellGroup002
import Levine.RankThreeMass26SignedRows.Block04Chart1011cellGroup003
import Levine.RankThreeMass26SignedRows.Block04Chart1011cellGroup004
import Levine.RankThreeMass26SignedRows.Block04Chart1011cellGroup005
import Levine.RankThreeMass26SignedRows.Block04Chart1011cellGroup006
import Levine.RankThreeMass26SignedRows.Block04Chart1011cellGroup007
import Levine.RankThreeMass26SignedRows.Block04Chart1011cellGroup008
import Levine.RankThreeMass26SignedRows.Block04Chart1011cellGroup009
import Levine.RankThreeMass26SignedRows.Block04Chart1011cellGroup010
import Levine.RankThreeMass26SignedRows.Block04Chart1011cellGroup011
import Levine.RankThreeMass26SignedRows.Block04Chart1011cellGroup012
import Levine.RankThreeMass26SignedRows.Block04Chart1011cellGroup013
import Levine.RankThreeMass26SignedRows.Block04Chart1011cellGroup014
import Levine.RankThreeMass26SignedRows.Block04Chart1011cellGroup015
import Levine.RankThreeMass26SignedRows.Block04Chart1011cellGroup016
import Levine.RankThreeMass26SignedRows.Block04Chart1011cellGroup017
import Levine.RankThreeMass26SignedRows.Block04Chart1011cellGroup018
import Levine.RankThreeMass26SignedRows.Block04Chart1011cellGroup019
import Levine.RankThreeMass26SignedRows.Block04Chart1011cellGroup020
import Levine.RankThreeMass26SignedRows.Block04Chart1011cellGroup021
import Levine.RankThreeMass26SignedRows.Block04Chart1011cellGroup022
import Levine.RankThreeMass26SignedRows.Block04Chart1011cellGroup023
import Levine.RankThreeMass26SignedRows.Block04Chart1011cellGroup024
import Levine.RankThreeMass26SignedRows.Block04Chart1011cellGroup025

namespace Levine.RankThreeMass26Signed

def circuitBlock4Chart1011 : Verified := ⟨Split1011.receipt, by
  apply test_of_parts
  · exact Split1011.price_ok
  · change (Split1011.cellGroup000 ++ Split1011.cellGroup001 ++ Split1011.cellGroup002 ++ Split1011.cellGroup003 ++ Split1011.cellGroup004 ++ Split1011.cellGroup005 ++ Split1011.cellGroup006 ++ Split1011.cellGroup007 ++ Split1011.cellGroup008 ++ Split1011.cellGroup009 ++ Split1011.cellGroup010 ++ Split1011.cellGroup011 ++ Split1011.cellGroup012 ++ Split1011.cellGroup013 ++ Split1011.cellGroup014 ++ Split1011.cellGroup015 ++ Split1011.cellGroup016 ++ Split1011.cellGroup017 ++ Split1011.cellGroup018 ++ Split1011.cellGroup019 ++ Split1011.cellGroup020 ++ Split1011.cellGroup021 ++ Split1011.cellGroup022 ++ Split1011.cellGroup023 ++ Split1011.cellGroup024 ++ Split1011.cellGroup025).all (cellPart Split1011.receipt) = true
    simp only [List.all_append, Split1011.cellGroup000_ok, Split1011.cellGroup001_ok, Split1011.cellGroup002_ok, Split1011.cellGroup003_ok, Split1011.cellGroup004_ok, Split1011.cellGroup005_ok, Split1011.cellGroup006_ok, Split1011.cellGroup007_ok, Split1011.cellGroup008_ok, Split1011.cellGroup009_ok, Split1011.cellGroup010_ok, Split1011.cellGroup011_ok, Split1011.cellGroup012_ok, Split1011.cellGroup013_ok, Split1011.cellGroup014_ok, Split1011.cellGroup015_ok, Split1011.cellGroup016_ok, Split1011.cellGroup017_ok, Split1011.cellGroup018_ok, Split1011.cellGroup019_ok, Split1011.cellGroup020_ok, Split1011.cellGroup021_ok, Split1011.cellGroup022_ok, Split1011.cellGroup023_ok, Split1011.cellGroup024_ok, Split1011.cellGroup025_ok, Bool.and_self]⟩

end Levine.RankThreeMass26Signed
