<!--
function Is() {
  var agent = navigator.userAgent.toLowerCase();
  this.major = parseInt(navigator.appVersion);
  this.minor = parseFloat(navigator.appVersion);
  this.ns  = ((agent.indexOf('mozilla')!=-1) && ((agent.indexOf('spoofer')==-1) && (agent.indexOf('compatible') == -1)));
  this.ns2 = (this.ns && (this.major == 2));
  this.ns3 = (this.ns && (this.major == 3));
  this.ns4b = (this.ns && (this.minor < 4.04));
  this.ns4 = (this.ns && (this.major >= 4));
  this.ie   = (agent.indexOf("msie") != -1);
  this.ie3  = (this.ie && (this.major == 2));
  this.ie4  = (this.ie && (this.major >= 4));
  this.op3 = (agent.indexOf("opera") != -1);
  this.win   = (agent.indexOf("win")!=-1);
  this.mac   = (agent.indexOf("mac")!=-1);
  this.unix  = (agent.indexOf("x11")!=-1);
}
//var is = new Is();

function qz(a,b){
	var action = a+'/'+b;
	ql(base_url + '/' + action);
}

function qs(){
	_wr=wr();
	document.onkeydown=hk;
	window.onresize=hr;
	window.onscroll=hs;
	xn(document,"click",hc);
}
function hc(e){
	var e=e||window.event;
	var t=e.target||e.srcElement;
	if(t.className=="wrapper"){
		return fx();
	}
	return;
}
_kl = 0;
function hk(e){
	if(_kl){return;}
	if(e==null){
		c=event.keyCode;
	}	else{
		c=e.which;
	}
	if(c==13){say()}
}
function xn(a,b,c){
	var e="on"+b;
	if(a.addEventListener){
		a.addEventListener(b,c,false)
	}else if(a.attachEvent){
		a.attachEvent(e,c)
	}else{var d=a[e];
		a[e]=function(){
			var f=d.apply(this,arguments),g=c.apply(this,arguments);
			return f==undefined?g:(g==undefined?f:g&&f)
		}
	}
}
function $(){var x=[];for(var i=0;i<arguments.length;i++){var z=arguments[i];if(typeof z=='string'){z=document.getElementById(z);}if(arguments.length==1){return z;}x.push(z);}return x;}
function wr(){o=[];if(self.innerWidth){o[0]=self.innerWidth;o[1]=self.innerHeight;}else if(document.documentElement&&document.documentElement.clientWidth){o[0]=document.documentElement.clientWidth;o[1]=document.documentElement.clientHeight;}else if(document.body){o[0]=document.body.clientWidth;	o[1]=document.body.clientHeight;}return(o);}
function xc(){var x={};try{x=new XMLHttpRequest();}catch(ee){try{x=new ActiveXObject("Msxml2.XMLHTTP");}catch(e){try{x=new ActiveXObject("Microsoft.XMLHTTP");}catch(E){x=false;}}}return x;}
function xx(a){
	var z=xc();
	var div=(typeof a.div=='object')?a.div:$(a.div);
	var url = a.url;
	var pars=xp(a.pars)||"";
	var x=basepath+url; ///+pars; //+'&htime='+new Date().getTime();
	z.open("POST",x,true);
	z.onreadystatechange=function(){
		if(z.readyState==4){
			div.innerHTML=z.responseText;
			if(typeof a.callback=='function'){
				a.callback();
			}
		}
	};
	z.setRequestHeader('Content-Type','application/x-www-form-urlencoded');
  z.send(pars);
	return false;
}
function xp(a){if(typeof a!='object'){return;}var j=[];for(var i in a){j.push(i+"="+escape(a[i]));}return(j.join("&"));}
function ql(a){location.href=a;return;}
function es(a){a.style.display='block';}
function eh(a){a.style.display='none';}
function ev(a){var z=a.style.display;a.style.display=z=="block"?"none":"block";}
function hr(){_wr=wr();qpr();/*qu();*/}
function hs(){window.scrollTop=0;}
/*** copyright 2007 Kleus Web Systems ***/
//-->