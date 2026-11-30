xquery version "1.0";

module namespace constants-languages = "info:lc/id-modules/constants-languages#"; 

declare namespace map   = "http://marklogic.com/xdmp/map";

declare variable $constants-languages:iso6392-to-iso6391 as element(map:map) :=
<map:map xmlns:map="http://marklogic.com/xdmp/map" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xs="http://www.w3.org/2001/XMLSchema">
  <map:entry key="aar">
    <map:value xsi:type="xs:string">aa</map:value>
  </map:entry>
  <map:entry key="abk">
    <map:value xsi:type="xs:string">ab</map:value>
  </map:entry>
  <map:entry key="afr">
    <map:value xsi:type="xs:string">af</map:value>
  </map:entry>
  <map:entry key="aka">
    <map:value xsi:type="xs:string">ak</map:value>
  </map:entry>
  <map:entry key="sqi">
    <map:value xsi:type="xs:string">sq</map:value>
  </map:entry>
  <map:entry key="alb">
    <map:value xsi:type="xs:string">sq</map:value>
  </map:entry>
  <map:entry key="amh">
    <map:value xsi:type="xs:string">am</map:value>
  </map:entry>
  <map:entry key="ara">
    <map:value xsi:type="xs:string">ar</map:value>
  </map:entry>
  <map:entry key="arg">
    <map:value xsi:type="xs:string">an</map:value>
  </map:entry>
  <map:entry key="hye">
    <map:value xsi:type="xs:string">hy</map:value>
  </map:entry>
  <map:entry key="arm">
    <map:value xsi:type="xs:string">hy</map:value>
  </map:entry>
  <map:entry key="asm">
    <map:value xsi:type="xs:string">as</map:value>
  </map:entry>
  <map:entry key="ava">
    <map:value xsi:type="xs:string">av</map:value>
  </map:entry>
  <map:entry key="ave">
    <map:value xsi:type="xs:string">ae</map:value>
  </map:entry>
  <map:entry key="aym">
    <map:value xsi:type="xs:string">ay</map:value>
  </map:entry>
  <map:entry key="aze">
    <map:value xsi:type="xs:string">az</map:value>
  </map:entry>
  <map:entry key="bak">
    <map:value xsi:type="xs:string">ba</map:value>
  </map:entry>
  <map:entry key="bam">
    <map:value xsi:type="xs:string">bm</map:value>
  </map:entry>
  <map:entry key="eus">
    <map:value xsi:type="xs:string">eu</map:value>
  </map:entry>
  <map:entry key="baq">
    <map:value xsi:type="xs:string">eu</map:value>
  </map:entry>
  <map:entry key="bel">
    <map:value xsi:type="xs:string">be</map:value>
  </map:entry>
  <map:entry key="ben">
    <map:value xsi:type="xs:string">bn</map:value>
  </map:entry>
  <map:entry key="bih">
    <map:value xsi:type="xs:string">bh</map:value>
  </map:entry>
  <map:entry key="bis">
    <map:value xsi:type="xs:string">bi</map:value>
  </map:entry>
  <map:entry key="bod">
    <map:value xsi:type="xs:string">bo</map:value>
  </map:entry>
  <map:entry key="tib">
    <map:value xsi:type="xs:string">bo</map:value>
  </map:entry>
  <map:entry key="bos">
    <map:value xsi:type="xs:string">bs</map:value>
  </map:entry>
  <map:entry key="bre">
    <map:value xsi:type="xs:string">br</map:value>
  </map:entry>
  <map:entry key="bul">
    <map:value xsi:type="xs:string">bg</map:value>
  </map:entry>
  <map:entry key="mya">
    <map:value xsi:type="xs:string">my</map:value>
  </map:entry>
  <map:entry key="bur">
    <map:value xsi:type="xs:string">my</map:value>
  </map:entry>
  <map:entry key="cat">
    <map:value xsi:type="xs:string">ca</map:value>
  </map:entry>
  <map:entry key="ces">
    <map:value xsi:type="xs:string">cs</map:value>
  </map:entry>
  <map:entry key="cze">
    <map:value xsi:type="xs:string">cs</map:value>
  </map:entry>
  <map:entry key="cha">
    <map:value xsi:type="xs:string">ch</map:value>
  </map:entry>
  <map:entry key="che">
    <map:value xsi:type="xs:string">ce</map:value>
  </map:entry>
  <map:entry key="zho">
    <map:value xsi:type="xs:string">zh</map:value>
  </map:entry>
  <map:entry key="chi">
    <map:value xsi:type="xs:string">zh</map:value>
  </map:entry>
  <map:entry key="chu">
    <map:value xsi:type="xs:string">cu</map:value>
  </map:entry>
  <map:entry key="chv">
    <map:value xsi:type="xs:string">cv</map:value>
  </map:entry>
  <map:entry key="cor">
    <map:value xsi:type="xs:string">kw</map:value>
  </map:entry>
  <map:entry key="cos">
    <map:value xsi:type="xs:string">co</map:value>
  </map:entry>
  <map:entry key="cre">
    <map:value xsi:type="xs:string">cr</map:value>
  </map:entry>
  <map:entry key="cym">
    <map:value xsi:type="xs:string">cy</map:value>
  </map:entry>
  <map:entry key="wel">
    <map:value xsi:type="xs:string">cy</map:value>
  </map:entry>
  <map:entry key="dan">
    <map:value xsi:type="xs:string">da</map:value>
  </map:entry>
  <map:entry key="ger">
    <map:value xsi:type="xs:string">de</map:value>
  </map:entry>
  <map:entry key="deu">
    <map:value xsi:type="xs:string">de</map:value>
  </map:entry>
  <map:entry key="div">
    <map:value xsi:type="xs:string">dv</map:value>
  </map:entry>
  <map:entry key="nld">
    <map:value xsi:type="xs:string">nl</map:value>
  </map:entry>
  <map:entry key="dut">
    <map:value xsi:type="xs:string">nl</map:value>
  </map:entry>
  <map:entry key="dzo">
    <map:value xsi:type="xs:string">dz</map:value>
  </map:entry>
  <map:entry key="ell">
    <map:value xsi:type="xs:string">el</map:value>
  </map:entry>
  <map:entry key="gre">
    <map:value xsi:type="xs:string">el</map:value>
  </map:entry>
  <map:entry key="eng">
    <map:value xsi:type="xs:string">en</map:value>
  </map:entry>
  <map:entry key="epo">
    <map:value xsi:type="xs:string">eo</map:value>
  </map:entry>
  <map:entry key="est">
    <map:value xsi:type="xs:string">et</map:value>
  </map:entry>
  <map:entry key="ewe">
    <map:value xsi:type="xs:string">ee</map:value>
  </map:entry>
  <map:entry key="fao">
    <map:value xsi:type="xs:string">fo</map:value>
  </map:entry>
  <map:entry key="fas">
    <map:value xsi:type="xs:string">fa</map:value>
  </map:entry>
  <map:entry key="per">
    <map:value xsi:type="xs:string">fa</map:value>
  </map:entry>
  <map:entry key="fij">
    <map:value xsi:type="xs:string">fj</map:value>
  </map:entry>
  <map:entry key="fin">
    <map:value xsi:type="xs:string">fi</map:value>
  </map:entry>
  <map:entry key="fre">
    <map:value xsi:type="xs:string">fr</map:value>
  </map:entry>
  <map:entry key="fra">
    <map:value xsi:type="xs:string">fr</map:value>
  </map:entry>
  <map:entry key="fry">
    <map:value xsi:type="xs:string">fy</map:value>
  </map:entry>
  <map:entry key="ful">
    <map:value xsi:type="xs:string">ff</map:value>
  </map:entry>
  <map:entry key="geo">
    <map:value xsi:type="xs:string">ka</map:value>
  </map:entry>
  <map:entry key="kat">
    <map:value xsi:type="xs:string">ka</map:value>
  </map:entry>
  <map:entry key="gla">
    <map:value xsi:type="xs:string">gd</map:value>
  </map:entry>
  <map:entry key="gle">
    <map:value xsi:type="xs:string">ga</map:value>
  </map:entry>
  <map:entry key="glg">
    <map:value xsi:type="xs:string">gl</map:value>
  </map:entry>
  <map:entry key="glv">
    <map:value xsi:type="xs:string">gv</map:value>
  </map:entry>
  <map:entry key="grn">
    <map:value xsi:type="xs:string">gn</map:value>
  </map:entry>
  <map:entry key="guj">
    <map:value xsi:type="xs:string">gu</map:value>
  </map:entry>
  <map:entry key="hat">
    <map:value xsi:type="xs:string">ht</map:value>
  </map:entry>
  <map:entry key="hau">
    <map:value xsi:type="xs:string">ha</map:value>
  </map:entry>
  <map:entry key="heb">
    <map:value xsi:type="xs:string">he</map:value>
  </map:entry>
  <map:entry key="her">
    <map:value xsi:type="xs:string">hz</map:value>
  </map:entry>
  <map:entry key="hin">
    <map:value xsi:type="xs:string">hi</map:value>
  </map:entry>
  <map:entry key="hmo">
    <map:value xsi:type="xs:string">ho</map:value>
  </map:entry>
  <map:entry key="hrv">
    <map:value xsi:type="xs:string">hr</map:value>
  </map:entry>
  <map:entry key="hun">
    <map:value xsi:type="xs:string">hu</map:value>
  </map:entry>
  <map:entry key="ibo">
    <map:value xsi:type="xs:string">ig</map:value>
  </map:entry>
  <map:entry key="isl">
    <map:value xsi:type="xs:string">is</map:value>
  </map:entry>
  <map:entry key="ice">
    <map:value xsi:type="xs:string">is</map:value>
  </map:entry>
  <map:entry key="ido">
    <map:value xsi:type="xs:string">io</map:value>
  </map:entry>
  <map:entry key="iii">
    <map:value xsi:type="xs:string">ii</map:value>
  </map:entry>
  <map:entry key="iku">
    <map:value xsi:type="xs:string">iu</map:value>
  </map:entry>
  <map:entry key="ile">
    <map:value xsi:type="xs:string">ie</map:value>
  </map:entry>
  <map:entry key="ina">
    <map:value xsi:type="xs:string">ia</map:value>
  </map:entry>
  <map:entry key="ind">
    <map:value xsi:type="xs:string">id</map:value>
  </map:entry>
  <map:entry key="ipk">
    <map:value xsi:type="xs:string">ik</map:value>
  </map:entry>
  <map:entry key="ita">
    <map:value xsi:type="xs:string">it</map:value>
  </map:entry>
  <map:entry key="jav">
    <map:value xsi:type="xs:string">jv</map:value>
  </map:entry>
  <map:entry key="jpn">
    <map:value xsi:type="xs:string">ja</map:value>
  </map:entry>
  <map:entry key="kal">
    <map:value xsi:type="xs:string">kl</map:value>
  </map:entry>
  <map:entry key="kan">
    <map:value xsi:type="xs:string">kn</map:value>
  </map:entry>
  <map:entry key="kas">
    <map:value xsi:type="xs:string">ks</map:value>
  </map:entry>
  <map:entry key="kau">
    <map:value xsi:type="xs:string">kr</map:value>
  </map:entry>
  <map:entry key="kaz">
    <map:value xsi:type="xs:string">kk</map:value>
  </map:entry>
  <map:entry key="khm">
    <map:value xsi:type="xs:string">km</map:value>
  </map:entry>
  <map:entry key="kik">
    <map:value xsi:type="xs:string">ki</map:value>
  </map:entry>
  <map:entry key="kin">
    <map:value xsi:type="xs:string">rw</map:value>
  </map:entry>
  <map:entry key="kir">
    <map:value xsi:type="xs:string">ky</map:value>
  </map:entry>
  <map:entry key="kom">
    <map:value xsi:type="xs:string">kv</map:value>
  </map:entry>
  <map:entry key="kon">
    <map:value xsi:type="xs:string">kg</map:value>
  </map:entry>
  <map:entry key="kor">
    <map:value xsi:type="xs:string">ko</map:value>
  </map:entry>
  <map:entry key="kua">
    <map:value xsi:type="xs:string">kj</map:value>
  </map:entry>
  <map:entry key="kur">
    <map:value xsi:type="xs:string">ku</map:value>
  </map:entry>
  <map:entry key="lao">
    <map:value xsi:type="xs:string">lo</map:value>
  </map:entry>
  <map:entry key="lat">
    <map:value xsi:type="xs:string">la</map:value>
  </map:entry>
  <map:entry key="lav">
    <map:value xsi:type="xs:string">lv</map:value>
  </map:entry>
  <map:entry key="lim">
    <map:value xsi:type="xs:string">li</map:value>
  </map:entry>
  <map:entry key="lin">
    <map:value xsi:type="xs:string">ln</map:value>
  </map:entry>
  <map:entry key="lit">
    <map:value xsi:type="xs:string">lt</map:value>
  </map:entry>
  <map:entry key="ltz">
    <map:value xsi:type="xs:string">lb</map:value>
  </map:entry>
  <map:entry key="lub">
    <map:value xsi:type="xs:string">lu</map:value>
  </map:entry>
  <map:entry key="lug">
    <map:value xsi:type="xs:string">lg</map:value>
  </map:entry>
  <map:entry key="mkd">
    <map:value xsi:type="xs:string">mk</map:value>
  </map:entry>
  <map:entry key="mac">
    <map:value xsi:type="xs:string">mk</map:value>
  </map:entry>
  <map:entry key="mah">
    <map:value xsi:type="xs:string">mh</map:value>
  </map:entry>
  <map:entry key="mal">
    <map:value xsi:type="xs:string">ml</map:value>
  </map:entry>
  <map:entry key="mri">
    <map:value xsi:type="xs:string">mi</map:value>
  </map:entry>
  <map:entry key="mao">
    <map:value xsi:type="xs:string">mi</map:value>
  </map:entry>
  <map:entry key="mar">
    <map:value xsi:type="xs:string">mr</map:value>
  </map:entry>
  <map:entry key="msa">
    <map:value xsi:type="xs:string">ms</map:value>
  </map:entry>
  <map:entry key="may">
    <map:value xsi:type="xs:string">ms</map:value>
  </map:entry>
  <map:entry key="mlg">
    <map:value xsi:type="xs:string">mg</map:value>
  </map:entry>
  <map:entry key="mlt">
    <map:value xsi:type="xs:string">mt</map:value>
  </map:entry>
  <map:entry key="mon">
    <map:value xsi:type="xs:string">mn</map:value>
  </map:entry>
  <map:entry key="nau">
    <map:value xsi:type="xs:string">na</map:value>
  </map:entry>
  <map:entry key="nav">
    <map:value xsi:type="xs:string">nv</map:value>
  </map:entry>
  <map:entry key="nbl">
    <map:value xsi:type="xs:string">nr</map:value>
  </map:entry>
  <map:entry key="nde">
    <map:value xsi:type="xs:string">nd</map:value>
  </map:entry>
  <map:entry key="ndo">
    <map:value xsi:type="xs:string">ng</map:value>
  </map:entry>
  <map:entry key="nep">
    <map:value xsi:type="xs:string">ne</map:value>
  </map:entry>
  <map:entry key="nno">
    <map:value xsi:type="xs:string">nn</map:value>
  </map:entry>
  <map:entry key="nob">
    <map:value xsi:type="xs:string">nb</map:value>
  </map:entry>
  <map:entry key="nor">
    <map:value xsi:type="xs:string">no</map:value>
  </map:entry>
  <map:entry key="nya">
    <map:value xsi:type="xs:string">ny</map:value>
  </map:entry>
  <map:entry key="oci">
    <map:value xsi:type="xs:string">oc</map:value>
  </map:entry>
  <map:entry key="oji">
    <map:value xsi:type="xs:string">oj</map:value>
  </map:entry>
  <map:entry key="ori">
    <map:value xsi:type="xs:string">or</map:value>
  </map:entry>
  <map:entry key="orm">
    <map:value xsi:type="xs:string">om</map:value>
  </map:entry>
  <map:entry key="oss">
    <map:value xsi:type="xs:string">os</map:value>
  </map:entry>
  <map:entry key="pan">
    <map:value xsi:type="xs:string">pa</map:value>
  </map:entry>
  <map:entry key="pli">
    <map:value xsi:type="xs:string">pi</map:value>
  </map:entry>
  <map:entry key="pol">
    <map:value xsi:type="xs:string">pl</map:value>
  </map:entry>
  <map:entry key="por">
    <map:value xsi:type="xs:string">pt</map:value>
  </map:entry>
  <map:entry key="pus">
    <map:value xsi:type="xs:string">ps</map:value>
  </map:entry>
  <map:entry key="que">
    <map:value xsi:type="xs:string">qu</map:value>
  </map:entry>
  <map:entry key="roh">
    <map:value xsi:type="xs:string">rm</map:value>
  </map:entry>
  <map:entry key="ron">
    <map:value xsi:type="xs:string">ro</map:value>
  </map:entry>
  <map:entry key="rum">
    <map:value xsi:type="xs:string">ro</map:value>
  </map:entry>
  <map:entry key="run">
    <map:value xsi:type="xs:string">rn</map:value>
  </map:entry>
  <map:entry key="rus">
    <map:value xsi:type="xs:string">ru</map:value>
  </map:entry>
  <map:entry key="sag">
    <map:value xsi:type="xs:string">sg</map:value>
  </map:entry>
  <map:entry key="san">
    <map:value xsi:type="xs:string">sa</map:value>
  </map:entry>
  <map:entry key="sin">
    <map:value xsi:type="xs:string">si</map:value>
  </map:entry>
  <map:entry key="slk">
    <map:value xsi:type="xs:string">sk</map:value>
  </map:entry>
  <map:entry key="slo">
    <map:value xsi:type="xs:string">sk</map:value>
  </map:entry>
  <map:entry key="slv">
    <map:value xsi:type="xs:string">sl</map:value>
  </map:entry>
  <map:entry key="sme">
    <map:value xsi:type="xs:string">se</map:value>
  </map:entry>
  <map:entry key="smo">
    <map:value xsi:type="xs:string">sm</map:value>
  </map:entry>
  <map:entry key="sna">
    <map:value xsi:type="xs:string">sn</map:value>
  </map:entry>
  <map:entry key="snd">
    <map:value xsi:type="xs:string">sd</map:value>
  </map:entry>
  <map:entry key="som">
    <map:value xsi:type="xs:string">so</map:value>
  </map:entry>
  <map:entry key="sot">
    <map:value xsi:type="xs:string">st</map:value>
  </map:entry>
  <map:entry key="spa">
    <map:value xsi:type="xs:string">es</map:value>
  </map:entry>
  <map:entry key="srd">
    <map:value xsi:type="xs:string">sc</map:value>
  </map:entry>
  <map:entry key="srp">
    <map:value xsi:type="xs:string">sr</map:value>
  </map:entry>
  <map:entry key="ssw">
    <map:value xsi:type="xs:string">ss</map:value>
  </map:entry>
  <map:entry key="sun">
    <map:value xsi:type="xs:string">su</map:value>
  </map:entry>
  <map:entry key="swa">
    <map:value xsi:type="xs:string">sw</map:value>
  </map:entry>
  <map:entry key="swe">
    <map:value xsi:type="xs:string">sv</map:value>
  </map:entry>
  <map:entry key="tah">
    <map:value xsi:type="xs:string">ty</map:value>
  </map:entry>
  <map:entry key="tam">
    <map:value xsi:type="xs:string">ta</map:value>
  </map:entry>
  <map:entry key="tat">
    <map:value xsi:type="xs:string">tt</map:value>
  </map:entry>
  <map:entry key="tel">
    <map:value xsi:type="xs:string">te</map:value>
  </map:entry>
  <map:entry key="tgk">
    <map:value xsi:type="xs:string">tg</map:value>
  </map:entry>
  <map:entry key="tgl">
    <map:value xsi:type="xs:string">tl</map:value>
  </map:entry>
  <map:entry key="tha">
    <map:value xsi:type="xs:string">th</map:value>
  </map:entry>
  <map:entry key="tir">
    <map:value xsi:type="xs:string">ti</map:value>
  </map:entry>
  <map:entry key="ton">
    <map:value xsi:type="xs:string">to</map:value>
  </map:entry>
  <map:entry key="tsn">
    <map:value xsi:type="xs:string">tn</map:value>
  </map:entry>
  <map:entry key="tso">
    <map:value xsi:type="xs:string">ts</map:value>
  </map:entry>
  <map:entry key="tuk">
    <map:value xsi:type="xs:string">tk</map:value>
  </map:entry>
  <map:entry key="tur">
    <map:value xsi:type="xs:string">tr</map:value>
  </map:entry>
  <map:entry key="twi">
    <map:value xsi:type="xs:string">tw</map:value>
  </map:entry>
  <map:entry key="uig">
    <map:value xsi:type="xs:string">ug</map:value>
  </map:entry>
  <map:entry key="ukr">
    <map:value xsi:type="xs:string">uk</map:value>
  </map:entry>
  <map:entry key="urd">
    <map:value xsi:type="xs:string">ur</map:value>
  </map:entry>
  <map:entry key="uzb">
    <map:value xsi:type="xs:string">uz</map:value>
  </map:entry>
  <map:entry key="ven">
    <map:value xsi:type="xs:string">ve</map:value>
  </map:entry>
  <map:entry key="vie">
    <map:value xsi:type="xs:string">vi</map:value>
  </map:entry>
  <map:entry key="vol">
    <map:value xsi:type="xs:string">vo</map:value>
  </map:entry>
  <map:entry key="wln">
    <map:value xsi:type="xs:string">wa</map:value>
  </map:entry>
  <map:entry key="wol">
    <map:value xsi:type="xs:string">wo</map:value>
  </map:entry>
  <map:entry key="xho">
    <map:value xsi:type="xs:string">xh</map:value>
  </map:entry>
  <map:entry key="yid">
    <map:value xsi:type="xs:string">yi</map:value>
  </map:entry>
  <map:entry key="yor">
    <map:value xsi:type="xs:string">yo</map:value>
  </map:entry>
  <map:entry key="zha">
    <map:value xsi:type="xs:string">za</map:value>
  </map:entry>
  <map:entry key="zul">
    <map:value xsi:type="xs:string">zu</map:value>
  </map:entry>
</map:map>;


declare variable $constants-languages:SUPPRESS-SCRIPTS as element(map:map) := 
<map:map xmlns:map="http://marklogic.com/xdmp/map" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xs="http://www.w3.org/2001/XMLSchema">
  <map:entry key="ab">
    <map:value xsi:type="xs:string">cyrl</map:value>
  </map:entry>
  <map:entry key="af">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="am">
    <map:value xsi:type="xs:string">ethi</map:value>
  </map:entry>
  <map:entry key="ar">
    <map:value xsi:type="xs:string">arab</map:value>
  </map:entry>
  <map:entry key="as">
    <map:value xsi:type="xs:string">beng</map:value>
  </map:entry>
  <map:entry key="ay">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="be">
    <map:value xsi:type="xs:string">cyrl</map:value>
  </map:entry>
  <map:entry key="bg">
    <map:value xsi:type="xs:string">cyrl</map:value>
  </map:entry>
  <map:entry key="bn">
    <map:value xsi:type="xs:string">beng</map:value>
  </map:entry>
  <map:entry key="bs">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="ca">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="ch">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="cs">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="cy">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="da">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="de">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="dv">
    <map:value xsi:type="xs:string">thaa</map:value>
  </map:entry>
  <map:entry key="dz">
    <map:value xsi:type="xs:string">tibt</map:value>
  </map:entry>
  <map:entry key="el">
    <map:value xsi:type="xs:string">grek</map:value>
  </map:entry>
  <map:entry key="en">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="eo">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="es">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="et">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="eu">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="fa">
    <map:value xsi:type="xs:string">arab</map:value>
  </map:entry>
  <map:entry key="fi">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="fj">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="fo">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="fr">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="fy">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="ga">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="gl">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="gn">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="gu">
    <map:value xsi:type="xs:string">gujr</map:value>
  </map:entry>
  <map:entry key="gv">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="he">
    <map:value xsi:type="xs:string">hebr</map:value>
  </map:entry>
  <map:entry key="hi">
    <map:value xsi:type="xs:string">deva</map:value>
  </map:entry>
  <map:entry key="hr">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="ht">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="hu">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="hy">
    <map:value xsi:type="xs:string">armn</map:value>
  </map:entry>
  <map:entry key="id">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="in">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="is">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="it">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="iw">
    <map:value xsi:type="xs:string">hebr</map:value>
  </map:entry>
  <map:entry key="ja">
    <map:value xsi:type="xs:string">jpan</map:value>
  </map:entry>
  <map:entry key="ka">
    <map:value xsi:type="xs:string">geor</map:value>
  </map:entry>
  <map:entry key="kk">
    <map:value xsi:type="xs:string">cyrl</map:value>
  </map:entry>
  <map:entry key="kl">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="km">
    <map:value xsi:type="xs:string">khmr</map:value>
  </map:entry>
  <map:entry key="kn">
    <map:value xsi:type="xs:string">knda</map:value>
  </map:entry>
  <map:entry key="ko">
    <map:value xsi:type="xs:string">hang</map:value>
  </map:entry>
  <map:entry key="ko">
    <map:value xsi:type="xs:string">kore</map:value>
  </map:entry>
  <map:entry key="la">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="lb">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="ln">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="lo">
    <map:value xsi:type="xs:string">laoo</map:value>
  </map:entry>
  <map:entry key="lt">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="lv">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="mg">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="mh">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="mk">
    <map:value xsi:type="xs:string">cyrl</map:value>
  </map:entry>
  <map:entry key="ml">
    <map:value xsi:type="xs:string">mlym</map:value>
  </map:entry>
  <map:entry key="mo">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="mr">
    <map:value xsi:type="xs:string">deva</map:value>
  </map:entry>
  <map:entry key="ms">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="mt">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="my">
    <map:value xsi:type="xs:string">mymr</map:value>
  </map:entry>
  <map:entry key="na">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="nb">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="nd">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="ne">
    <map:value xsi:type="xs:string">deva</map:value>
  </map:entry>
  <map:entry key="nl">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="nn">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="no">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="nr">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="ny">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="om">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="or">
    <map:value xsi:type="xs:string">orya</map:value>
  </map:entry>
  <map:entry key="pa">
    <map:value xsi:type="xs:string">guru</map:value>
  </map:entry>
  <map:entry key="pl">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="ps">
    <map:value xsi:type="xs:string">arab</map:value>
  </map:entry>
  <map:entry key="pt">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="qu">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="rm">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="rn">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="ro">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="ru">
    <map:value xsi:type="xs:string">cyrl</map:value>
  </map:entry>
  <map:entry key="rw">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="sg">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="si">
    <map:value xsi:type="xs:string">sinh</map:value>
  </map:entry>
  <map:entry key="sk">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="sl">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="sm">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="so">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="sq">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="ss">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="st">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="sv">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="sw">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="ta">
    <map:value xsi:type="xs:string">taml</map:value>
  </map:entry>
  <map:entry key="te">
    <map:value xsi:type="xs:string">telu</map:value>
  </map:entry>
  <map:entry key="th">
    <map:value xsi:type="xs:string">thai</map:value>
  </map:entry>
  <map:entry key="ti">
    <map:value xsi:type="xs:string">ethi</map:value>
  </map:entry>
  <map:entry key="tl">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="tn">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="to">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="tr">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="ts">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="uk">
    <map:value xsi:type="xs:string">cyrl</map:value>
  </map:entry>
  <map:entry key="ur">
    <map:value xsi:type="xs:string">arab</map:value>
  </map:entry>
  <map:entry key="ve">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="vi">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="xh">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="yi">
    <map:value xsi:type="xs:string">hebr</map:value>
  </map:entry>
  <map:entry key="zu">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="dsb">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="frr">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="frs">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="gsw">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="hsb">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="kok">
    <map:value xsi:type="xs:string">deva</map:value>
  </map:entry>
  <map:entry key="mai">
    <map:value xsi:type="xs:string">deva</map:value>
  </map:entry>
  <map:entry key="men">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="nds">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="niu">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="nso">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="tem">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="tkl">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="tmh">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="tpi">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
  <map:entry key="tvl">
    <map:value xsi:type="xs:string">latn</map:value>
  </map:entry>
</map:map>;

(: 
    The deprecated code is the key; its replacement is the value.  
    If the replacement value is "und" it means that IANA did not provide
    a replacement code. Not sure how to treat those.
:)
declare variable $constants-languages:DEPRECATED-IANACODES as element(map:map) :=
<map:map xmlns:map="http://marklogic.com/xdmp/map" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xs="http://www.w3.org/2001/XMLSchema">
  <map:entry key="in">
    <map:value xsi:type="xs:string">id</map:value>
  </map:entry>
  <map:entry key="iw">
    <map:value xsi:type="xs:string">he</map:value>
  </map:entry>
  <map:entry key="ji">
    <map:value xsi:type="xs:string">yi</map:value>
  </map:entry>
  <map:entry key="jw">
    <map:value xsi:type="xs:string">jv</map:value>
  </map:entry>
  <map:entry key="mo">
    <map:value xsi:type="xs:string">ro</map:value>
  </map:entry>
  <map:entry key="aam">
    <map:value xsi:type="xs:string">aas</map:value>
  </map:entry>
  <map:entry key="adp">
    <map:value xsi:type="xs:string">dz</map:value>
  </map:entry>
  <map:entry key="agp">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="ais">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="ajp">
    <map:value xsi:type="xs:string">apc</map:value>
  </map:entry>
  <map:entry key="ajt">
    <map:value xsi:type="xs:string">aeb</map:value>
  </map:entry>
  <map:entry key="aoh">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="asd">
    <map:value xsi:type="xs:string">snz</map:value>
  </map:entry>
  <map:entry key="aue">
    <map:value xsi:type="xs:string">ktz</map:value>
  </map:entry>
  <map:entry key="ayx">
    <map:value xsi:type="xs:string">nun</map:value>
  </map:entry>
  <map:entry key="ayy">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="baz">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="bbz">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="bgm">
    <map:value xsi:type="xs:string">bcg</map:value>
  </map:entry>
  <map:entry key="bhk">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="bic">
    <map:value xsi:type="xs:string">bir</map:value>
  </map:entry>
  <map:entry key="bij">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="bjd">
    <map:value xsi:type="xs:string">drl</map:value>
  </map:entry>
  <map:entry key="bjq">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="bkb">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="blg">
    <map:value xsi:type="xs:string">iba</map:value>
  </map:entry>
  <map:entry key="bmy">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="bpb">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="btb">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="btl">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="bxx">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="byy">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="cbe">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="cbh">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="cca">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="ccq">
    <map:value xsi:type="xs:string">rki</map:value>
  </map:entry>
  <map:entry key="cdg">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="cjr">
    <map:value xsi:type="xs:string">mom</map:value>
  </map:entry>
  <map:entry key="cka">
    <map:value xsi:type="xs:string">cmr</map:value>
  </map:entry>
  <map:entry key="cmk">
    <map:value xsi:type="xs:string">xch</map:value>
  </map:entry>
  <map:entry key="coy">
    <map:value xsi:type="xs:string">pij</map:value>
  </map:entry>
  <map:entry key="cqu">
    <map:value xsi:type="xs:string">quh</map:value>
  </map:entry>
  <map:entry key="cug">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="cum">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="daf">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="dap">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="dek">
    <map:value xsi:type="xs:string">sqm</map:value>
  </map:entry>
  <map:entry key="dgu">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="dha">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="dit">
    <map:value xsi:type="xs:string">dif</map:value>
  </map:entry>
  <map:entry key="djl">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="dkl">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="drh">
    <map:value xsi:type="xs:string">khk</map:value>
  </map:entry>
  <map:entry key="drr">
    <map:value xsi:type="xs:string">kzk</map:value>
  </map:entry>
  <map:entry key="drw">
    <map:value xsi:type="xs:string">prs</map:value>
  </map:entry>
  <map:entry key="dud">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="duj">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="dwl">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="ekc">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="elp">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="emo">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="gav">
    <map:value xsi:type="xs:string">dev</map:value>
  </map:entry>
  <map:entry key="gbc">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="gfx">
    <map:value xsi:type="xs:string">vaj</map:value>
  </map:entry>
  <map:entry key="ggn">
    <map:value xsi:type="xs:string">gvr</map:value>
  </map:entry>
  <map:entry key="ggo">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="ggr">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="gio">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="gji">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="gli">
    <map:value xsi:type="xs:string">kzk</map:value>
  </map:entry>
  <map:entry key="gti">
    <map:value xsi:type="xs:string">nyc</map:value>
  </map:entry>
  <map:entry key="guv">
    <map:value xsi:type="xs:string">duz</map:value>
  </map:entry>
  <map:entry key="hrr">
    <map:value xsi:type="xs:string">jal</map:value>
  </map:entry>
  <map:entry key="iap">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="ibi">
    <map:value xsi:type="xs:string">opa</map:value>
  </map:entry>
  <map:entry key="ill">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="ilw">
    <map:value xsi:type="xs:string">gal</map:value>
  </map:entry>
  <map:entry key="ime">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="izi">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="jar">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="jeg">
    <map:value xsi:type="xs:string">oyb</map:value>
  </map:entry>
  <map:entry key="kbf">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="kdv">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="kgc">
    <map:value xsi:type="xs:string">tdf</map:value>
  </map:entry>
  <map:entry key="kgd">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="kgh">
    <map:value xsi:type="xs:string">kml</map:value>
  </map:entry>
  <map:entry key="kgm">
    <map:value xsi:type="xs:string">plu</map:value>
  </map:entry>
  <map:entry key="kjf">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="koj">
    <map:value xsi:type="xs:string">kwv</map:value>
  </map:entry>
  <map:entry key="kox">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="kpp">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="krm">
    <map:value xsi:type="xs:string">bmf</map:value>
  </map:entry>
  <map:entry key="ksa">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="ktr">
    <map:value xsi:type="xs:string">dtp</map:value>
  </map:entry>
  <map:entry key="kvs">
    <map:value xsi:type="xs:string">gdj</map:value>
  </map:entry>
  <map:entry key="kwq">
    <map:value xsi:type="xs:string">yam</map:value>
  </map:entry>
  <map:entry key="kxe">
    <map:value xsi:type="xs:string">tvd</map:value>
  </map:entry>
  <map:entry key="kxl">
    <map:value xsi:type="xs:string">kru</map:value>
  </map:entry>
  <map:entry key="kxu">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="kzh">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="kzj">
    <map:value xsi:type="xs:string">dtp</map:value>
  </map:entry>
  <map:entry key="kzt">
    <map:value xsi:type="xs:string">dtp</map:value>
  </map:entry>
  <map:entry key="lak">
    <map:value xsi:type="xs:string">ksp</map:value>
  </map:entry>
  <map:entry key="lba">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="leg">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="lii">
    <map:value xsi:type="xs:string">raq</map:value>
  </map:entry>
  <map:entry key="llo">
    <map:value xsi:type="xs:string">ngt</map:value>
  </map:entry>
  <map:entry key="lmm">
    <map:value xsi:type="xs:string">rmx</map:value>
  </map:entry>
  <map:entry key="lmz">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="lno">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="lsg">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="meg">
    <map:value xsi:type="xs:string">cir</map:value>
  </map:entry>
  <map:entry key="mgx">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="mhh">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="mja">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="mld">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="mnt">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="mof">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="mst">
    <map:value xsi:type="xs:string">mry</map:value>
  </map:entry>
  <map:entry key="mvm">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="mwd">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="mwj">
    <map:value xsi:type="xs:string">vaj</map:value>
  </map:entry>
  <map:entry key="mwx">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="mwy">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="myd">
    <map:value xsi:type="xs:string">aog</map:value>
  </map:entry>
  <map:entry key="myi">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="myq">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="myt">
    <map:value xsi:type="xs:string">mry</map:value>
  </map:entry>
  <map:entry key="nad">
    <map:value xsi:type="xs:string">xny</map:value>
  </map:entry>
  <map:entry key="nbf">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="nbx">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="ncp">
    <map:value xsi:type="xs:string">kdz</map:value>
  </map:entry>
  <map:entry key="ngo">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="nln">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="nlr">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="nns">
    <map:value xsi:type="xs:string">nbr</map:value>
  </map:entry>
  <map:entry key="nnx">
    <map:value xsi:type="xs:string">ngv</map:value>
  </map:entry>
  <map:entry key="nom">
    <map:value xsi:type="xs:string">cbr</map:value>
  </map:entry>
  <map:entry key="noo">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="nte">
    <map:value xsi:type="xs:string">eko</map:value>
  </map:entry>
  <map:entry key="nts">
    <map:value xsi:type="xs:string">pij</map:value>
  </map:entry>
  <map:entry key="nxu">
    <map:value xsi:type="xs:string">bpp</map:value>
  </map:entry>
  <map:entry key="ome">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="oun">
    <map:value xsi:type="xs:string">vaj</map:value>
  </map:entry>
  <map:entry key="pat">
    <map:value xsi:type="xs:string">kxr</map:value>
  </map:entry>
  <map:entry key="pbz">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="pcr">
    <map:value xsi:type="xs:string">adx</map:value>
  </map:entry>
  <map:entry key="pgy">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="pii">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="plj">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="plp">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="pmc">
    <map:value xsi:type="xs:string">huw</map:value>
  </map:entry>
  <map:entry key="pmk">
    <map:value xsi:type="xs:string">crr</map:value>
  </map:entry>
  <map:entry key="pmu">
    <map:value xsi:type="xs:string">phr</map:value>
  </map:entry>
  <map:entry key="pod">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="ppa">
    <map:value xsi:type="xs:string">bfy</map:value>
  </map:entry>
  <map:entry key="ppr">
    <map:value xsi:type="xs:string">lcq</map:value>
  </map:entry>
  <map:entry key="prb">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="prp">
    <map:value xsi:type="xs:string">gu</map:value>
  </map:entry>
  <map:entry key="pry">
    <map:value xsi:type="xs:string">prt</map:value>
  </map:entry>
  <map:entry key="puk">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="puz">
    <map:value xsi:type="xs:string">pub</map:value>
  </map:entry>
  <map:entry key="rie">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="rmr">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="rna">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="rsi">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="sap">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="sca">
    <map:value xsi:type="xs:string">hle</map:value>
  </map:entry>
  <map:entry key="sdm">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="sgl">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="sgo">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="skk">
    <map:value xsi:type="xs:string">oyb</map:value>
  </map:entry>
  <map:entry key="slq">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="smd">
    <map:value xsi:type="xs:string">kmb</map:value>
  </map:entry>
  <map:entry key="snb">
    <map:value xsi:type="xs:string">iba</map:value>
  </map:entry>
  <map:entry key="snh">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="sul">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="sum">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="svr">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="szd">
    <map:value xsi:type="xs:string">umi</map:value>
  </map:entry>
  <map:entry key="tbb">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="tdu">
    <map:value xsi:type="xs:string">dtp</map:value>
  </map:entry>
  <map:entry key="tgg">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="thc">
    <map:value xsi:type="xs:string">tpo</map:value>
  </map:entry>
  <map:entry key="thw">
    <map:value xsi:type="xs:string">ola</map:value>
  </map:entry>
  <map:entry key="thx">
    <map:value xsi:type="xs:string">oyb</map:value>
  </map:entry>
  <map:entry key="tid">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="tie">
    <map:value xsi:type="xs:string">ras</map:value>
  </map:entry>
  <map:entry key="tkk">
    <map:value xsi:type="xs:string">twm</map:value>
  </map:entry>
  <map:entry key="tlw">
    <map:value xsi:type="xs:string">weo</map:value>
  </map:entry>
  <map:entry key="tmk">
    <map:value xsi:type="xs:string">tdg</map:value>
  </map:entry>
  <map:entry key="tmp">
    <map:value xsi:type="xs:string">tyj</map:value>
  </map:entry>
  <map:entry key="tne">
    <map:value xsi:type="xs:string">kak</map:value>
  </map:entry>
  <map:entry key="tnf">
    <map:value xsi:type="xs:string">prs</map:value>
  </map:entry>
  <map:entry key="toe">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="tpw">
    <map:value xsi:type="xs:string">tpn</map:value>
  </map:entry>
  <map:entry key="tsf">
    <map:value xsi:type="xs:string">taj</map:value>
  </map:entry>
  <map:entry key="unp">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="uok">
    <map:value xsi:type="xs:string">ema</map:value>
  </map:entry>
  <map:entry key="uun">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="vki">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="wgw">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="wit">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="wiw">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="wra">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="wrd">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="wya">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="xba">
    <map:value xsi:type="xs:string">cax</map:value>
  </map:entry>
  <map:entry key="xbx">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="xia">
    <map:value xsi:type="xs:string">acn</map:value>
  </map:entry>
  <map:entry key="xip">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="xkh">
    <map:value xsi:type="xs:string">waw</map:value>
  </map:entry>
  <map:entry key="xrq">
    <map:value xsi:type="xs:string">dmw</map:value>
  </map:entry>
  <map:entry key="xss">
    <map:value xsi:type="xs:string">zko</map:value>
  </map:entry>
  <map:entry key="xtz">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="ybd">
    <map:value xsi:type="xs:string">rki</map:value>
  </map:entry>
  <map:entry key="yds">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="yen">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="yiy">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="yma">
    <map:value xsi:type="xs:string">lrr</map:value>
  </map:entry>
  <map:entry key="ymt">
    <map:value xsi:type="xs:string">mtm</map:value>
  </map:entry>
  <map:entry key="ynh">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="yos">
    <map:value xsi:type="xs:string">zom</map:value>
  </map:entry>
  <map:entry key="yri">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
  <map:entry key="yuu">
    <map:value xsi:type="xs:string">yug</map:value>
  </map:entry>
  <map:entry key="zir">
    <map:value xsi:type="xs:string">scv</map:value>
  </map:entry>
  <map:entry key="zkb">
    <map:value xsi:type="xs:string">kjh</map:value>
  </map:entry>
  <map:entry key="zua">
    <map:value xsi:type="xs:string">und</map:value>
  </map:entry>
</map:map>;

