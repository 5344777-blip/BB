//+------------------------------------------------------------------+
//|                                          GreenDayParentClass.mqh |
//+------------------------------------------------------------------+
//|                                                                  |
//|                                    Copyright 2019, StabilityAlgo |
//|                                                                  |
//+------------------------------------------------------------------+
#property copyright "StabilityAlgo"
#property link      ""
#property version   "1.00"
#include <Expert\Expert.mqh>
#include "..\..\Helpers\HelperDraw.mqh"
#include "..\..\Helpers\HelperTime.mqh"
#include "..\..\Wraps\CustomBB.mqh"
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+

class CGreenDay : public CObject
{
   public:
      CGreenDay(const CGreenDay &greenDay);
      CCustomBB *m_BB;//ссылка на индикатор BB
      CiCustom *m_ATR;//ссылка на индикатор ATR

      void Draw();
      void Draw(int shift);
      void DrawCountCandles();
      void DrawCountCandles(color clr);
      virtual double ZStrFromPenetrationToPeak();

      datetime dtPenetraition;
      datetime dtStartGreenDay;
      datetime dtStopGreenDay;
      int currentCountUnder;
      int currentCountOver;
      bool isPenetraition;
      bool isStart;
      bool isFinish;

      int countUnder;
      int countOver;
      int distance;  //расстояние в point(наших point, т.е. количество тысячных долей) от нижнее BB / верхнее BB до закрытия свечи

      color drawColor;//каким цветом обводим рамку
      string patternsName;
      string objname;

      double strengDay;// по завершению дня сюда запишем силу

      bool GetIsFinish() {return isFinish;};
      bool GetIsStart(){return isStart;};

      bool drawInfo;

      void GetDraw() {Draw();};

      int GetCountBars(int shift);
      int GetCountBars(void);

      double High();
      double Low();
      int IndexLow();
      int IndexHigh();

      double GetLow(int shift);
      double GetLow();
      double GetHigh(int shift);
      double GetHigh();
      int GetIndexLow(int shift);
      int GetIndexLow();
      int GetIndexHigh(int shift);
      int GetIndexHigh();

      int indexPerWeek;
      int GetIndexPerWeek;

      int isRecognizePenetrationDown (datetime day);
      int isRecognizeStart (datetime day); 

      datetime GetDtStart() const { return dtStartGreenDay; };
      datetime GetDtFinish() const { return dtStopGreenDay; };
      datetime GetDtPenetraition() const { return dtPenetraition; };

      int IndexStart(){ return iBarShift (Symbol(), _timeframe, dtStartGreenDay);};
      int IndexPenetration () { return iBarShift (Symbol(), _timeframe, dtPenetraition); };
      int IndexStop () { return iBarShift (Symbol(), _timeframe, dtStopGreenDay); };

      double GetStrengDay() const { return strengDay; };
      virtual double Streng();
      virtual double Streng(int shift,ENUM_TIMEFRAMES tf,color clr,int offset,string prefixc);
      double StrengDay(ENUM_TIMEFRAMES tf,color clr,int offset,string prefixc);

      CGreenDay(CCustomBB *BB,CiCustom *ATR,int _countUnder,int _countOver,int _distance,color _clr,string _patternsName,bool isDraw=true,int widthDraw = 1);
      CGreenDay();
      ~CGreenDay();

      virtual void Calculation(){}; //выполнять каждую новую свечу
      virtual void Calculation(int shift){}; //нужно для определения зеленных дней до запуска эксперта
      virtual double AmpFromPenetration(){return 0;};
       //--- доступ к данным индикаторов

      double ATR(const int index) const{return(m_ATR.GetData(0,index));}

      int GetTrueCountBars();
      int GetTrueIndexLow();
      double GetTrueLow();

   public: void MakeFictitious();
   protected: ENUM_TIMEFRAMES _timeframe;
   protected: datetime _dtLastRefresh;
   protected: int _widthDraw;
   public: int WidthDraw(){return _widthDraw;};

   protected: bool _isDraw;
   public: bool IsDraw(){return _isDraw;};
   public: double Height(int shift = 0);
};

CGreenDay::CGreenDay(){}

CGreenDay::CGreenDay(CCustomBB *BB, CiCustom *ATR, int _countUnder,int _countOver,int _distance,color _drawColor,string _patternsName, bool isDraw=true,int widthDraw = 1)
{
   m_BB = BB;
   m_ATR = ATR;
   distance = _distance;
   countOver = _countOver;
   countUnder = _countUnder;
   drawColor = _drawColor;
   patternsName = _patternsName;
   objname = patternsName;
   
   currentCountOver = 0;
   currentCountUnder = 0;
   isPenetraition = false;
   isStart = false;
   isFinish = false;
   
   drawInfo = isDraw;
   _dtLastRefresh = 0;
   _widthDraw = widthDraw;
   _isDraw = isDraw;

   _timeframe = m_BB.Period();
}

CGreenDay::~CGreenDay(){}

void CGreenDay::MakeFictitious()
{
   isPenetraition = true;
   isStart = true;
   isFinish = true;
   dtStopGreenDay = 0;
   dtStartGreenDay = 0;
   dtPenetraition = 0;
}


void CGreenDay::DrawCountCandles(color clr)
{
   if (drawInfo) DrawNumber (0, _timeframe, clr, 200, "CountCandles:" + IntegerToString(GetCountBars()), TimeToString(dtStartGreenDay)); 
}

void CGreenDay::DrawCountCandles()
{ 
   if (drawInfo) DrawNumber (0, _timeframe, clrOrangeRed, 400, "CountCandles:" + IntegerToString(GetCountBars()), TimeToString(dtStartGreenDay)); 
}

int CGreenDay::GetCountBars(int shift)
   { return ( Bars ( Symbol(),_timeframe,dtPenetraition,iTime(Symbol(),_timeframe,shift + 1) ) ); }
   
int CGreenDay::GetCountBars(void)
   { return GetCountBars(0); }
   
int CGreenDay::GetIndexLow(int shift)
   { return ( iLowest ( Symbol(),_timeframe,MODE_LOW,GetCountBars(shift),shift + 1 ) ); }

int CGreenDay::GetIndexLow(void)
   { return GetIndexLow(0); }
   
int CGreenDay::GetIndexHigh(int shift)
   { return ( iHighest ( Symbol(),_timeframe,MODE_HIGH,GetCountBars(shift),shift + 1 ) ); }

int CGreenDay::GetIndexHigh(void)
   { return GetIndexHigh(0); }
   
double CGreenDay::GetLow(int shift)
   { return (iLow (Symbol(),_timeframe, GetIndexLow(shift)) ); }
   
double CGreenDay::GetLow()
   { return GetLow(0); }


double CGreenDay::GetHigh(int shift)
{ 
   return (iHigh (Symbol(),_timeframe, GetIndexHigh(shift) ) ); 
}



double CGreenDay::GetHigh()
   { return GetHigh(0); }

void CGreenDay::Draw(int shift)
{
   if(!_isDraw) return;

   objname = patternsName + TimeToString(dtPenetraition);

   //DrawCountCandles();

   int countBars = GetCountBars(shift);     
   int indexHigh = GetIndexHigh(shift);
   int indexLow = GetIndexLow(shift);

   double high = GetHigh(shift);
   double low = GetLow(shift);

   datetime dt1;
   if(dtStopGreenDay > 0)
      dt1 = dtStopGreenDay;
   else
      dt1 = iTime(Symbol(),_timeframe,shift + 1);

   DrawRectangle(dt1,low,dtPenetraition,high,drawColor,STYLE_SOLID,objname,_widthDraw);

   string start = patternsName + TimeToString(dtStartGreenDay);
   DrawRectangle(dtPenetraition,low,dtStartGreenDay,high,drawColor,STYLE_DASH,start,_widthDraw);
}

void CGreenDay::Draw()
{
   Draw(0);
}

double CGreenDay::StrengDay(ENUM_TIMEFRAMES tf,color clr,int offset,string prefixc)
{
   int indexStop = isFinish ? Bars(Symbol(),_timeframe,dtStopGreenDay,iTime(Symbol(),_timeframe,1)) : 1;
   
   return Streng(indexStop,tf,clr,offset,prefixc);
}

double CGreenDay::Low()
{
   int count = Bars(Symbol(),_timeframe,dtPenetraition,dtStopGreenDay);
   int indexFinish = Bars(Symbol(),_timeframe,dtStopGreenDay,iTime(Symbol(),_timeframe,1));
   double lowGreenDay = iLow(Symbol(),_timeframe,iLowest(Symbol(),_timeframe,MODE_LOW,count,indexFinish));

   return lowGreenDay;
}

double CGreenDay::High()
{
   int count = Bars(Symbol(),_timeframe,dtPenetraition,dtStopGreenDay);
   int indexFinish = Bars(Symbol(),_timeframe,dtStopGreenDay,iTime(Symbol(),_timeframe,1));
   double highGreenDay = iHigh(Symbol(),_timeframe,iHighest(Symbol(),_timeframe,MODE_HIGH,count,indexFinish));

   return highGreenDay;
}

int CGreenDay::IndexLow()
{
   int count = Bars(Symbol(),_timeframe,dtPenetraition,dtStopGreenDay);
   int indexPenetration = Bars(Symbol(),_timeframe,dtPenetraition,iTime(Symbol(),_timeframe,1));
   int indexFinish = Bars(Symbol(),_timeframe,dtStopGreenDay,iTime(Symbol(),_timeframe,1));
   return iLowest(Symbol(),_timeframe,MODE_LOW,count,indexFinish);
}

int CGreenDay::IndexHigh()
{
   int count = Bars(Symbol(),_timeframe,dtPenetraition,dtStopGreenDay);
   int indexPenetration = Bars(Symbol(),_timeframe,dtPenetraition,iTime(Symbol(),_timeframe,1));
   int indexFinish = Bars(Symbol(),_timeframe,dtStopGreenDay,iTime(Symbol(),_timeframe,1));
   return iHighest(Symbol(),_timeframe,MODE_HIGH,count,indexFinish);
}

CGreenDay::CGreenDay(const CGreenDay &greenDay)
{
   m_BB = greenDay.m_BB;
   m_ATR = greenDay.m_ATR;
   distance = greenDay.distance;
   countOver = greenDay.countOver;
   countUnder = greenDay.countUnder;
   drawColor = greenDay.drawColor;
   patternsName = greenDay.patternsName;
   objname = greenDay.patternsName;

   currentCountOver = greenDay.currentCountOver;
   currentCountUnder = greenDay.currentCountUnder;
   isPenetraition = greenDay.isPenetraition;
   isStart = greenDay.isStart;
   isFinish = greenDay.isFinish;

   drawInfo = greenDay.drawInfo;
   dtStopGreenDay = greenDay.dtStopGreenDay;
   dtStartGreenDay = greenDay.dtStartGreenDay;
   dtPenetraition = greenDay.dtPenetraition;
   _timeframe = greenDay._timeframe;

   _widthDraw = greenDay._widthDraw;
   _isDraw = greenDay._isDraw;

   _timeframe = greenDay._timeframe;
}

int CGreenDay::GetTrueCountBars()
{
   return Bars(Symbol(),_timeframe,dtPenetraition,isFinish ? dtStopGreenDay : iTime(Symbol(),_timeframe,1));
}

int CGreenDay::GetTrueIndexLow()
{
   int indexStart = isFinish ? Bars(Symbol(),_timeframe,dtStopGreenDay, 1) : 1;
   return iLowest(Symbol(),_timeframe,MODE_LOW,GetTrueCountBars(),indexStart);
}

double CGreenDay::GetTrueLow()
{
   return iLow(Symbol(),_timeframe,GetTrueIndexLow());
}


double CGreenDay::Height(int shift = 0)
{
   if(!isStart) return 0;

   datetime dt1 = dtPenetraition;
   datetime dt2 = isFinish ? dtStopGreenDay : iTime(Symbol(),_timeframe,1 + shift);

   int countBars = Bars(Symbol(),_timeframe,dt1,dt2);
   int indexStart = iBarShift(Symbol(),_timeframe,dt2);

   int indexHigh = iHighest(Symbol(),_timeframe,MODE_HIGH,countBars,indexStart);
   int indexLow = iLowest(Symbol(),_timeframe,MODE_LOW,countBars,indexStart);

   double high = iHigh(Symbol(),_timeframe,indexHigh);
   double low = iLow(Symbol(),_timeframe,indexLow);

   return high - low;
}
