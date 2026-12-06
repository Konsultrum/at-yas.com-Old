//////////////////////////////////////////////////////////////
// SETTING VARIABLES
currentitem = 0;
_global.whichalbum = 1;


//////////////////////////////////
function scalerf(w,h)
{
	diffw = (w-bigframew);
	diffh = (h-bigframeh);
	
	if(diffw<=0&&diffh<=0)
	{
		scaler = 1 * 100;
	}
	else if (diffw==Math.max(diffw,diffh)) //scale to height
	{
		scaler = (bigframew/w) * 100;	
	}
	else if (diffh==Math.max(diffw,diffh)) //scale to width
	{
		scaler = (bigframeh/h) * 100;
	}
	return scaler;
}

//LOADCLIP ACTIVITIES
_root.createEmptyMovieClip("looploop",-1000);
var my_mcl = new MovieClipLoader();
myListener = new Object();
myListener.onLoadStart = function (target_mc) 
{
var loadProgress = my_mcl.getProgress(target_mc);
}
myListener.onLoadProgress = function (target_mc, loadedBytes, totalBytes) 
{
////////////////////////////////////////////////////////
// FOR PRELOADER PURPOSES
loaded = loadedBytes;
total = totalBytes;
percentage = Math.round(100*(loaded/total));
progressbar_mc.progresser_mc._xscale = percentage;
////////////////////////////////////////////////////////
}
myListener.onLoadComplete = function (target_mc) 
{
var loadProgress = my_mcl.getProgress(target_mc);
imageframe_mc.hold._alpha=0;
velo = 0;	
imageframe_mc.hold.onEnterFrame = function()
	{
		w = imageframe_mc.hold._width;
		h = imageframe_mc.hold._height;
		if(w!=0&&h!=0)
		{
			scaler = scalerf(w,h);
			if(scaler!=100)
			{
			imageframe_mc.hold._xscale = scaler;
			imageframe_mc.hold._yscale = scaler;
			}
			imageframe_mc.hold._x = (bigframew - (w*(scaler/100)))/2;
			imageframe_mc.hold._y = -1+(bigframeh - (h*(scaler/100)))/2;
						
		
		if(imageframe_mc.hold._alpha<100)
			{
			accel = 0.3;
			velo = velo + accel;
			imageframe_mc.hold._alpha +=velo;
			
			}
				
		}
	}
}


myListener.onLoadInit = function (target_mc) 
{
//target_mc._width = 100;
//target_mc._width = 100;
} 
myListener.onLoadError = function (target_mc, errorCode) 
{
 } 
my_mcl.addListener(myListener);


///////////////////////////////////////////////////////////////
// XML PARSING
function imageListLoaded(whichalbum) {

	for (var rr = 0; rr < rcount; rr++)
	{
		this["thumbframe"+rr].removeMovieClip();
		this["thumbframein_mc"+rr].removeMovieClip();
	}
	//*parameters
	param = this.imageList_xml.firstChild.firstChild;
	pc = int(param.attributes.noofcolumn);
	pr = int(param.attributes.noofrow);
	ptx = int(param.attributes.thumbxs);
	pty = int(param.attributes.thumbys);		
	_global.ptw = int(param.attributes.thumbwidth);
	_global.ptl = int(param.attributes.thumbheight);
	_global.bigframew = int(param.attributes.bigframewidth);
	_global.bigframeh = int(param.attributes.bigframeheight);
	albumnamesx = int(param.attributes.albumnamesxs);
	albumnamesy = int(param.attributes.albumnamesys);
	albumnamescolor = param.attributes.albumnamescolor;
	/////////////////////////////////////////////////////////////	
	
	var albumCountXML = this.imageList_xml.firstChild.childNodes;
	albumCount = albumCountXML.length - 1;

	var mainNode = this.imageList_xml.firstChild.childNodes[whichalbum].firstChild;
	var count = mainNode.childNodes.length;
	if (count==1)
	{
		ptx = -125;
	}
	else if (count==2)
	{
		ptx = -100;
	}
	else if (count==3)
	{
		ptx = -75;
	}
	else if (count==4)
	{
		ptx = -50;
	}
	else if (count==5)
	{
		ptx = -25;
	}
	else if (count==6)
	{
		ptx = 0;
	}
	else if (count==7)
	{
		ptx = 25;
	}

	var listBoxData = createResourceList (mainNode.childNodes,pc,pr,ptx,pty,ptw,ptl);
	album.text = this.imageList_xml.firstChild.childNodes[whichalbum].attributes.albumname;
	newsinfo.text = this.imageList_xml.firstChild.childNodes[whichalbum].attributes.newsinfo;
}
function createResourceList(resource_array,noofcolumn,noofrow,thumbxs,thumbys,thumbwidth,thumblength,bigimagewidth) 
{
	_global.noofcolumn = noofcolumn;
	_global.noofrow = noofrow;
	var listData = new DataProviderClass ();
	_global.resourceCount = resource_array.length;
	ofof.text = "Total items: " + resourceCount;
	_global.rcount = resourceCount;

	
	var resource, image, tmb;
	images = new Array();
	infotexts = new Array();
	
	for (var i=currentitem; i<noofcolumn+currentitem; i++)
	{
		if (i < resourceCount)
		{
			nodigits = new String(resourceCount);
			resource = resource_array[i];
			images[i] = resource.attributes.imagename;
			infotexts[i] = resource.attributes.infotext;
			loadme = "news/images/thumbs/"+images[i];
			findme = images[i];
			//whichframe = "frame"+i;
			this.attachMovie("thumbframe","thumbframe"+i,i+1);
			this["thumbframe"+i]._x = ((noofcolumn+currentitem-i - 1) * thumbwidth)+thumbxs;
			this["thumbframe"+i]._y = thumbys;
			createEmptyMovieClip("thumbframein_mc"+i,(i+1)*1000);	
			tw = this["thumbframein_mc"+i]._width;
			th = this["thumbframein_mc"+i]._height;
			this["thumbframein_mc"+i]._x = this["thumbframe"+i]._x+(thumbwidth - tw)/2-20;
			this["thumbframein_mc"+i]._y = this["thumbframe"+i]._y+(thumblength - th)/2-15;
			this["thumbframein_mc"+i].loadMovie(loadme);
			if(currentitem==0)
			{
				//callbig(0);
			}

			this["thumbframe"+i].onPress = function()
			{
				startsubstring = 10;
				endsubstring = startsubstring + nodigits.length;
				largeindex=this._name.substring(startsubstring,endsubstring);
				getURL("news/images/"+images[largeindex],"_blank");
				//callbig(largeindex);
			}
			this["thumbframe"+i]._alpha=100;
			this["thumbframe"+i].onRollOver = function()
			{
				startsubstring = 10;
				endsubstring = startsubstring + nodigits.length;
				largeindex=this._name.substring(startsubstring,endsubstring);
				_root.info.text=infotexts[largeindex];
				this._alpha=0;
			}
			this["thumbframe"+i].onRollOut = function()
			{
				this._alpha=100;
			}
		}
	}
}

function callbig(index)
{
	//filename.text = " "+images[index];
	info.text = infotexts[index];
	imageframe_mc.createEmptyMovieClip("hold",0);
	imageframe_mc.pictoral._width = _global.bigframew + 3;
	imageframe_mc.pictoral._height = _global.bigframeh;
	//imageframe_mc._width = _global.bigframew + 3;
	//imageframe_mc._height = _global.bigframeh;


	my_mcl.loadClip("news/images/"+images[index],this.imageframe_mc.hold);
	imageframe_mc.onPress = function()
	{
		getURL("news/images/"+images[index],"_blank");
	}	

}

setInterval(mousePosition,5);

imageList_xml = new XML ();
imageList_xml.ignoreWhite = true;
imageList_xml.load("news.xml");
imageList_xml.onLoad = function (success) {
	if (success) {
		menulist();
		imageListLoaded(whichalbum);
		}
};

//////////////////////////////////////////
//HERE IS WHERE YOU DECLARE YOUR XML FILE
//imageList_xml.load ("men.xml");
//////////////////////////////////////////

rightbt.onRelease=function()
{

	if(currentitem < resourceCount-noofcolumn)
	{
		currentitem ++;
		imageListLoaded(_global.whichalbum);
		gotoAndPlay(11);
	}
}

leftbt.onRelease=function()
{	if(currentitem > 0)
	{
		currentitem --;
		imageListLoaded(_global.whichalbum);
		gotoAndPlay(2);

	}
	
}
stop();
function menulist()
{
		var albumCountXML = imageList_xml.firstChild.childNodes;
		albumCount = albumCountXML.length - 1;
		param = imageList_xml.firstChild.firstChild;
		albumnamescolor = param.attributes.albumnamescolor;
		for(var tt=1;tt<=albumCount; tt++)
		{
			this.attachMovie("albumnames_mc","alb"+tt,tt*113);
			this["alb"+tt].albumnametxt.text = imageList_xml.firstChild.childNodes[tt].attributes.albumname;
			
			this["alb"+tt].sett = tt;
			this["alb"+tt]._x  =int(param.attributes.albumnamesxs)+150;
			this["alb"+tt]._y  =int(param.attributes.albumnamesys)+(tt*15);
			this["alb"+tt].onPress = function()
			{
				currentitem=0;
				imageListLoaded(this.sett);
				_global.whichalbum = this.sett;
				for (var rr = 0; rr < rcount; rr++)
				{
					this["thumbframe"+rr].removeMovieClip();
					this["thumbframein_mc"+rr].removeMovieClip();
				}
			}
			this["alb"+tt].onRollOver = function()
			{
				this.albumnametxt.textColor = 0xffffff;
			}
			this["alb"+tt].onRollOut = function()
			{
				this.albumnametxt.textColor = albumnamescolor;
			}
			
		}		
}
// sets the x position for the menu to stop and go back to. You may need to adjust these two settings 
var goto = 500;
var backto = 680;

// declares a variable called go which will be used to help create the movement 
var go = 0; 

function mousePosition() {
   // sets the x position for the mouse to activate the menu movement
   if (_xmouse>=500) { //adjust number as necessary 
    	alb1._x = alb1._x+bounce("right");
		alb2._x = alb1._x;
		alb3._x = alb2._x;
      	alb4._x = alb3._x;
		alb5._x = alb4._x;
		alb6._x = alb5._x;
		alb7._x = alb6._x;
		alb8._x = alb7._x;
		alb9._x = alb8._x;
		alb10._x = alb9._x;
      	alb11._x = alb10._x;
      	alb12._x = alb11._x;
      	alb13._x = alb12._x;
      	alb14._x = alb13._x;
		alb15._x = alb14._x;
		alb16._x = alb15._x;
		alb17._x = alb16._x;
		alb18._x = alb17._x;
		alb19._x = alb18._x;
   }
   if (_xmouse<500) { //adjust number as necessary
		alb1._x = alb1._x-bounce("left");
      	alb2._x = alb1._x;
      	alb3._x = alb2._x;
      	alb4._x = alb3._x;
		alb5._x = alb4._x;
		alb6._x = alb5._x;
		alb7._x = alb6._x;
		alb8._x = alb7._x;
		alb9._x = alb8._x;
		      	
		alb10._x = alb9._x;
      	alb11._x = alb10._x;
      	alb12._x = alb11._x;
      	alb13._x = alb12._x;
      	alb14._x = alb13._x;
		alb15._x = alb14._x;
		alb16._x = alb15._x;
		alb17._x = alb16._x;
		alb18._x = alb17._x;
		alb19._x = alb18._x;
   }
}

// this function is called by 'bounce' in the mousePosition function above 
function bounce(leftOrRight) {
   // sets the swing properties
   if (leftOrRight == "right") {
      go = (goto-alb1._x);
      go *= .09;
   }
   if (leftOrRight == "left") {
      go -= (backto-alb1._x);
      go *= .09;
   }
   return go;
}