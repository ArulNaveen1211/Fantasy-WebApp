Þ
iD:\L1 core topics\Jenkins and DevOps\FantasyWebAppJenkinsPipeline\FantasyWebAppJenkinsPipeline\Program.cs
var 
builder 
= 
WebApplication 
. 
CreateBuilder *
(* +
args+ /
)/ 0
;0 1
builder 
. 
Services 
. 
AddRazorPages 
( 
)  
;  !
var 
app 
= 	
builder
 
. 
Build 
( 
) 
; 
if		 
(		 
!		 
app		 
.		 	
Environment			 
.		 
IsDevelopment		 "
(		" #
)		# $
)		$ %
{

 
app 
. 
UseExceptionHandler 
( 
$str $
)$ %
;% &
app 
. 
UseHsts 
( 
) 
; 
} 
app 
. 
UseHttpsRedirection 
( 
) 
; 
app 
. 
UseStaticFiles 
( 
) 
; 
app 
. 

UseRouting 
( 
) 
; 
app 
. 
UseAuthorization 
( 
) 
; 
app 
. 
MapRazorPages 
( 
) 
; 
app 
. 
Run 
( 
) 	
;	 
›
vD:\L1 core topics\Jenkins and DevOps\FantasyWebAppJenkinsPipeline\FantasyWebAppJenkinsPipeline\Pages\Privacy.cshtml.cs
	namespace 	(
FantasyWebAppJenkinsPipeline
 &
.& '
Pages' ,
{ 
public 

class 
PrivacyModel 
: 
	PageModel  )
{ 
private 
readonly 
ILogger  
<  !
PrivacyModel! -
>- .
_logger/ 6
;6 7
public

 
PrivacyModel

 
(

 
ILogger

 #
<

# $
PrivacyModel

$ 0
>

0 1
logger

2 8
)

8 9
{ 	
_logger 
= 
logger 
; 
} 	
public 
void 
OnGet 
( 
) 
{ 	
} 	
} 
} Þ
tD:\L1 core topics\Jenkins and DevOps\FantasyWebAppJenkinsPipeline\FantasyWebAppJenkinsPipeline\Pages\Index.cshtml.cs
	namespace 	(
FantasyWebAppJenkinsPipeline
 &
.& '
Pages' ,
{ 
public 

class 

IndexModel 
: 
	PageModel '
{ 
public 
string 
Message 
{ 
get  #
;# $
private% ,
set- 0
;0 1
}2 3
public 
void 
OnGet 
( 
) 
{ 	
Message 
= 
$str 0
;0 1
} 	
} 
} ž
tD:\L1 core topics\Jenkins and DevOps\FantasyWebAppJenkinsPipeline\FantasyWebAppJenkinsPipeline\Pages\Error.cshtml.cs
	namespace 	(
FantasyWebAppJenkinsPipeline
 &
.& '
Pages' ,
{ 
[ 
ResponseCache 
( 
Duration 
= 
$num 
,  
Location! )
=* +!
ResponseCacheLocation, A
.A B
NoneB F
,F G
NoStoreH O
=P Q
trueR V
)V W
]W X
[ "
IgnoreAntiforgeryToken 
] 
public		 

class		 

ErrorModel		 
:		 
	PageModel		 '
{

 
public 
string 
? 
	RequestId  
{! "
get# &
;& '
set( +
;+ ,
}- .
public 
bool 
ShowRequestId !
=>" $
!% &
string& ,
., -
IsNullOrEmpty- :
(: ;
	RequestId; D
)D E
;E F
private 
readonly 
ILogger  
<  !

ErrorModel! +
>+ ,
_logger- 4
;4 5
public 

ErrorModel 
( 
ILogger !
<! "

ErrorModel" ,
>, -
logger. 4
)4 5
{ 	
_logger 
= 
logger 
; 
} 	
public 
void 
OnGet 
( 
) 
{ 	
	RequestId 
= 
Activity  
.  !
Current! (
?( )
.) *
Id* ,
??- /
HttpContext0 ;
.; <
TraceIdentifier< K
;K L
} 	
} 
} 