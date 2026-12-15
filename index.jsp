<%@ page contentType="text/html; charset=UTF-8" %>

<%
    String custId = request.getParameter("custId");
%>

<!DOCTYPE html>
<html lang="ko">
<head>
	<title>Tune H</title>

<meta name="viewport" content="width=device-width, initial-scale=1.0 maximum-scale=1.0 user-scalable=no" charset="utf-8">
<meta http-equiv="Cache-Control" content="no-cache, no-store, must-revalidate" />
<meta http-equiv="Pragma" content="no-cache" />
<meta http-equiv="Expires" content="0" />
<meta name="apple-itunes-app" content="app-id=id6446927821" />
<!-- <meta name="apple-itunes-app" content="app-id=id6446927821, app-argument=ldcapp-url://qa-m.digitallina.com/landing/marketing/guarantee" /> -->
<meta name="apple-itunes-app" content="app-id=id6446927821, app-argument=https://gruffly-eliminate-spray.ngrok-free.dev/applinks?url=https://qa-m.digitallina.com/landing/marketing/guarantee" />
    

<script async src="https://www.googletagmanager.com/gtag/js?id=G-W0XWB2YJ0J"></script>
<script>
	const custId = "<%= custId %>";

    console.log("custId =", custId)
</script>

<!-- head meta에 이미지, 제목, 내용 추가 -->

<script type="text/javascript">

let targetUrl = "https://qa-m.digitallina.com/landing/marketing/guarantee"
//let targetUrl = ""
//let universalLinkUrl = "https://rekindle-nag-jacket.ngrok-free.dev/applinks?url=https://m.lina.co.kr/landing/marketing/guarantee";
let universalLinkUrl = "https://gruffly-eliminate-spray.ngrok-free.dev/applinks?url=";
//let universalLinkUrl = "https://gruffly-eliminate-spray.ngrok-free.dev/applinks";


// DEV
//let deepLinkUrl = "ldcapp-url://dev-m.digitallina.com/landing/marketing/guarantee";

// QA
let deepLinkUrl = "ldcapp-url://qa-m.digitallina.com/landing/marketing/guarantee";

// PROD
//let deepLinkUrl = "ldcapp-url://m.lina.co.kr/landing/marketing/guarantee";



let IOSInstallUrl =  "https://itunes.apple.com/app/id6446927821";
let AOSInstallUrl =  "market://details?id=lina.channel.ldc.app";

function fnGoApp(){
	var userAgent = navigator.userAgent;
	var visitTime = (new Date()).getTime();

	if(userAgent.match(/iPhone/)) { //아이폰일때
		setTimeout(function() {
			if ((new Date()).getTime() - visitTime < 3000) {
				location.href = "https://apps.apple.com/us/app/tune-h/id1579275132";
			}
		},
		2500
	);

	setTimeout(function() { location.href = "tunehApp://?vdata=245"; } ,0);

	}
	else if(userAgent.match(/Android/)) { //안드로이드일 때
		if("https://dev.tune-h.com" == "https://www.tune-h.com"){
			location.href = 'intent:\/\/authmail?vdata=245#Intent;scheme=tunehapp;package=com.ck.health.dev;end';
		}else{
			location.href = 'intent:\/\/authmail?vdata=245#Intent;scheme=tunehapp;package=com.ck.health;end';
		}
	}
}

// 앱으로 이동 후 다시 브라우저 페이지로 이동하면 마켓으로 이동해 있는 것 해결
function fnGoLDCAppIOS() {   // fnGoLDCAppIOS4 외부 스키마 딥링크 방식. 사파리브라우저(O),chrome(O),kakao 브라우저(O)
    
	var userAgent = navigator.userAgent;
    var visitTime = new Date().getTime();
    var appTimer = null; // 타이머 ID를 담을 변수

    // 1. OS 및 마켓 URL 분기 처리
    var isAndroid = /Android/i.test(userAgent);
    var isIPhone = /iPhone|iPad|iPod/i.test(userAgent);
    
    var marketUrl = "";

    if (isIPhone) {
        marketUrl = IOSInstallUrl; // iOS 앱스토어
    } else if (isAndroid) {
        marketUrl = AOSInstallUrl; // 안드로이드 플레이스토어 스키마 (또는 https://play.google.com/...)
    } else {
        return; // PC 환경 등은 예외 처리
    }

    // 2. 마켓 이동 타이머 작동 (앱이 안 열리면 2.5초 후 마켓 이동)
    appTimer = setTimeout(function () {
        var now = new Date().getTime();
        // 사용자가 계속 브라우저 화면에 머물고 있을 때만 마켓으로 이동
        
		if (now - visitTime < 3000) {
            location.href = marketUrl;
        }
    }, 2500);

    // 3. ⭐ [핵심] 앱이 켜져서 브라우저가 백그라운드로 가거나 페이지가 숨겨지면 타이머 취소
    function clearCustomTimer() {
        if (appTimer) {
            clearTimeout(appTimer);
            appTimer = null;
            console.log("앱 실행 감지: 마켓 이동 타이머 취소");
        }
    }

    // 페이지가 가려지거나 다른 곳으로 이동할 때 이벤트 바인딩
    window.addEventListener("pagehide", clearCustomTimer);
    document.addEventListener("visibilitychange", function () {
        if (document.hidden) {
            clearCustomTimer();
        }
    });

    // 4. 딥링크 실행 (앱 호출)
    location.href = deepLinkUrl;
}

function fnGoLDCAppIOS3() { 			// fnGoLDCAppIOS3 외부 스키마 딥링크 방식. 사파리브라우저(O),chrome(O),kakao 브라우저(O)
	
	var userAgent = navigator.userAgent;   	
	var visitTime = (new Date()).getTime();

	// ✅ 타이머 ID를 변수에 저장
	var appStoreTimer = setTimeout(function () {
		if ((new Date()).getTime() - visitTime < 3000) {
			location.href = IOSInstallUrl;
		}
	}, 2500);

	const isSafari = /Safari/i.test(userAgent) &&
		!/CriOS/i.test(userAgent) &&
		!/FxiOS/i.test(userAgent) &&
		!/KAKAOTALK/i.test(userAgent) &&
		!/NAVER/i.test(userAgent);

	location.href = deepLinkUrl ;
	//setTimeout(function() { location.href = deepLinkUrl ; } ,0);

}

function fnGoLDCAppIOS2() { // fnGoLDCAppIOS2 앱 univeral 방식    사파리브라우저(O),chrome(X),kakao 브라우저(X)

	alert(universalLinkUrl+targetUrl);

	location.href = universalLinkUrl+targetUrl;
	/*
   	
	var userAgent = navigator.userAgent;
	var visitTime = (new Date()).getTime();

	if(userAgent.match(/iPhone/)) { //아이폰일때
		setTimeout(function() {
			if ((new Date()).getTime() - visitTime < 3000) {
				location.href = IOSInstallUrl;
			}
		},
		2500);

		
		//alert(userAgent);
		
		const isSafari =  /Safari/i.test(userAgent) && 
                     !/CriOS/i.test(userAgent) && 
                     !/FxiOS/i.test(userAgent) && 
                     !/KAKAOTALK/i.test(userAgent) && 
                     !/NAVER/i.test(userAgent);

		
		
		//alert(isSafari);

		setTimeout(function() { location.href = universalLinkUrl+targetUrl; } ,0);
	}
	*/
}

function fnGoLDCAppIOS_good(){ // fnGoLDCAppIOS_good 베스트 univeral & 앱 딥링크 혼용 방식. 사파리브라우저(O),chrome(0),kakao 브라우저(O)

	var userAgent = navigator.userAgent;
	var visitTime = (new Date()).getTime();

	setTimeout(function() {
		if ((new Date()).getTime() - visitTime < 3000) {
			location.href = IOSInstallUrl;
		}
	},
	2500);

	
	//alert(userAgent);
	
	const isSafari =  /Safari/i.test(userAgent) && 
					!/CriOS/i.test(userAgent) && 
					!/FxiOS/i.test(userAgent) && 
					!/KAKAOTALK/i.test(userAgent) && 
					!/NAVER/i.test(userAgent);

	
	
	//alert(isSafari);

	if (isSafari) {
		setTimeout(function() { location.href = universalLinkUrl+targetUrl; } ,0);
	} else {
		// 아래를 사파리 브라우저에서 사용하는 경우 '주소가 유효하지 않기 때문에 Safari가 해당 페이지를 열수 없습니다.'
		setTimeout(function() { location.href = deepLinkUrl ; } ,0);
	}

}

function fnGoLDCAppIOS4() { 			// fnGoLDCAppIOS3 외부 스키마 딥링크 방식. 사파리브라우저(O),chrome(O),kakao 브라우저(O)
	
	/*
	var visitTime = (new Date()).getTime();

    // iframe으로 custom scheme 시도 (Safari에서 팝업 안 뜨는 경우 있음)
    var iframe = document.createElement("iframe");
    iframe.style.display = "none";
    iframe.src = "ldcapp-url://qa-m.digitallina.com/landing/marketing/guarantee";
    document.body.appendChild(iframe);

    setTimeout(function () {
        if ((new Date()).getTime() - visitTime < 2000) {
            // 앱이 안 열린 것으로 판단 → App Store
            location.href = "https://apps.apple.com/app/id6446927821";
			document.body.removeChild(iframe);

        }
    }, 1500);
	*/
	/*
	var visitTime = (new Date()).getTime();

    // 사용자 제스처 컨텍스트 안에서 <a> 태그 click으로 custom scheme 호출
    var anchor = document.createElement("a");
    anchor.href = "ldcapp-url://qa-m.digitallina.com/landing/marketing/guarantee";
    anchor.style.display = "none";
    document.body.appendChild(anchor);
    anchor.click();
    

    // 앱 미설치 시 App Store fallback
    setTimeout(function () {
        if ((new Date()).getTime() - visitTime < 2500) {
            location.href = "https://apps.apple.com/app/id6446927821";
			document.body.removeChild(anchor);
        }
    }, 2000);
	*/

	var userAgent = navigator.userAgent;   	
	var visitTime = (new Date()).getTime();

	var appStoreTimer = setTimeout(function () {
		if ((new Date()).getTime() - visitTime < 3000) {
			location.href = IOSInstallUrl;
		}
	}, 2500);

	try {
   		location.href = deepLinkUrl;
	} catch(e) {}

}

function fnGoLDCApp() {

	var userAgent = navigator.userAgent;

	//alert(userAgent);

	if(userAgent.match(/iPhone|iPad/)) { //
		//fnGoLDCAppIOS();
		//fnGoLDCAppIOS4();
		fnGoLDCAppIOS2();
		//alert("/open-app.html?productId=1000");
		//location.href ="/open-app.html?productId=1000";
	} else {
		//fnGoLDCAppAndroid();
		//fnGoLDCAppAndroid2();
		//fnGoLDCAppAndroid3();
		fnGoLDCAppAndroid4();

	}
}


function fnGoLDCAppAndroid() { // fnGoLDCAppAndroid_good App Links 방식.  (베스트) 삼성브라우저(O),chrome(0),kakao 브라우저(X)
    
	const packageName = "lina.channel.ldc.app.qa";

    // 3. [핵심] 안드로이드 브라우저 전용 Intent 인코딩 주소 설계
    // - scheme: 원래 열려야 할 딥링크 프로토콜 명시 (우리는 https)
    // - package: 앱이 없을 때 구글 플레이 스토어에서 찾아갈 패키지명 자동 지정
    // - S.url: 안드로이드 인텐트 엑스트라(Bundle)나 Uri 데이터로 전달할 쿼리 파라미터 빌드
    const intentUrl = 
        universalLinkUrl + encodeURIComponent(targetUrl) + 
        "#Intent;" +
        "scheme=https;" +
        "package=" + packageName + ";" +
        "end";

    // 안드로이드 기기인지 검증
    const isAndroid = /android/i.test(navigator.userAgent);

    if (isAndroid) {
        // 이 한 줄이면 끝납니다. 
        // 폰에 앱이 있으면 내 앱의 /applinks 를 타격하고, 앱이 없으면 자동으로 즉시 구글 마켓으로 튕겨 나갑니다.
        window.location.href = intentUrl;
    } else {
        alert("이 기능은 안드로이드 기기에서만 작동합니다.");
    }
}

function fnGoLDCAppAndroid1() {     // fnGoLDCAppAndroid1 App Links 방식 , 삼성브라우저(O),chrome(0),kakao 브라우저(X)
		
		const appLinkUrl = universalLinkUrl + encodeURIComponent(targetUrl);
		
		// 3. 내 앱의 구글 플레이 스토어 주소 (설치 안 되었을 때 이동할 곳)
		// 'lina.channel.ldc.app' 대신 실제 개발 중이신 패키지명을 적어주세요.
		const playStoreUrl = AOSInstallUrl;
		const playStoreWebUrl = "https://play.google.com/store/apps/details?id=lina.channel.ldc.app";

		// 사용자가 모바일 안드로이드 기기에서 접속했는지 1차 검증
		const userAgent = navigator.userAgent.toLowerCase();
		const isAndroid = userAgent.indexOf("android") > -1;

		// [핵심 분기 로직] 타이머를 이용한 설치 검증 후 처리
		// 앱이 설치되어 있다면 App Links 규칙에 의해 브라우저가 백그라운드로 숨고 앱이 켜집니다.
		// 앱이 없다면 브라우저에 그대로 남아 타이머가 작동하여 스토어로 이동시킵니다.
		
		const startTime = Date.now();
		
		// 일단 앱 링크 주소로 화면 이동을 시도합니다.
		window.location.href = appLinkUrl;

		// 1.5초(1500ms) 후에 브라우저가 아직 포커스를 잡고 있는지 감지합니다.
		setTimeout(function() {
			// 사용자가 앱으로 전환되었다면 브라우저는 '숨김(이탈)' 상태가 되므로 시간 오차가 커지거나 동작이 멈춥니다.
			// 만약 앱이 안 켜져서 브라우저화면에 그대로 남아있다면 대략 1.5초 직후에 이 내부 코드가 실행됩니다.
			if (Date.now() - startTime < 2000) {
				// 앱이 설치되어 있지 않다고 판단 ➡️ 구글 플레이 스토어로 강제 이동
				if (navigator.userAgent.indexOf("Chrome") > -1) {
					// 크롬 브라우저 계열인 경우 마켓 인텐트 주소 유도
					window.location.href = playStoreUrl;
				} else {
					// 일반 기타 브라우저인 경우 웹 마켓 주소 유도
					window.location.href = playStoreWebUrl;
				}
			}
		}, 1500);
}

function fnGoLDCAppAndroid2() { // fnGoLDCAppAndroid2 // Custom Url Scheme 방식. 삼성브라우저(O),chrome(0),kakao 브라우저(O)

	/*
	// DEV

	location.href =
			'intent://dev-m.digitallina.com/landing/marketing/guarantee#Intent;' +
			'scheme=ldcapp-url;' +
			'package=lina.channel.ldc.app.dev;' +
			'S.browser_fallback_url=' +
				encodeURIComponent(
  					AOSInstallUrl
				) +
	';end';

	*/
	// QA

	location.href =
			'intent://qa-m.digitallina.com/landing/marketing/guarantee#Intent;' +
			'scheme=ldcapp-url;' +
			'package=lina.channel.ldc.app.qa;' +
			'S.browser_fallback_url=' +
				encodeURIComponent(
  					AOSInstallUrl
				) +
	';end';

	// Prod
	/*
	location.href =
			'intent://m.lina.co.kr/landing/marketing/guarantee#Intent;' +
			'scheme=ldcapp-url;' +
			'package=lina.channel.ldc.app;' +
			'S.browser_fallback_url=' +
				encodeURIComponent(
  					AOSInstallUrl
				) +
	';end';
	*/


	/*
	var userAgent = navigator.userAgent;
	var visitTime = (new Date()).getTime();
	
	setTimeout(function() {
			if ((new Date()).getTime() - visitTime < 3000) {
				const targetPath = encodeURIComponent(deepLinkUrl);
				//const storeUrl = `https://play.google.com/store/apps/details?id=lina.channel.ldc.app&referrer=${targetPath}`;
				const storeUrl = `market://details?id=lina.channel.ldc.app&referrer=${targetPath}`;
				location.href = storeUrl;
				
			}
		},2500);

	location.href = deepLinkUrl;
	*/
	

}

function fnGoLDCAppAndroid3() {     // fnGoLDCAppAndroid1 App Links 방식 , 삼성브라우저(O),chrome(0),kakao 브라우저(X)
		
		setTimeout(function() { location.href = universalLinkUrl+targetUrl; } ,0);
		

}

function fnGoLDCAppAndroid4() {    
		
	// setTimeout(function() {
	// 	if ((new Date()).getTime() - visitTime < 3000) {
	// 		const targetPath = encodeURIComponent(deepLinkUrl);
	// 		//const storeUrl = `https://play.google.com/store/apps/details?id=lina.channel.ldc.app&referrer=${targetPath}`;
	// 		const storeUrl = `market://details?id=lina.channel.ldc.app&referrer=${targetPath}`;
	// 		location.href = storeUrl;
			
	// 	}
	// },
	// 2500);

	setTimeout(function() { location.href = deepLinkUrl; } ,0);

}


function fnGoLDCApp7(){
	var userAgent = navigator.userAgent;
	var visitTime = (new Date()).getTime();

	if(userAgent.match(/iPhone|iPad/)) { //아이폰일때
		setTimeout(function() {
			if ((new Date()).getTime() - visitTime < 3000) {
				location.href = "https://apps.apple.com/app/id6446927821";
				//location.href = "https://itunes.apple.com/app/id6446927821";
				//location.href = "itms-apps://itunes.apple.com/app/id6446927821";
				//location.href = "https://apps.apple.com/kr/app/%EB%9D%BC%EC%9D%B4%EB%82%98%EC%83%9D%EB%AA%85-%EB%AA%A8%EB%B0%94%EC%9D%BC/id6446927821";
			}
		},
		2500);

		//setTimeout(function() { location.href = "https://rekindle-nag-jacket.ngrok-free.dev/applinks?url=https://m.lina.co.kr/landing/marketing/guarantee"; } ,0);

		/*
		var hidden = false;

		const storeUrl = "https://apps.apple.com/app/id6446927821";
		const appUrl = "ldcapp-url://qa-m.digitallina.com/landing/marketing/guarantee";
		const timer = setTimeout(function () {

			if (!hidden) {
				location.href = storeUrl;
			}

		}, 2000);

		document.addEventListener("visibilitychange", function () {

			if (document.hidden) {
				hidden = true;
				clearTimeout(timer);
			}

		});

		location.href = appUrl;
		*/
		/*
		const appUrl = "ldcapp-url://qa-m.digitallina.com/landing/marketing/guarantee";

		const storeUrl = "https://apps.apple.com/app/id6446927821";

		const iframe = document.createElement("iframe");

		iframe.style.display = "none";
		iframe.src = appUrl;

		document.body.appendChild(iframe);

		setTimeout(function () {
			location.href = storeUrl;
		}, 1500);
		*/

	}
	else if(userAgent.match(/Android/)) { //안드로이드일 때
		//location.href = 'intent:\/\/qa-m.digitallina.com/landing/marketing/guarantee#Intent;scheme=ldcapp-url;package=lina.channel.ldc.app.qa;end';
		/*
		location.href = 'ldcapp-url://qa-m.digitallina.com/landing/marketing/guarantee';

			// 앱 미설치 시 마켓 이동 타이머
        setTimeout(function() {
				const targetPath = encodeURIComponent("ldcapp-url://qa-m.digitallina.com/landing/marketing/guarantee");
				const storeUrl = "https://play.google.com/store/apps/details?id=lina.channel.ldc.app&referrer=${targetPath}";
				window.location.href = storeUrl;
        }, 1000);
		*/
		/*
		location.href =
			'intent://qa-m.digitallina.com/landing/marketing/guarantee#Intent;' +
			'scheme=ldcapp-url;' +
			'package=lina.channel.ldc.app;' +
			'S.browser_fallback_url=' +
				encodeURIComponent(
  					'market://details?id=lina.channel.ldc.app'
				) +
		';end';
		*/
		setTimeout(function() {
			if ((new Date()).getTime() - visitTime < 3000) {
				const targetPath = encodeURIComponent(deepLinkUrl);
				//const storeUrl = `https://play.google.com/store/apps/details?id=lina.channel.ldc.app&referrer=${targetPath}`;
				const storeUrl = `market://details?id=lina.channel.ldc.app&referrer=${targetPath}`;
				location.href = storeUrl;
				
			}
		},
		2500);

		setTimeout(function() { location.href = deepLinkUrl; } ,0);
	}
}

function goToAppStore() {
    // 딥링크 정보를 클립보드에 저장 (iOS 앱에서 읽기 위함)
    navigator.clipboard.writeText("myapp://product/12345");
    // 앱스토어 이동
    window.location.href = "https://apps.apple.com/app/id123456789";
}

function goToGooglePlay() {
    // 딥링크 정보를 클립보드에 저장 (iOS 앱에서 읽기 위함)
    navigator.clipboard.writeText(deepLinkUrl);
    // 앱스토어 이동
    window.location.href = deepLinkUrl;
}

function goToGooglePlay1() {

	const targetPath = encodeURIComponent(deepLinkUrl);
	const storeUrl = `https://play.google.com/store/apps/details?id=lina.channel.ldc.app&referrer=${targetPath}`;

	window.location.href = storeUrl;

}

function openNewWindow() {
    window.open('https://example.com');
}

</script>

<script type="text/javascript">

var digitalData = digitalData || {};
digitalData ={
	page:{
		pageInfo:{
			pageID:"FLO-034",
			pageName:"딥링크랜딩1",
			destinationURL:document.location.href,
			title:"딥링크랜딩1",
			pageType:"입력/수정1",
			siteSection:"딥링크랜딩1",
			siteSubsection:"딥링크랜딩1",
			server:"TuneH, https://www.tune-h.com"
		},
		category:{
			primaryCategory:"",
			secondaryCategory:"",
		}
	},
	product:[
		{
			productInfo:{
				productEvent:"",
				productName:""
			}
		}
	],
	frstecid:"",
	language:"ko",
	counrty:"kr"
};

</script>


</head>


<body class="type_walkthrough page bridge" > <!-- onload="fnGoApp();" -->
	<div class="page-slide">
        <div class="walk_tit">
            <h2>Tune H와 함께 건강한<br>라이프를 시작해 볼까요?</h2>
        </div>
    </div>
    <div class="btn_wrappp">
	    <ul>
		    <li></li><button type="button" onclick="fnGoApp();" class="btn_load">Tune H 열기</button></li>
			<li></li><button type="button" onclick="fnGoLDCApp();" class="btn_load">LDC APP 열기</button></li>
		    <li></li><button type="button" onclick="openNewWindow();" class="btn_load">window.open</button></li>
			<li></li><button type="button" onclick="goToAppStore();" class="btn_load">Deep Link 열기(AppStore)</button></li>
			<li></li><button type="button" onclick="goToGooglePlay();" class="btn_load">Deep Link 열기(GooglePlay)</button></li>
			<li></li><button type="button" onclick="goToGooglePlay1();" class="btn_load">Deep Link 열기(GooglePlay)</button></li>
			

		    <li><a href="https://www.naver.com" target="_blank">네이버 새창 열기</a></li>
		    <li><a href="https://m.naver.com">네이버</a></li>
		    <li><a href="https://www.google.com" target="_blank">구글 새창 열기</a></li>
		    <li><a href="https://www.youtube.com" target="_blank">유튜브</a></li>
		    <li><a href="https://www.github.com" target="_blank">깃허브</a></li>
		    <li><a href="https://chat.openai.com" target="_blank">ChatGPT</a></li>
		    <li><a href="https://www.google.com/images/branding/googlelogo/1x/googlelogo_color_272x92dp.png?type=fileDownload" download>PNG 다운로드</a></li>
		    <li><a href="https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf?type=fileDownload" download>PDF 다운로드</a></li>
		    <li><a href="https://firebasestorage.googleapis.com/v0/b/storage-2ce32.appspot.com/o/P00280008_20250711.pdf?alt=media&token=659baa95-4b96-4c16-8b30-4cf743d31ed5">PDF 다운로드1</a></li>
			<li><a href="https://github.com/anhyunghoon/HTMLTest/blob/fe85dc07da776fc50621fa6fb72d211f8aeb3cfa/P00280008_20250711.pdf">PDF 다운로드2</a></li>
			<li><a href="https://anhyunghoon.github.io/HTMLTest/input.html">입력창이 가려지는 현상</a></li>
		    <li><a href="https://gadev.lina.co.kr/html/gap/GM/GPN630M0.html">GA 개발계</a></li>
		    <li><a href="https://gatest.lina.co.kr/html/gap/GM/GPN630M0.html">GA 검증계</a></li>
		    <li><a href="https://ga.lina.co.kr/html/gap/GM/GPN630M0.html">GA 운영계</a></li>
			<li><a href="https://play.google.com/store/apps/details?id=lina.channel.ldc.app">라이나생명 마켓이동(웹)</a></li>
			<li><a href="market://details?id=lina.channel.ldc.app">라이나생명 마켓이동(앱)</a></li>
			<li><a href="ldcapp-url://dev-m.digitallina.com/landing/marketing/guarantee">라이나생명 deep link(앱)</a></li>
			<li><a href="https://anhyunghoon.github.io/HTMLTest/share?product_id=12345&from=katalk">앱에서 상품 보기 (ID: 12345)</a></li>
			<li><a href="https://anhyunghoon.github.io/HTMLTest/.well-known/apple-app-site-association">aasa 링크 클릭</a></li>
			<li><a href="https://gruffly-eliminate-spray.ngrok-free.dev/.well-known/apple-app-site-association">aasa 링크 클릭</a></li>
			<li><a href="https://gruffly-eliminate-spray.ngrok-free.dev/index.html">ngrok index 링크 클릭</a></li>
			<li><a href="https://gruffly-eliminate-spray.ngrok-free.dev/applinks?url=https://qa-m.digitallina.com/landing/marketing/guarantee">Universal 링크 클릭</a></li>
			<li><a href="https://gruffly-eliminate-spray.ngrok-free.dev/applinks">Universal 링크 클릭(1)</a></li>
	
			<li><a href="https://rekindle-nag-jacket.ngrok-free.dev/.well-known/apple-app-site-association">aasa 링크 클릭</a></li>
			<li><a href="https://rekindle-nag-jacket.ngrok-free.dev/index.html">ngrok index 링크 클릭</a></li>
			<li><a href="https://rekindle-nag-jacket.ngrok-free.dev/applinks?url=https://m.lina.com/landing/marketing/guarantee">Universal 링크 클릭</a></li>

			<li><a href="https://m.wooricard.com/dcmw/yh1/mlf/mlf03/useadv/M1MLF203S00.do">우리은행 설치 안내페이지클릭</a></li>
			<li><a href="https://www.w3schools.com/html/html5_video.asp?utm_source=chatgpt.com">비디오 태그 영상</a></li>
			<li><a href="https://elsmore.me/imagekit-javascript-video-streaming/?utm_source=chatgpt.com">비디오 태그 영상(1)</a></li>
			<li><a href="https://walterebert.com/playground/video/autoplay-playsinline/?utm_source=chatgpt.com">비디오 태그 영상(2)</a></li>
			
            
			<p>파일 선택 (다중 가능):</p>
			<li><input type="file" id="fileInput" multiple accept="image/*,video/*,application/pdf"><br><br></li>
			<!-- 사진 촬영 허용 -->
  			<p>사진 촬영 또는 선택:</p>
  			<input type="file" id="cameraInput" accept="image/*" capture="environment"><br><br>
		         <p>사진 촬영 또는 선택1:not accept</p>
  			<input type="file" id="cameraInput" capture="environment" multiple="multiple"><br><br>

  			<!-- 비디오 촬영 허용 -->
  			<p>비디오 촬영 또는 선택:</p>
  			<input type="file" id="videoInput" accept="video/*" capture="camcorder"><br><br>

  			<!-- 선택된 파일 이름 표시용 -->
  			<script>
    			document.querySelectorAll('input[type="file"]').forEach(input => {
      			input.addEventListener('change', (e) => {
        			const files = e.target.files;
        		if (files.length > 0) {
          			alert(`선택한 파일 수: ${files.length}\n첫 파일 이름: ${files[0].name}`);
        		} else {
          			alert("파일이 선택되지 않았습니다.");
        		}
      			});
    		});
  			</script>

	  </ul>
    </div>

</body>
<script>
//fnGoApp();
</script>
</html>
