(function(){

const params =
new URLSearchParams(location.search);

const productId =
params.get("productId");

const universalLink =
'https://gruffly-eliminate-spray.ngrok-free.dev/applinks?url=https://qa-m.digitallina.com/landing/marketing/guarantee';

location.href = universalLink;

})();