xquery version "1.0";

(:
:   Module Name: Shared Functions
:
:   Module Version: 1.0
:
:   Date: 2011 Jan 04
:
:   Copyright: Public Domain
:
:   Proprietary XQuery Extensions Used: none
:
:   Xquery Specification: January 2007
:
:   Module Overview:    Shared Functions
:
:)
   
(:~
:   Shared Functions
:
:   @author Kevin Ford (kefo@loc.gov)
:   @since April 18, 2011
:   @version 1.0
:)

module namespace shared = 'info:lc/id-modules/shared#';

declare namespace marcxml       = "http://www.loc.gov/MARC21/slim";
declare namespace bflc   		= "http://id.loc.gov/ontologies/bflc/";

(:~
:   This function converts a YYYYMMDD or YYYYMM or YYYY date to 
:   an EDTF date if possible.  It returns the newly formatted date if 
:   successful or an empty string otherwise.
:
:   @param  $d      as xs:string is the date to convert
:   @return xs:boolean
:)
declare function shared:convert-YYYYMMDD-to-EDTF($d as xs:string) as xs:string
{
  if (fn:matches($d, "^[0-9]{8}$")) then
    let $newD := fn:concat( fn:substring($d, 1, 4), '-', fn:substring($d, 5, 2), '-', fn:substring($d, 7, 2) )
    return
      if ( shared:valid-edtf-date($newD) ) then
        $newD
      else
        ""

  else if (fn:matches($d, "^[0-9]{6}$")) then
    let $newD := fn:concat( fn:substring($d, 1, 4), '-', fn:substring($d, 5, 2) )
    return
      if ( shared:valid-edtf-date($newD) ) then
        $newD
      else
        ""

  else if (fn:matches($d, "^[0-9]{4}$")) then
    $d
  
  else
    ""
};


(:~
:   This function takes a BFLC marcKey property and converts it to marcxml:datafield element.
:
:   @param  $marcKey         as string
:   @return marcxml:datafield
:)
declare function shared:generate-datafield-from-marcKey($marcKey as xs:string) as element(marcxml:datafield)
{
  let $field := fn:substring($marcKey, 1, 3)
  let $ind1 := fn:substring($marcKey, 4, 1)
  let $ind2 := fn:substring($marcKey, 5, 1)
  let $subfields := fn:tokenize(fn:substring($marcKey, 7), "\$")
  return
    element marcxml:datafield {
      attribute tag {$field},
      attribute ind1 {$ind1},
      attribute ind2 {$ind2},
      for $sf in $subfields
      return
        element marcxml:subfield {
          attribute code { fn:substring($sf, 1, 1) },
          fn:substring($sf, 2)
        }
    }
};

(:~
:   This function creates a BFLC marcKey property.
:
:   @param  $df         marcxml datafield element
:   @return specially formatted marc key string
:)
declare function shared:generate-marcKey($df as element(marcxml:datafield)) as element(bflc:marcKey) {
    let $f := xs:string($df/@tag)
    let $ind1 := xs:string($df/@ind1)
    let $ind2 := xs:string($df/@ind2)
    let $bcp47 := fn:replace( xs:string($df/marcxml:subfield[@code eq '7' and fn:contains(., '(bcp47)')][1]), '\(bcp47\)', '' )
    let $subfields :=
        for $sf in $df/marcxml:subfield
        return fn:concat('$', xs:string($sf/@code), xs:string($sf))
    return 
        element bflc:marcKey { 
            if ($bcp47 ne "") then
                attribute xml:lang {$bcp47}
            else
                (),
            fn:concat($f, $ind1, $ind2, fn:string-join($subfields, '')) 
        }
};

(:~
:   This function validate EDTF dates, returning true if good
:   and false if not.
:   It will check EDTF Level 0 and Level 1.  Not Level 2
:   https://www.loc.gov/standards/datetime/
:
:   @param  $d      as xs:string is the date to validate
:   @return xs:boolean
:)
declare function shared:valid-edtf-date($d as xs:string) as xs:boolean
{
  (: 1985, 1985%, -1985, etc. :)
  if (fn:matches($d, "^(-)*[0-9X]{4}([~%?])*$")) then
    fn:true()
  
  (: 1985-01, 1985-02%, -1985-04, 1985-21, etc. :)
  else if (fn:matches($d, "^(-)*[0-9]{4}-[0-9X]{2}([~%?])*$")) then
    if (fn:ends-with( fn:replace($d, "[~%?]", ""), 'X')) then
      fn:true()
    else
      let $month-or-season := fn:tokenize($d, '-')[fn:last()]
      let $month-or-season := xs:integer(fn:replace($month-or-season, "[~%?]", ""))
      return
        if ( $month-or-season > 0 and $month-or-season < 13 ) then
          fn:true()
        else if ( $month-or-season eq 21 or $month-or-season eq 22 or $month-or-season eq 23 or $month-or-season eq 24) then
          fn:true()
        else
          fn:false()
  
  (: 1985-01-02, 1985-02-03%, -1985-04-05, etc. :)
  else if (fn:matches($d, "^(-)*[0-9]{4}-[0-9X]{2}-[0-9X]{2}([~%?])*$")) then
    if (fn:ends-with( fn:replace($d, "[~%?]", ""), 'X')) then
      fn:true()
    else
      let $date := fn:replace($d, "^-", "")
      let $date := fn:replace($date, "[~%?]", "")
      return $date castable as xs:date
  
  (: Y170000002 or Y-170000002 :)
  else if (fn:matches($d, "^Y(-)*[0-9]{5,}([~%?])*$")) then 
    fn:true()

  else if ($d castable as xs:date) then
    (: If true, we need do nothing more. :)
    fn:true()

  else if ( fn:matches($d, "[a-zA-WZ!@#$\^\*\(\)_\[\]\{\}:;<>,]") ) then
    (: Any characters other than Y, X, ~, ?, -, /, ., and % not allowed. :)
    fn:false()
  
  else if ( fn:contains($d, '/') ) then
    let $dates := fn:tokenize($d, '/')
    let $validD1 := 
      if ($dates[1] eq "" or $dates[1] eq "..") then
        fn:true()
      else
        shared:valid-edtf-date($dates[1])
    let $validD2 := 
      if ($dates[2] eq "" or $dates[2] eq "..") then
        fn:true()
      else
        shared:valid-edtf-date($dates[2])
    return $validD1 and $validD2
    
  else
    fn:false()
};

(:~
:   This function rewrites HTTP URIs in order to determine
:   the database uri fromthe HTTP uri.
:
:   @param  $uri      as xs:string is the URI
:   @return link as string
:)
declare function shared:httpsuri-to-httpuri-for-id($uri as xs:string)
    as xs:string
{
    if ( fn:starts-with($uri, "https://id.loc.gov") ) then
        fn:concat( "http:", fn:substring-after($uri, ":") )
    else
        $uri
};

(:~
:   This function validate URIs 
:   Regex was adapted from: https://stackoverflow.com/a/30910/10580173
:
:   @param  $uri      as xs:string is the URI
:   @return xs:boolean
:)
declare function shared:validate-uri($uri as xs:string)
    as xs:boolean
{
    let $basicmatch := "a-z0-9\-._~!$&amp;'\(\)\*+,;="
    let $hexmatch := "%[0-9A-F]{2}"
    let $regex := fn:concat(
            "^([a-z0-9+\.-]+):",
            "(//((([", $basicmatch, ":]|", $hexmatch, ")*)@)?(([", $basicmatch, "]|", $hexmatch, ")*)(:(\d*))?(/([", $basicmatch, ":@/]|", $hexmatch, ")*)?|(/?([", $basicmatch, ":@]|", $hexmatch, ")+([", $basicmatch, ":@/]|", $hexmatch, ")*)?)",
            "(\?(([", $basicmatch, ":/?@]|", $hexmatch, ")*))?",
            "(#(([", $basicmatch, ":/?@]|", $hexmatch, ")*))?$"    
    )
    return fn:matches($uri, $regex, "i")
};
