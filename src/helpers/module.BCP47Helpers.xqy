xquery version "1.0";

(:
:   Module Name: Helper BCP47 Functions
:
:   Module Version: 1.0
:
:   Date: 2026 Jan 22
:
:   Copyright: Public Domain
:
:   Proprietary XQuery Extensions Used: xdmp (MarkLogic)
:
:   Xquery Specification: January 2007
:
:   Module Overview:     Helper BCP47 Functions
:
:)
   
(:~
:    Helper BCP47 Functions.
:
:   @author Kevin Ford (kefo@loc.gov)
:   @since January 22, 2026
:   @version 1.0
:)

module namespace bcp47helpers = 'info:lc/id-modules/bcp47helpers#';

import module namespace constants-languages         = "info:lc/id-modules/constants-languages#" at "../constants/constants-languages.xqy";

declare namespace marcxml       = "http://www.loc.gov/MARC21/slim";
declare namespace sc            = "info:lc/unicode/scriptcodes";
declare namespace map           = "http://marklogic.com/xdmp/map";

(:~
:   This function takes a string and attempts to return the most appropriate
:   script code.
:
:   https://jrgraphix.net/research/unicode_blocks.php
:   https://codepoints.net/U+109F
:   https://unicode.org/iso15924/iso15924-codes.html
:
:   @return iso-script-code as string
:)
declare function bcp47helpers:get-script($label) as xs:string {

    let $label-codepoints := fn:string-to-codepoints(fn:replace($label, ' ', ''))
    let $script-chars := bcp47helpers:_get-script-chars($label-codepoints)

    let $distinct-scripts := fn:distinct-values($script-chars) 
    let $otherscripts :=
        <scripts>
            {
                for $k in $distinct-scripts
                let $c := fn:count($script-chars[. = $k])
                where $c > 1 and fn:not(fn:empty($k)) and $k ne "latn" and $k ne "zyyy"
                order by $c descending
                return <script count="{$c}">{$k}</script>
            }
        </scripts>
            
    return 
        if ( fn:count($otherscripts/script) > 0 ) then
            if ( fn:exists($otherscripts/script[. = "kana"]) or fn:exists($otherscripts/script[. = "hira"]) ) then
                "jpan"
            else if (fn:exists($otherscripts/script[. = "hang"]) and fn:exists($otherscripts/script[. = "hani"]) ) then
                "kore"
            else
                xs:string($otherscripts/script[1])
        else
            "latn"
    
};


declare function bcp47helpers:_get-script-chars($codepoints as item()*) as item()* {
    for $cp in $codepoints
    return
        if ($cp > 249855 and $cp < 261184) then "seal"
		else if ($cp > 205743 and $cp < 210048) then "hani"
		else if ($cp > 201551 and $cp < 205744) then "hani"
		else if ($cp > 196607 and $cp < 201552) then "hani"
		else if ($cp > 194559 and $cp < 195104) then "hani"
		else if ($cp > 191471 and $cp < 192096) then "hani"
		else if ($cp > 183983 and $cp < 191472) then "hani"
		else if ($cp > 178207 and $cp < 183984) then "hani"
		else if ($cp > 177983 and $cp < 178208) then "hani"
		else if ($cp > 173823 and $cp < 177984) then "hani"
		else if ($cp > 131071 and $cp < 173792) then "hani"
		else if ($cp > 126463 and $cp < 126720) then "arab"
		else if ($cp > 125183 and $cp < 125280) then "adlm"
		else if ($cp > 124927 and $cp < 125152) then "mend"
		else if ($cp > 124895 and $cp < 124928) then "ethi"
		else if ($cp > 124607 and $cp < 124672) then "tayo"
		else if ($cp > 124367 and $cp < 124416) then "onao"
		else if ($cp > 124111 and $cp < 124160) then "nagm"
		else if ($cp > 123583 and $cp < 123648) then "wcho"
		else if ($cp > 123535 and $cp < 123584) then "toto"
		else if ($cp > 123135 and $cp < 123216) then "hmnp"
		else if ($cp > 122927 and $cp < 123024) then "cyrl"
		else if ($cp > 122879 and $cp < 122928) then "glag"
		else if ($cp > 122623 and $cp < 122880) then "latn"
		else if ($cp > 120831 and $cp < 121520) then "sgnw"
		else if ($cp > 119295 and $cp < 119376) then "grek"
		else if ($cp > 113823 and $cp < 113840) then "dupl"
		else if ($cp > 113663 and $cp < 113824) then "dupl"
		else if ($cp > 110959 and $cp < 111360) then "nshu"
		else if ($cp > 110895 and $cp < 110960) then "kana"
		else if ($cp > 110847 and $cp < 110896) then "hira"
		else if ($cp > 110591 and $cp < 110848) then "hira"
		else if ($cp > 110575 and $cp < 110592) then "kana"
		else if ($cp > 102815 and $cp < 102880) then "jurc"
		else if ($cp > 101887 and $cp < 102816) then "jurc"
		else if ($cp > 101759 and $cp < 101888) then "tang"
		else if ($cp > 101631 and $cp < 101760) then "tang"
		else if ($cp > 101119 and $cp < 101632) then "kits"
		else if ($cp > 100351 and $cp < 101120) then "tang"
		else if ($cp > 94207 and $cp < 100352) then "tang"
		else if ($cp > 94175 and $cp < 94208) then "hani"
		else if ($cp > 93951 and $cp < 94112) then "plrd"
		else if ($cp > 93855 and $cp < 93920) then "berf"
		else if ($cp > 93759 and $cp < 93856) then "medf"
		else if ($cp > 93567 and $cp < 93616) then "chis"
		else if ($cp > 93503 and $cp < 93568) then "krai"
		else if ($cp > 92927 and $cp < 93072) then "hmng"
		else if ($cp > 92879 and $cp < 92928) then "bass"
		else if ($cp > 92783 and $cp < 92880) then "tnsa"
		else if ($cp > 92735 and $cp < 92784) then "mroo"
		else if ($cp > 92159 and $cp < 92736) then "bamu"
		else if ($cp > 90367 and $cp < 90432) then "gukh"
		else if ($cp > 82943 and $cp < 83584) then "hluw"
		else if ($cp > 78943 and $cp < 82944) then "egyp"
		else if ($cp > 78895 and $cp < 78944) then "egyp"
		else if ($cp > 77823 and $cp < 78896) then "egyp"
		else if ($cp > 77711 and $cp < 77824) then "cpmn"
		else if ($cp > 75087 and $cp < 75408) then "pcun"
		else if ($cp > 74879 and $cp < 75088) then "xsux"
		else if ($cp > 74751 and $cp < 74880) then "xsux"
		else if ($cp > 73727 and $cp < 74752) then "xsux"
		else if ($cp > 73663 and $cp < 73728) then "taml"
		else if ($cp > 73471 and $cp < 73568) then "kawi"
		else if ($cp > 73439 and $cp < 73472) then "maka"
		else if ($cp > 73199 and $cp < 73216) then "beng"
		else if ($cp > 73135 and $cp < 73200) then "tols"
		else if ($cp > 73055 and $cp < 73136) then "gong"
		else if ($cp > 72959 and $cp < 73056) then "gonm"
		else if ($cp > 72815 and $cp < 72896) then "marc"
		else if ($cp > 72703 and $cp < 72816) then "bhks"
		else if ($cp > 72639 and $cp < 72704) then "sunu"
		else if ($cp > 72543 and $cp < 72576) then "shrd"
		else if ($cp > 72447 and $cp < 72544) then "deva"
		else if ($cp > 72383 and $cp < 72448) then "pauc"
		else if ($cp > 72367 and $cp < 72384) then "cans"
		else if ($cp > 72271 and $cp < 72368) then "soyo"
		else if ($cp > 72095 and $cp < 72192) then "nand"
		else if ($cp > 71935 and $cp < 72032) then "diak"
		else if ($cp > 71839 and $cp < 71936) then "wara"
		else if ($cp > 71679 and $cp < 71760) then "dogr"
		else if ($cp > 71423 and $cp < 71504) then "ahom"
		else if ($cp > 71375 and $cp < 71424) then "mymr"
		else if ($cp > 71295 and $cp < 71376) then "takr"
		else if ($cp > 71263 and $cp < 71296) then "mong"
		else if ($cp > 71167 and $cp < 71264) then "modi"
		else if ($cp > 71039 and $cp < 71168) then "sidd"
		else if ($cp > 70783 and $cp < 70880) then "tirh"
		else if ($cp > 70655 and $cp < 70784) then "newa"
		else if ($cp > 70527 and $cp < 70656) then "tutg"
		else if ($cp > 70399 and $cp < 70528) then "gran"
		else if ($cp > 70319 and $cp < 70400) then "sind"
		else if ($cp > 70271 and $cp < 70320) then "mult"
		else if ($cp > 70143 and $cp < 70224) then "khoj"
		else if ($cp > 70111 and $cp < 70144) then "sinh"
		else if ($cp > 70015 and $cp < 70112) then "shrd"
		else if ($cp > 69967 and $cp < 70016) then "mahj"
		else if ($cp > 69887 and $cp < 69968) then "cakm"
		else if ($cp > 69839 and $cp < 69888) then "sora"
		else if ($cp > 69759 and $cp < 69840) then "kthi"
		else if ($cp > 69631 and $cp < 69760) then "brah"
		else if ($cp > 69599 and $cp < 69632) then "elym"
		else if ($cp > 69551 and $cp < 69600) then "chrs"
		else if ($cp > 69487 and $cp < 69552) then "ougr"
		else if ($cp > 69423 and $cp < 69488) then "sogd"
		else if ($cp > 69375 and $cp < 69424) then "sogo"
		else if ($cp > 69311 and $cp < 69376) then "arab"
		else if ($cp > 69247 and $cp < 69312) then "yezi"
		else if ($cp > 69215 and $cp < 69248) then "arab"
		else if ($cp > 68927 and $cp < 69008) then "gara"
		else if ($cp > 68863 and $cp < 68928) then "rohg"
		else if ($cp > 68735 and $cp < 68864) then "hung"
		else if ($cp > 68607 and $cp < 68688) then "orkh"
		else if ($cp > 68479 and $cp < 68528) then "phlp"
		else if ($cp > 68447 and $cp < 68480) then "phli"
		else if ($cp > 68415 and $cp < 68448) then "prti"
		else if ($cp > 68351 and $cp < 68416) then "avst"
		else if ($cp > 68287 and $cp < 68352) then "mani"
		else if ($cp > 68223 and $cp < 68256) then "narb"
		else if ($cp > 68191 and $cp < 68224) then "sarb"
		else if ($cp > 68095 and $cp < 68192) then "khar"
		else if ($cp > 67999 and $cp < 68096) then "merc"
		else if ($cp > 67967 and $cp < 68000) then "mero"
		else if ($cp > 67903 and $cp < 67936) then "sidt"
		else if ($cp > 67871 and $cp < 67904) then "lydi"
		else if ($cp > 67839 and $cp < 67872) then "phnx"
		else if ($cp > 67807 and $cp < 67840) then "hatr"
		else if ($cp > 67711 and $cp < 67760) then "nbat"
		else if ($cp > 67679 and $cp < 67712) then "palm"
		else if ($cp > 67647 and $cp < 67680) then "armi"
		else if ($cp > 67583 and $cp < 67648) then "cprt"
		else if ($cp > 67455 and $cp < 67520) then "latn"
		else if ($cp > 67071 and $cp < 67456) then "lina"
		else if ($cp > 67007 and $cp < 67072) then "todr"
		else if ($cp > 66927 and $cp < 67008) then "vith"
		else if ($cp > 66863 and $cp < 66928) then "aghb"
		else if ($cp > 66815 and $cp < 66864) then "elba"
		else if ($cp > 66735 and $cp < 66816) then "osge"
		else if ($cp > 66687 and $cp < 66736) then "osma"
		else if ($cp > 66639 and $cp < 66688) then "shaw"
		else if ($cp > 66559 and $cp < 66640) then "dsrt"
		else if ($cp > 66463 and $cp < 66528) then "xpeo"
		else if ($cp > 66431 and $cp < 66464) then "ugar"
		else if ($cp > 66383 and $cp < 66432) then "perm"
		else if ($cp > 66351 and $cp < 66384) then "goth"
		else if ($cp > 66303 and $cp < 66352) then "ital"
		else if ($cp > 66207 and $cp < 66272) then "cari"
		else if ($cp > 66175 and $cp < 66208) then "lyci"
		else if ($cp > 65855 and $cp < 65936) then "grek"
		else if ($cp > 65663 and $cp < 65792) then "linb"
		else if ($cp > 65535 and $cp < 65664) then "linb"
		else if ($cp > 65135 and $cp < 65280) then "arab"
		else if ($cp > 64335 and $cp < 65024) then "arab"
		else if ($cp > 64255 and $cp < 64336) then "hebr"
		else if ($cp > 63743 and $cp < 64256) then "hani"
		else if ($cp > 55215 and $cp < 55296) then "hang"
		else if ($cp > 44031 and $cp < 55216) then "hang"
		else if ($cp > 43967 and $cp < 44032) then "mtei"
		else if ($cp > 43887 and $cp < 43968) then "cher"
		else if ($cp > 43823 and $cp < 43888) then "latn"
		else if ($cp > 43775 and $cp < 43824) then "ethi"
		else if ($cp > 43743 and $cp < 43776) then "mtei"
		else if ($cp > 43647 and $cp < 43744) then "tavt"
		else if ($cp > 43615 and $cp < 43648) then "mymr"
		else if ($cp > 43519 and $cp < 43616) then "cham"
		else if ($cp > 43487 and $cp < 43520) then "mymr"
		else if ($cp > 43391 and $cp < 43488) then "java"
		else if ($cp > 43359 and $cp < 43392) then "hang"
		else if ($cp > 43311 and $cp < 43360) then "rjng"
		else if ($cp > 43263 and $cp < 43312) then "kali"
		else if ($cp > 43231 and $cp < 43264) then "deva"
		else if ($cp > 43135 and $cp < 43232) then "saur"
		else if ($cp > 43071 and $cp < 43136) then "phag"
		else if ($cp > 43007 and $cp < 43056) then "sylo"
		else if ($cp > 42783 and $cp < 43008) then "latn"
		else if ($cp > 42655 and $cp < 42752) then "bamu"
		else if ($cp > 42559 and $cp < 42656) then "cyrl"
		else if ($cp > 42239 and $cp < 42560) then "vaii"
		else if ($cp > 42191 and $cp < 42240) then "lisu"
		else if ($cp > 42127 and $cp < 42192) then "yiii"
		else if ($cp > 40959 and $cp < 42128) then "yiii"
		else if ($cp > 19967 and $cp < 40960) then "hani"
		else if ($cp > 13311 and $cp < 19904) then "hani"
		else if ($cp > 12783 and $cp < 12800) then "kana"
		else if ($cp > 12735 and $cp < 12784) then "hani"
		else if ($cp > 12703 and $cp < 12736) then "bopo"
		else if ($cp > 12687 and $cp < 12704) then "hani"
		else if ($cp > 12591 and $cp < 12688) then "hang"
		else if ($cp > 12543 and $cp < 12592) then "bopo"
		else if ($cp > 12447 and $cp < 12544) then "kana"
		else if ($cp > 12351 and $cp < 12448) then "hira"
		else if ($cp > 12287 and $cp < 12352) then "hani"
		else if ($cp > 12031 and $cp < 12256) then "hani"
		else if ($cp > 11903 and $cp < 12032) then "hani"
		else if ($cp > 11743 and $cp < 11776) then "cyrl"
		else if ($cp > 11647 and $cp < 11744) then "ethi"
		else if ($cp > 11567 and $cp < 11648) then "tfng"
		else if ($cp > 11519 and $cp < 11568) then "geor"
		else if ($cp > 11391 and $cp < 11520) then "copt"
		else if ($cp > 11359 and $cp < 11392) then "latn"
		else if ($cp > 11263 and $cp < 11360) then "glag"
		else if ($cp > 10239 and $cp < 10496) then "brai"
		else if ($cp > 8527 and $cp < 8592) then "latn"
		else if ($cp > 7935 and $cp < 8192) then "grek"
		else if ($cp > 7679 and $cp < 7936) then "latn"
		else if ($cp > 7551 and $cp < 7616) then "latn"
		else if ($cp > 7423 and $cp < 7552) then "latn"
		else if ($cp > 7359 and $cp < 7376) then "sund"
		else if ($cp > 7311 and $cp < 7360) then "geor"
		else if ($cp > 7295 and $cp < 7312) then "cyrl"
		else if ($cp > 7247 and $cp < 7296) then "olck"
		else if ($cp > 7167 and $cp < 7248) then "lepc"
		else if ($cp > 7103 and $cp < 7168) then "batk"
		else if ($cp > 7039 and $cp < 7104) then "sund"
		else if ($cp > 6911 and $cp < 7040) then "bali"
		else if ($cp > 6687 and $cp < 6832) then "lana"
		else if ($cp > 6655 and $cp < 6688) then "bugi"
		else if ($cp > 6623 and $cp < 6656) then "khmr"
		else if ($cp > 6527 and $cp < 6624) then "talu"
		else if ($cp > 6479 and $cp < 6528) then "tale"
		else if ($cp > 6399 and $cp < 6480) then "limb"
		else if ($cp > 6319 and $cp < 6400) then "cans"
		else if ($cp > 6143 and $cp < 6320) then "mong"
		else if ($cp > 6015 and $cp < 6144) then "khmr"
		else if ($cp > 5983 and $cp < 6016) then "tagb"
		else if ($cp > 5951 and $cp < 5984) then "buhd"
		else if ($cp > 5919 and $cp < 5952) then "hano"
		else if ($cp > 5887 and $cp < 5920) then "tglg"
		else if ($cp > 5791 and $cp < 5888) then "runr"
		else if ($cp > 5759 and $cp < 5792) then "ogam"
		else if ($cp > 5119 and $cp < 5760) then "cans"
		else if ($cp > 5023 and $cp < 5120) then "cher"
		else if ($cp > 4991 and $cp < 5024) then "ethi"
		else if ($cp > 4607 and $cp < 4992) then "ethi"
		else if ($cp > 4351 and $cp < 4608) then "hang"
		else if ($cp > 4255 and $cp < 4352) then "geor"
		else if ($cp > 4095 and $cp < 4256) then "mymr"
		else if ($cp > 3839 and $cp < 4096) then "tibt"
		else if ($cp > 3711 and $cp < 3840) then "laoo"
		else if ($cp > 3583 and $cp < 3712) then "thai"
		else if ($cp > 3455 and $cp < 3584) then "sinh"
		else if ($cp > 3327 and $cp < 3456) then "mlym"
		else if ($cp > 3199 and $cp < 3328) then "knda"
		else if ($cp > 3071 and $cp < 3200) then "telu"
		else if ($cp > 2943 and $cp < 3072) then "taml"
		else if ($cp > 2815 and $cp < 2944) then "orya"
		else if ($cp > 2687 and $cp < 2816) then "gujr"
		else if ($cp > 2559 and $cp < 2688) then "guru"
		else if ($cp > 2431 and $cp < 2560) then "beng"
		else if ($cp > 2303 and $cp < 2432) then "deva"
		else if ($cp > 2207 and $cp < 2304) then "arab"
		else if ($cp > 2159 and $cp < 2208) then "arab"
		else if ($cp > 2143 and $cp < 2160) then "syrc"
		else if ($cp > 2111 and $cp < 2144) then "mand"
		else if ($cp > 2047 and $cp < 2112) then "samr"
		else if ($cp > 1983 and $cp < 2048) then "nkoo"
		else if ($cp > 1919 and $cp < 1984) then "thaa"
		else if ($cp > 1871 and $cp < 1920) then "arab"
		else if ($cp > 1791 and $cp < 1872) then "syrc"
		else if ($cp > 1535 and $cp < 1792) then "arab"
		else if ($cp > 1423 and $cp < 1536) then "hebr"
		else if ($cp > 1327 and $cp < 1424) then "armn"
		else if ($cp > 1279 and $cp < 1328) then "cyrl"
		else if ($cp > 1023 and $cp < 1280) then "cyrl"
		else if ($cp > 879 and $cp < 1024) then "grek"
        else if ($cp > 64 and $cp < 687) then "latn"
        else ()
};


(:~
:
:   This function is basically used to try to determine Simplified Han from
:   traditional Han since those are one of the few scripts that have a 
:   "parent" script (hani), but it is written abstractly to accommodate 
:   future uses as the concept of a parent/child script is not exclusive to
:   Hani.  (I think 'jamo' is a subset of Hangul.)
:
:    @param $scblock as element(sc:sc)
:    @param $string-codepoints as sequence of code points
:
:   @return element(sc:script_weights)
:)
declare function bcp47helpers:get-script-weights($scblock, $string-codepoints) as element(sc:script_weights)
{
    <script_weights xmlns="info:lc/unicode/scriptcodes">
    {
        for $s in $scblock/sc:narrowers/sc:n
        let $points := 
            for $cp in $s/sc:cp
            let $cpvalue := xs:integer($cp/@value)
            where $string-codepoints = $cpvalue
            return
                for $scp in $string-codepoints
                where $scp eq $cpvalue
                return xs:integer($cp/@offset)
        let $score := fn:sum($points)
        return
            element sc:script {
                attribute scode {xs:string($s/@ncode)},
                attribute score { $score }
            }
    }
    </script_weights>    
};

(:~
:   Normalize a bcp47 for LC purposes.  This means a script code must
:   be present.  A different normalization routine is used for publication.

        if contains "(bcp47)" (i.e. with both parentheses)
            Since there is no subfield specific code, assume it applies to entire field.
            normalize to bcp47-lc
                Map language only codes to bcp47-lc
                    Add inferred script component: ko becomes ko-kore
                    Leave transliterated entries alone: ko-latn-t-ko-m0-alalc remains as is (Korean in latin script transformed from ko in korean script; we leave these alone because we only care about the first bcp47 code - ko-latn)
                    If no script component, test for script component
                        if "zh" becomes "zh-hani"
                        "sr" should become sr-latn or sr-cyrl
            xml:lang = bcp47 code; $7 passes through
        else if contains (bcp47/)
            Iterate over subfield-specific codes
            Normalize to bcp47-lc
                Map language only codes to bcp47-lc
                    Add inferred script component: ko becomes ko-kore
                    Leave transliterated entries alone: ko-latn-t-ko-m0-alalc remains as is (Korean in latin script transformed from ko in korean script; we leave these alone because we only care about the first bcp47 code - ko-latn)
                    If no script component, test for script component
                        if "zh" becomes "zh-hani"
                        "sr" should become sr-latn or sr-cyrl
            bcp47 = Identify predominent non-latin language/script
                xml:lang = bcp47 code; general bcp47 code added as $7
            
        else
            Handle as is done today
                Determine script
                xmllang = bcp47 code; add $7
:
:   @param $df as element(marcxml:datafield) to be analyzed
:   @param $label as xs:string is the label to be tested
:   @param $default-lang as xs:string
:
:   @return xs:string
:)
declare function bcp47helpers:lc-normalized-sf(
    $df as element(marcxml:datafield), 
    $default-lang as xs:string
) as element(marcxml:subfield)+ {
    
    (
        let $bcp47sfs := 
            for $sf7 in $df/marcxml:subfield[@code eq '7' and fn:contains(., '(bcp47/dpsf')]
            let $origbcp47 := fn:substring-after($sf7, ")")
            let $sfcode := fn:substring-before(fn:substring-after($sf7, '(bcp47/dpsf'), ')')
            let $l := xs:string($df/marcxml:subfield[@code = $sfcode][1])
            let $bcp47code := bcp47helpers:normalize-bcp47-lc($origbcp47, $l)
            return 
                element marcxml:subfield {
                    attribute code {"7"},
                    fn:concat("(bcp47/dpsf", $sfcode, ')', $bcp47code)
                }
        return
            (
                $bcp47sfs,
                if ( fn:count($bcp47sfs) > 0 and fn:not(fn:exists($df/marcxml:subfield[@code eq '7' and fn:contains(., '(bcp47)')])) ) then
                    let $bcp47sf := ( $bcp47sfs[fn:not(fn:contains(., '-latn'))], $bcp47sfs[fn:contains(., '-latn')] )[1]
                    let $bcp47 := fn:substring-after($bcp47sf, ')')
                    return
                        element marcxml:subfield {
                            attribute code {"7"},
                            fn:concat("(bcp47)", $bcp47)
                        }
                else
                    ()
            )
            
        ,
        
        for $sf7 in $df/marcxml:subfield[@code eq '7' and fn:contains(., '(bcp47)')]
        let $origbcp47 := fn:replace($sf7, "\(bcp47\)", "")
        let $label := fn:string-join($df/marcxml:subfield[fn:not(fn:matches(@code, "[wivxyz01468]"))] , '')
        let $bcp47 := bcp47helpers:normalize-bcp47-lc($origbcp47, $label)
        return
            element marcxml:subfield {
                attribute code {"7"},
                fn:concat("(bcp47)", $bcp47)
            }
        ,
        
        if ( fn:not(fn:exists($df/marcxml:subfield[@code eq '7' and fn:contains(., '(bcp47')])) ) then
            let $label := fn:string-join($df/marcxml:subfield[fn:not(fn:matches(@code, "[wivxyz01346789]"))] , '')
            let $script := bcp47helpers:get-script($label)
            let $lang := 
                if ( $script eq "hang" or $script eq "kore" ) then
                    "ko"
                else if ( $script eq "kana" or $script eq "jpan" ) then
                    "ja"
                else if ( $script eq "thai" ) then
                    "th"
                else if ( $script eq "laoo" ) then
                    "lo"
                else
                    $default-lang
            return
                element marcxml:subfield {
                    attribute code {"7"},
                    fn:concat("(bcp47)", fn:concat($lang, "-", $script))
                }
        else
            ()
    )
    
};

(:~
:   Normalize a bcp47 for LC purposes.  This means a script code must
:   be present.  A different normalization routine is used for publication.
:
:   @param $origbcp47 as xs:string
:
:   @return xs:string
:)
declare function bcp47helpers:normalize-bcp47-lc($origcode as xs:string, $label as xs:string) as xs:string {
    let $origbcp47 := fn:normalize-space(fn:lower-case($origcode))
    return
        if ( fn:contains($origbcp47, '-t-') ) then
            (: 
                -t- suggests this is a transformed string, which 
                means that the string will be in Latin. We do not 
                care abotu these presently.
            :)
            $origbcp47
        else if ( fn:matches($origbcp47, "^([a-z]{2}\-[a-z]{4})") ) then
            (: 
                If this matches, this bcp47 already contains a script component.
                Language component is two characters.
                Leave it for now even if it is "ko-kore"
            :)
            $origbcp47
        else if ( fn:matches($origbcp47, "^([a-z]{3}\-[a-z]{4})") ) then
            (: 
                If this matches, this bcp47 already contains a script component.
                But the language is three characters.  Might check if it 
                should be two.  But leave for now.
            :)
            let $codeparts := fn:tokenize($origbcp47, '-')
            return
                if ($codeparts[1] eq "und") then
                    $origbcp47
                else if ($codeparts[1] eq "zxx") then
                    fn:concat( 
                            "und",
                            "-",
                            $codeparts[2]
                        )
                else
                    if ( fn:exists($constants-languages:iso6392-to-iso6391/map:entry[@key eq $codeparts[1]]) ) then
                        fn:concat( 
                            xs:string($constants-languages:iso6392-to-iso6391/map:entry[@key eq $codeparts[1]]/map:value),
                            "-",
                            $codeparts[2]
                        )
                    else
                        $origbcp47    
        else
            (:
                No script component found.  Need to check if the 
                language code allows for inference and, if not, 
                see if we can determine the script.
            :)
            let $langpart :=
                if ( fn:contains($origbcp47, '-') ) then
                    fn:substring-before($origbcp47, '-')
                else
                    $origbcp47
            let $langpart :=
                if ( fn:string-length($langpart) eq 2 ) then
                    $langpart
                else if ( fn:string-length($langpart) eq 3 ) then
                    if ( fn:exists($constants-languages:iso6392-to-iso6391/map:entry[@key eq $langpart]) ) then
                        xs:string($constants-languages:iso6392-to-iso6391/map:entry[@key eq $langpart]/map:value)
                    else
                        $langpart
                else
                    fn:error()
            let $script := 
                if ($langpart eq "ko") then
                    (: Treat Korean a little differently. If ko let's see if we can detect whether all Hangul or a mix. :)
                    bcp47helpers:get-script($label)
                else if ( fn:exists($constants-languages:SUPPRESS-SCRIPTS/map:entry[@key eq $langpart]) ) then
                    xs:string($constants-languages:SUPPRESS-SCRIPTS/map:entry[@key eq $langpart]/map:value)
                else
                    bcp47helpers:get-script($label)
            return fn:concat($langpart, "-", $script)

};


(:~
:   Normalize a bcp47 for LC purposes.  This means a script code must
:   be present.  A different normalization routine is used for publication.
:
:   @param $origbcp47 as xs:string
:
:   @return xs:string
:)
declare function bcp47helpers:normalize-bcp47-spec($origcode as xs:string, $label as xs:string) as xs:string {
    let $origbcp47 := fn:normalize-space(fn:lower-case($origcode))
    return
        if ( fn:contains($origbcp47, '-t-') ) then
            (: 
                -t- suggests this is a transformed string, which 
                means that the string will be in Latin. We do not 
                care abotu these presently.
            :)
            $origbcp47
        else if ( fn:matches($origbcp47, "^([a-z]{2}\-[a-z]{4})$") or fn:matches($origbcp47, "^([a-z]{3}\-[a-z]{4})$") ) then
            (: 
                We have a language component and script component.
                Need to determine if either need amending and then produce a 
                new code.
            :)
            let $parts := fn:tokenize($origbcp47, '-')
            let $langpart := $parts[1]
            let $scriptpart := $parts[2]

            let $langpart :=
                if ( fn:string-length($langpart) eq 2 ) then
                    $langpart
                else if ( fn:string-length($langpart) eq 3 ) then
                    if ( fn:exists($constants-languages:iso6392-to-iso6391/map:entry[@key eq $langpart]) ) then
                        xs:string($constants-languages:iso6392-to-iso6391/map:entry[@key eq $langpart]/map:value)
                    else
                        $langpart
                else
                    fn:error()
            let $script := 
                if ( $constants-languages:SUPPRESS-SCRIPTS/map:entry[@key eq $langpart]/map:value = $scriptpart ) then
                    ""
                else
                    $scriptpart
            return 
                if ($script ne "") then
                    fn:concat($langpart, "-", $script)
                else
                    $langpart
         else
            $origbcp47

};
