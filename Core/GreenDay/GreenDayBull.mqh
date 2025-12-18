//+------------------------------------------------------------------+
//|                                                 GreenDayBull.mqh |
//+------------------------------------------------------------------+
//|                                                                  |
//|                                    Copyright 2019, StabilityAlgo |
//|                                                                  |
//+------------------------------------------------------------------+
#property copyright "StabilityAlgo"
#property link      ""
#property version   "1.00"
#include <Expert\Expert.mqh>
#include <Math\Stat\Normal.mqh>

#include "GreenDay.mqh"
#include "..\..\Helpers\HelperArgument.mqh"

class CGreenDayBull : public CGreenDay
{
   public:
      CGreenDayBull(const CGreenDayBull &greenDay);
      double GetStrengDay() const { return strengDay; };
      //---функция силы, если день не начался то ноль, если день закончился или еще идет то силу дня
      double Streng();

      //---функция силы, если день не начался то ноль, если день закончился или еще идет то силу 
      //---от начала дня(от первого пробития)до смещения
      double Streng(int shift,ENUM_TIMEFRAMES tf,color clr,int offset,string prefixc);
      //double Streng(ENUM_TIMEFRAMES tf,color clr,int offset,string prefixc);

      double StrengDay(ENUM_TIMEFRAMES tf,color clr,int offset,string prefixc);



      CGreenDayBull(CCustomBB *BB,CiCustom *ATR,int _countOver,int _countUnder,int _distance,color _clr,string _patternsName,bool isDraw=true,int widthDraw = 1);
      CGreenDayBull();
      ~CGreenDayBull();
      
      virtual void Calculation(int shift);//нужно для определения зеленных дней до запуска эксперта
      virtual void Calculation(void){Calculation(0);};

      virtual double H1(int shift = 0);
      virtual double H2(int shift = 0);
      int IndexLowAfterHigh();
      double RSIBullS1(bool isDraw = false,color clr = clrGreen,int offset = 230,string prefixc = "RSIBullS1");
      double RSIBearS2(bool isDraw = false,color clr = clrGreen,int offset = 260,string prefixc = "RSIBearS2");
      double RSIBullS1M5(bool isDraw = false,color clr = clrGreen,int offset = 230,string prefixc = "RSIBullS1M5");
      double RSIBearS2M5(bool isDraw = false,color clr = clrGreen,int offset = 260,string prefixc = "RSIBearS2M5");
      double StrengBullS1(bool isDraw = false,color clr = clrGreen,int offset = 330,string prefixc = "StrengBullS1");
      double StrengBearS2(bool isDraw = false,color clr = clrGreen,int offset = 360,string prefixc = "StrengBearS2");
      double StrengBullS1M5(bool isDraw = false,color clr = clrGreen,int offset = 330,string prefixc = "StrengBullS1M5");
      double StrengBearS2M5(bool isDraw = false,color clr = clrGreen,int offset = 360,string prefixc = "StrengBearS2M5");
      int BarsBullH1();
      int BarsBullH2();
};


CGreenDayBull::CGreenDayBull(CCustomBB *BB,CiCustom *ATR,int _countOver,int _countUnder,int _distance,color _clr,string _patternsName, bool isDraw=true,int widthDraw = 1)
{
   m_BB = BB;
   m_ATR = ATR;
   distance = _distance;
   countOver = _countOver;
   countUnder = _countUnder;
   drawColor = _clr;
   patternsName = _patternsName;
   objname = patternsName;
   
   currentCountOver = 0;
   currentCountUnder = 0;
   isPenetraition = false;
   isStart = false;
   isFinish = false;
   
   drawInfo = isDraw;

   dtPenetraition = 0;
   dtStartGreenDay = 0;
   dtStopGreenDay = 0;

   _timeframe = m_BB.Period();
   _widthDraw = widthDraw;
   _isDraw = isDraw;
}


CGreenDayBull::CGreenDayBull()
{
}


CGreenDayBull::~CGreenDayBull()
{
}


CGreenDayBull::CGreenDayBull(const CGreenDayBull &greenDay):
CGreenDay(greenDay)
{
}


void CGreenDayBull::Calculation(int shift)
{
   if(iTime(Symbol(),_timeframe,shift) == _dtLastRefresh)
      return;

   _dtLastRefresh = iTime(Symbol(),_timeframe,shift);

   if(isFinish)
   {
      return;
   }

   int shiftDay = 1 + iBarShift(_Symbol, PERIOD_D1, iTime(_Symbol, _timeframe, 1 + shift));
   double close = iClose(Symbol(),_timeframe,shift + 1);
   double upper = m_BB.Upper(shift + 1);
   double point = PointATR(distance,shiftDay);
   if(iClose(Symbol(),_timeframe,shift + 1) - m_BB.Upper(shift + 1) >= PointATR(distance,shiftDay))
   {
      currentCountOver++;
      if(!isPenetraition)
      {
         dtPenetraition = iTime(Symbol(),_timeframe,shift + 1);
         isPenetraition = true;
      }
   }
   
   bool isFiveCandleUnder = true;
   
   for(int i = 1; i <= countUnder;i++)
   {
      if(iClose(Symbol(),_timeframe,shift + i) > m_BB.Upper(shift + i))
      {
         isFiveCandleUnder = false;
      }  
   }
   
   if(isFiveCandleUnder)
   {  
      if(isStart)
      {
         dtStopGreenDay = iTime(Symbol(),_timeframe,shift + 1);
         isFinish = true;
         StrengDay(_timeframe,clrGoldenrod, - 500,"StrGreenDay");
      }
      if(!isStart)
      {
         currentCountOver = 0;
         isPenetraition = false;
      }
   }
   
   if(currentCountOver == countOver && !isStart)
   {
      isStart = true;
      dtStartGreenDay = iTime(Symbol(),_timeframe,shift + 1);
   }
   
   if(isStart)
   {
      Draw(shift);
   }
}


double CGreenDayBull::Streng(int shift,ENUM_TIMEFRAMES tf,color clr,int offset,string prefixc)
{
      return 0;
}


double CGreenDayBull::StrengDay(ENUM_TIMEFRAMES tf,color clr,int offset,string prefixc)
{   
   int indexStop = isFinish ? Bars(Symbol(),PERIOD_M15,dtStopGreenDay,iTime(Symbol(),PERIOD_M15,1)) : 1;
   
   return Streng(indexStop,tf,clr,offset,prefixc);
}


double CGreenDayBull::H1(int shift = 0)
{
   int indexPenetration = Bars(Symbol(),_timeframe,dtPenetraition,iTime(Symbol(),_timeframe,1 + shift));

   datetime stopDT = isFinish ? dtStopGreenDay : iTime(Symbol(),_timeframe,1 + shift);
   int countBarsDay = Bars(Symbol(),_timeframe,dtPenetraition,stopDT);

   double result = INT_MIN;

   double closeBars[];
   CopyClose(Symbol(),_timeframe,indexPenetration - countBarsDay + 1,countBarsDay,closeBars);

   double highBars[];
   CopyHigh(Symbol(),_timeframe,indexPenetration - countBarsDay + 1,countBarsDay,highBars);

   for(int i = 0; i < countBarsDay; i++)
   {
      result = MathMax(result,(highBars[i] + closeBars[i]) / 2);
   }

   return result - m_BB.Upper(indexPenetration + shift);
}


double CGreenDayBull::H2(int shift = 0)
{
   int indexPenetration = Bars(Symbol(),_timeframe,dtPenetraition,iTime(Symbol(),_timeframe,1 + shift));
   datetime stopDT = isFinish ? dtStopGreenDay : iTime(Symbol(),_timeframe,1 + shift);
   int countBarsDay = Bars(Symbol(),_timeframe,dtPenetraition,stopDT);

   double high = INT_MIN;
   int indexHigh = 0;

   double closeBars[];
   CopyClose(Symbol(),_timeframe,indexPenetration - countBarsDay + 1,countBarsDay,closeBars);

   double highBars[];
   CopyHigh(Symbol(),_timeframe,indexPenetration - countBarsDay + 1,countBarsDay,highBars);

   for(int i = 0; i < countBarsDay; i++)
   {
      if(high < (highBars[i] + closeBars[i]) / 2)
      {
         high = (highBars[i] + closeBars[i]) / 2;
         indexHigh = i;
      }
   }

   double lowBars[];
   CopyLow(Symbol(),_timeframe,indexPenetration - countBarsDay + 1,countBarsDay,lowBars);

   double low = INT_MAX;

   for(int i = indexHigh; i < countBarsDay; i++)
   {
      low = MathMin(low,(closeBars[i] + lowBars[i]) / 2);
   }

   return high - low;
}


int CGreenDayBull::IndexLowAfterHigh()
{
   int indexHigh = IndexHigh();
   int count = Bars(Symbol(),_timeframe,iTime(Symbol(),_timeframe,indexHigh),dtStopGreenDay);
   int indexFinish = Bars(Symbol(),_timeframe,dtStopGreenDay,iTime(Symbol(),_timeframe,1));
   int indexLow = iLowest(Symbol(),_timeframe,MODE_LOW,count,indexFinish);

   return indexLow;
}


double CGreenDayBull::RSIBullS1(bool isDraw = false,color clr = clrGreen,int offset = 230,string prefixc = "RSIBullS1")
{
   if (!isFinish) return 0;

   int shift = IndexHigh();
   int period = IndexPenetration() - IndexHigh() + 1;

   double result = RSIBullWithSearchFirstBar(period,shift,isDraw,clr,offset,prefixc);

   return result;
}


double CGreenDayBull::RSIBearS2(bool isDraw = false,color clr = clrGreen,int offset = 260,string prefixc = "RSIBearS2")
{
   if (!isFinish) return 0;

   int shift = IndexLowAfterHigh();
   int period = IndexHigh() - IndexLowAfterHigh() + 1;

   double result = RSIBearWithSearchFirstBar(period,shift,isDraw,clr,offset,prefixc);

   return result;
}


double CGreenDayBull::RSIBullS1M5(bool isDraw = false,color clr = clrGreen,int offset = 230,string prefixc = "RSIBullS1M5")
{
   if (!isFinish) return 0;

   int shift = IndexHigh();
   int period = IndexPenetration () - IndexHigh() + 1;

   double result = RSIBullWithSearchFirstBarM5(period,shift,isDraw,clr,offset,prefixc);

   return result;
}


double CGreenDayBull::RSIBearS2M5(bool isDraw = false,color clr = clrGreen,int offset = 260,string prefixc = "RSIBearS2M5")
{
   if (!isFinish) return 0;

   int shift = IndexLowAfterHigh();
   int period = IndexHigh() - IndexLowAfterHigh() + 1;

   double result = RSIBearWithSearchFirstBarM5(period,shift,isDraw,clr,offset,prefixc);

   return result;
}


double CGreenDayBull::StrengBullS1(bool isDraw = false,color clr = clrGreen,int offset = 330,string prefixc = "StrengBullS1")
{
   if (!isFinish) return 0;

   int shift = IndexHigh();
   int period = IndexPenetration() - IndexHigh() + 1;

   double result = StrengBullWithSearchFirstBar(period,shift,isDraw,clr,offset,prefixc);

   return result;
}


double CGreenDayBull::StrengBearS2(bool isDraw = false,color clr = clrGreen,int offset = 360,string prefixc = "StrengBearS2")
{
   if (!isFinish) return 0;

   int shift = IndexLowAfterHigh();
   int period = IndexHigh() - IndexLowAfterHigh() + 1;

   double result = StrengBearWithSearchFirstBar(period,shift,isDraw,clr,offset,prefixc);

   return result;
}


double CGreenDayBull::StrengBullS1M5(bool isDraw = false,color clr = clrGreen,int offset = 330,string prefixc = "StrengBullS1M5")
{
   if (!isFinish) return 0;

   int shift = IndexHigh();
   int period = IndexPenetration() - IndexHigh() + 1;

   double result = StrengBullWithSearchFirstBarM5(period,shift,isDraw,clr,offset,prefixc);

   return result;
}


double CGreenDayBull::StrengBearS2M5(bool isDraw = false,color clr = clrGreen,int offset = 360,string prefixc = "StrengBearS2M5")
{
   if (!isFinish) return 0;

   int shift = IndexLowAfterHigh();
   int period = IndexHigh() - IndexLowAfterHigh() + 1;

   double result = StrengBearWithSearchFirstBarM5(period,shift,isDraw,clr,offset,prefixc);

   return result;
}


int CGreenDayBull::BarsBullH1()
{
   int result = IndexPenetration() - IndexHigh() + 1;

   return result;
}


int CGreenDayBull::BarsBullH2()
{
   int result = IndexHigh() - IndexLowAfterHigh() + 1;

   return result;
}
