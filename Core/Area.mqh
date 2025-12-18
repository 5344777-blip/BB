#include <Expert\Expert.mqh>


struct GraphicsSettingsStruct
{
   string _objname;
   color _colorDraw;
   int _widthDraw;
   bool _isDraw;
};


class CArea: public CObject
{
   public: CArea();
   public: CArea(const CArea &area);

   protected: datetime _dtStart;
   public: datetime Start(){return _dtStart;};
   protected: bool _isStart;
   public: bool IsStart(){return _isStart;};

   protected: datetime _dtFinish;
   public: datetime Finish(){return _dtFinish;};
   protected: bool _isFinish;
   public: bool IsFinish(){return _isFinish;};

   protected: datetime _dtSpecial;
   public: datetime Special(){return _dtSpecial;};
   protected: bool _isSpecial;
   public: bool IsSpecial(){return _isSpecial;};

   protected: string _objname;
   public: void SetObjname(const string objname){_objname = objname;};

   protected: color _colorDraw;
   public: void SetColorDraw(const color colorDraw){_colorDraw = colorDraw;}

   public: void SetStart(int shift = 0) {if (_isStart) return;_isStart = true; _dtStart = iTime(Symbol(),_timeFrame,1 + shift);};
   public: void SetFinish(int shift = 0) {if (_isFinish) return;_isFinish = true; _dtFinish = iTime(Symbol(),_timeFrame,1 + shift);};
   public: void SetSpecial(int shift = 0) {if(_isFinish) return; if (_isSpecial) return; _isSpecial = true; _dtSpecial = iTime(Symbol(),_timeFrame,1 + shift);};

   public: void Draw(int shift = 0);
   public: bool Into(int index = 1);
   public: int Length(int shift = 0);
   public: double Height();

   protected: int _widthDraw;
   public: void SetWidthDraw(int widthDraw){_widthDraw = widthDraw;};

   protected: bool _isDraw;
   public: void SetIsDraw(int isDraw){_isDraw = isDraw;};

   public: int IndexHigh();
   public: int IndexLow();
   public: int IndexHighAfterLow();
   public: int IndexHighBeforeLow();
   public: int IndexLowAfterHigh();
   public: int IndexLowBeforeHigh();

   public: ENUM_TIMEFRAMES _timeFrame;

   protected: GraphicsSettingsStruct _graphicsSettingsStruct;
   public: GraphicsSettingsStruct GetGraphicsSettingsStruct(){return _graphicsSettingsStruct;};
};

CArea::CArea()
{
   _dtStart = 0;
   _isStart = false;
   _dtFinish = 0;
   _isFinish = false;
   _dtSpecial = 0;
   _isSpecial = false;
}

CArea::CArea(const CArea &area)
{
   _dtStart = area._dtStart;
   _isStart = area._isStart;
   _dtFinish = area._dtFinish;
   _isFinish = area._isFinish;
   _dtSpecial = area._dtSpecial;
   _isSpecial = area._isSpecial;
   _objname = area._objname;
   _colorDraw = area._colorDraw;
   _widthDraw = area._widthDraw;
   _isDraw = area._isDraw;
}


void CArea::Draw(int shift = 0)
{
   if(!_isStart || !_isDraw) return;
   
   datetime dt1 = _dtStart;
   datetime dt2 = _isFinish ? _dtFinish : iTime(Symbol(),_timeFrame,1 + shift);

   int countBars = Bars(Symbol(),_timeFrame,dt1,dt2);
   int indexStart = iBarShift(Symbol(),_timeFrame,dt2);

   int indexHigh = iHighest(Symbol(),_timeFrame,MODE_HIGH,countBars,indexStart);
   int indexLow = iLowest(Symbol(),_timeFrame,MODE_LOW,countBars,indexStart);

   double high = iHigh(Symbol(),_timeFrame,indexHigh);
   double low = iLow(Symbol(),_timeFrame,indexLow);

   DrawRectangle(dt1,high,dt2,low,_colorDraw,STYLE_SOLID,_objname + TimeToString(dt1),_widthDraw);

   if(_isSpecial)
   {
      DrawRectangle(_dtSpecial,high,_dtSpecial,low,_colorDraw,STYLE_DASH,_objname + TimeToString(_dtSpecial),_widthDraw);
   }
}

double CArea::Height()
{
   if(!_isStart) return 0;

   datetime dt1 = _dtStart;
   datetime dt2 = _isFinish ? _dtFinish : iTime(Symbol(),_timeFrame,1);

   int countBars = Bars(Symbol(),_timeFrame,dt1,dt2);
   int indexStart = iBarShift(Symbol(),_timeFrame,dt2);

   int indexHigh = iHighest(Symbol(),_timeFrame,MODE_HIGH,countBars,indexStart);
   int indexLow = iLowest(Symbol(),_timeFrame,MODE_LOW,countBars,indexStart);

   double high = iHigh(Symbol(),_timeFrame,indexHigh);
   double low = iLow(Symbol(),_timeFrame,indexLow);

   return high - low;
}

bool CArea::Into(int index = 1)
{
   if (!_isStart) return false;
   datetime dtStop = _isFinish ? _dtFinish : iTime(Symbol(),_timeFrame,1);

   return iTime(Symbol(),_timeFrame,index) <= dtStop && iTime(Symbol(),_timeFrame,index) >= _dtStart;
}

int CArea::Length(int shift = 0)
{
   if(!_isStart) return 0;

   datetime dtStop = _isFinish ? _dtFinish : iTime(Symbol(),_timeFrame,1 + shift);
   return Bars(Symbol(),_timeFrame,_dtStart,dtStop);
}

int CArea::IndexHigh()
{
   datetime dtStopFind = _isFinish ? _dtFinish : iTime(_Symbol,_timeFrame,1);
   int count = Bars(_Symbol,_timeFrame,_dtStart,dtStopFind);
   int indexStopFind = iBarShift(_Symbol,_timeFrame,dtStopFind);
   return iHighest(_Symbol,_timeFrame,MODE_HIGH,count,indexStopFind);
}

int CArea::IndexLow()
{
   datetime dtStopFind = _isFinish ? _dtFinish : iTime(_Symbol,_timeFrame,1);
   int count = Bars(_Symbol,_timeFrame,_dtStart,dtStopFind);
   int indexStopFind = iBarShift(_Symbol,_timeFrame,dtStopFind);
   return iLowest(_Symbol,_timeFrame,MODE_LOW,count,indexStopFind);
}

int CArea::IndexHighBeforeLow()
{
   int indexLow = IndexLow();
   int count = Bars(_Symbol,_timeFrame,_dtStart,iTime(_Symbol,_timeFrame,indexLow));
   int indexHigh = iHighest(_Symbol,_timeFrame,MODE_HIGH,count,indexLow);

   return indexHigh;
}

int CArea::IndexLowBeforeHigh()
{
   int indexHigh = IndexHigh();
   int count = Bars(_Symbol,_timeFrame,_dtStart,iTime(_Symbol,_timeFrame,indexHigh));
   int indexLow = iLowest(_Symbol,_timeFrame,MODE_LOW,count,indexHigh);

   return indexLow;
}

int CArea::IndexHighAfterLow()
{
   datetime dtFinish = _isFinish ? _dtFinish : iTime(Symbol(),_timeFrame,1);
   int indexLow = IndexLow();
   int count = Bars(_Symbol,_timeFrame,iTime(_Symbol,_timeFrame,indexLow),dtFinish);
   int indexFinish = Bars(_Symbol,_timeFrame,dtFinish,iTime(_Symbol,_timeFrame,1));
   int indexHigh = iHighest(_Symbol,_timeFrame,MODE_HIGH,count - 1,indexFinish);

   return indexHigh;
}

int CArea::IndexLowAfterHigh()
{
   datetime dtFinish = _isFinish ? _dtFinish : iTime(Symbol(),_timeFrame,1);
   int indexHigh = IndexHigh();
   int count = Bars(_Symbol,_timeFrame,iTime(_Symbol,_timeFrame,indexHigh),dtFinish);
   int indexFinish = Bars(_Symbol,_timeFrame,dtFinish,iTime(_Symbol,_timeFrame,1));
   int indexLow = iLowest(_Symbol,_timeFrame,MODE_LOW,count - 1,indexFinish);

   return indexLow;
}
