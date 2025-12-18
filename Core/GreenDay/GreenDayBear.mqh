//+------------------------------------------------------------------+
//|                                                 GreenDayBear.mqh |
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

class CGreenDayBear : public CGreenDay
{
   public:
      CGreenDayBear(const CGreenDayBear &greenDay);
      double GetStrengDay() const { return strengDay; };
      //---функция силы, если день не начался то ноль, если день закончился или еще идет то силу дня
      double Streng();
      
      //---функция силы, если день не начался то ноль, если день закончился или еще идет то силу 
      //---от начала дня(от первого пробития)до смещения
      double Streng(int shift,ENUM_TIMEFRAMES tf,color clr,int offset,string prefixc);
      //double Streng(ENUM_TIMEFRAMES tf,color clr,int offset,string prefixc);
      
      double StrengDay(ENUM_TIMEFRAMES tf,color clr,int offset,string prefixc);



      CGreenDayBear();
      CGreenDayBear(CCustomBB *BB,CiCustom *ATR,int _countUnder,int _countOver,int _distance,color _drawColor,string _patternsName,bool isDraw=true,int widthDraw = 1);
      ~CGreenDayBear();
      
      virtual void Calculation(int shift);//нужно для определения зеленных дней до запуска эксперта
      virtual void Calculation(void){Calculation(0);};

      virtual double H1(int shift = 0);
      virtual double H2(int shift = 0);
      int IndexHighAfterLow();
      double RSIBearS1(bool isDraw = false,color clr = clrGreen,int offset = 230,string prefixc = "RSIBearS1");
      double RSIBullS2(bool isDraw = false,color clr = clrGreen,int offset = 260,string prefixc = "RSIBullS2");
      double RSIBearS1M5(bool isDraw = false,color clr = clrGreen,int offset = 230,string prefixc = "RSIBearS1M5");
      double RSIBullS2M5(bool isDraw = false,color clr = clrGreen,int offset = 260,string prefixc = "RSIBullS2M5");
      double StrengBearS1(bool isDraw = false,color clr = clrGreen,int offset = 330,string prefixc = "StrengBearS1");
      double StrengBullS2(bool isDraw = false,color clr = clrGreen,int offset = 360,string prefixc = "StrengBullS2");
      double StrengBearS1M5(bool isDraw = false,color clr = clrGreen,int offset = 330,string prefixc = "StrengBearS1M5");
      double StrengBullS2M5(bool isDraw = false,color clr = clrGreen,int offset = 360,string prefixc = "StrengBullS2M5");
      int BarsBearH1();
      int BarsBearH2();
};


CGreenDayBear::CGreenDayBear(CCustomBB *BB,CiCustom *ATR,int _countOver,int _countUnder,int _distance,color _clr,string _patternsName,bool isDraw=true,int widthDraw = 1)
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


CGreenDayBear::CGreenDayBear()
{
}


CGreenDayBear::~CGreenDayBear()
{
}


CGreenDayBear::CGreenDayBear(const CGreenDayBear &greenDay):
CGreenDay(greenDay)
{
}


void CGreenDayBear::Calculation(int shift)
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
   double lower = m_BB.Lower(shift + 1);
   double point = PointATR(distance,shiftDay);
   if(m_BB.Lower(shift + 1) - iClose(Symbol(),_timeframe,shift + 1) >= PointATR(distance,shiftDay))
   {
      currentCountUnder++;
      if(!isPenetraition)
      {
         dtPenetraition = iTime(Symbol(),_timeframe,shift + 1);
         isPenetraition = true;
      }
   }
   
   bool isFiveCandleOver = true;
   
   for(int i = 1; i <= countOver;i++)
   {
      if(iClose(Symbol(),_timeframe,shift + i) < m_BB.Lower(shift + i))
      {
         isFiveCandleOver = false;
      }  
   }
   
   if(isFiveCandleOver)
   {  
      if(isStart)
      {
         dtStopGreenDay = iTime(Symbol(),_timeframe,shift + 1);
         isFinish = true;
         StrengDay(_timeframe,clrGoldenrod, - 500,"StrGreenDay");
      }
      if(!isStart)
      {
         currentCountUnder = 0;
         isPenetraition = false;
      }
   }
   
   if(currentCountUnder == countUnder && !isStart)
   {
      isStart = true;
      dtStartGreenDay = iTime(Symbol(),_timeframe,shift + 1);
   }
   
   if(isStart)
   {
      Draw(shift);
   }
}


double CGreenDayBear::Streng(int shift,ENUM_TIMEFRAMES tf,color clr,int offset,string prefixc)
{
   return 0;
}


double CGreenDayBear::StrengDay(ENUM_TIMEFRAMES tf,color clr,int offset,string prefixc)
{
   int indexStop = isFinish ? Bars(Symbol(),PERIOD_H1,dtStopGreenDay,iTime(Symbol(),PERIOD_H1,1)) : 1;
   
   return Streng(indexStop,tf,clr,offset,prefixc);
}


double CGreenDayBear::H1(int shift = 0)
{
   int indexPenetration = Bars(Symbol(),_timeframe,dtPenetraition,iTime(Symbol(),_timeframe,1 + shift));
   datetime stopDT = isFinish ? dtStopGreenDay : iTime(Symbol(),_timeframe,1 + shift);
   int countBarsDay = Bars(Symbol(),_timeframe,dtPenetraition,stopDT);

   double result = INT_MAX;

   double closeBars[];
   CopyClose(Symbol(),_timeframe,indexPenetration - countBarsDay + 1,countBarsDay,closeBars);

   double lowBars[];
   CopyLow(Symbol(),_timeframe,indexPenetration - countBarsDay + 1,countBarsDay,lowBars);

   for(int i = 0; i < countBarsDay; i++)
   {
      result = MathMin(result,(closeBars[i] + lowBars[i]) / 2);
   }

   return m_BB.Lower(indexPenetration + shift) - result;
}


double CGreenDayBear::H2(int shift = 0)
{
   int indexPenetration = Bars(Symbol(),_timeframe,dtPenetraition,iTime(Symbol(),_timeframe,1 + shift));
   datetime stopDT = isFinish ? dtStopGreenDay : iTime(Symbol(),_timeframe,1 + shift);
   int countBarsDay = Bars(Symbol(),_timeframe,dtPenetraition,stopDT);

   double low = INT_MAX;
   int indexLow = 0;

   double closeBars[];
   CopyClose(Symbol(),_timeframe,indexPenetration - countBarsDay + 1,countBarsDay,closeBars);

   double lowBars[];
   CopyLow(Symbol(),_timeframe,indexPenetration - countBarsDay + 1,countBarsDay,lowBars);

   for(int i = 0; i < countBarsDay; i++)
   {
      if(low > (closeBars[i] + lowBars[i]) / 2)
      {
         low = (closeBars[i] + lowBars[i]) / 2;
         indexLow = i;
      }
   }

   double high = INT_MIN;

   double highBars[];
   CopyHigh(Symbol(),_timeframe,indexPenetration - countBarsDay + 1,countBarsDay,highBars);

   for(int i = indexLow; i < countBarsDay; i++)
   {
      high = MathMax(high,(highBars[i] + closeBars[i]) / 2);
   }

   return high - low;
}


int CGreenDayBear::IndexHighAfterLow()
{
   int indexLow = IndexLow();
   int count = Bars(Symbol(),_timeframe,iTime(Symbol(),_timeframe,indexLow),dtStopGreenDay);
   int indexFinish = Bars(Symbol(),_timeframe,dtStopGreenDay,iTime(Symbol(),_timeframe,1));
   int indexHigh = iHighest(Symbol(),_timeframe,MODE_HIGH,count,indexFinish);

   return indexHigh;
}


double CGreenDayBear::RSIBearS1(bool isDraw = false,color clr = clrGreen,int offset = 230,string prefixc = "RSIBearS1")
{
   if (!isFinish) return 0;

   int shift = IndexLow();
   int period = IndexPenetration() - IndexLow() + 1;

   double result = RSIBearWithSearchFirstBar(period,shift,isDraw,clr,offset,prefixc);

   return result;
}


double CGreenDayBear::RSIBullS2(bool isDraw = false,color clr = clrGreen,int offset = 260,string prefixc = "RSIBullS2")
{
   if (!isFinish) return 0;

   int shift = IndexHighAfterLow();
   int period = IndexLow() - IndexHighAfterLow() + 1;

   double result = RSIBullWithSearchFirstBar(period,shift,isDraw,clr,offset,prefixc);

   return result;
}


double CGreenDayBear::RSIBearS1M5(bool isDraw = false,color clr = clrGreen,int offset = 230,string prefixc = "RSIBearS1M5")
{
   if (!isFinish) return 0;

   int shift = IndexLow();
   int period = IndexPenetration() - IndexLow() + 1;

   double result = RSIBearWithSearchFirstBarM5(period,shift,isDraw,clr,offset,prefixc);

   return result;
}


double CGreenDayBear::RSIBullS2M5(bool isDraw = false,color clr = clrGreen,int offset = 260,string prefixc = "RSIBullS2M5")
{
   if (!isFinish) return 0;

   int shift = IndexHighAfterLow();
   int period = IndexLow() - IndexHighAfterLow() + 1;

   double result = RSIBullWithSearchFirstBarM5(period,shift,isDraw,clr,offset,prefixc);

   return result;
}


double CGreenDayBear::StrengBearS1(bool isDraw = false,color clr = clrGreen,int offset = 330,string prefixc = "StrengBearS1")
{
   if (!isFinish) return 0;

   int shift = IndexLow();
   int period = IndexPenetration() - IndexLow() + 1;

   double result = StrengBearWithSearchFirstBar(period,shift,isDraw,clr,offset,prefixc);

   return result;
}


double CGreenDayBear::StrengBullS2(bool isDraw = false,color clr = clrGreen,int offset = 360,string prefixc = "StrengBullS2")
{
   if (!isFinish) return 0;

   int shift = IndexHighAfterLow();
   int period = IndexLow() - IndexHighAfterLow() + 1;

   double result = StrengBullWithSearchFirstBar(period,shift,isDraw,clr,offset,prefixc);

   return result;
}


double CGreenDayBear::StrengBearS1M5(bool isDraw = false,color clr = clrGreen,int offset = 330,string prefixc = "StrengBearS1M5")
{
   if (!isFinish) return 0;

   int shift = IndexLow();
   int period = IndexPenetration() - IndexLow() + 1;

   double result = StrengBearWithSearchFirstBarM5(period,shift,isDraw,clr,offset,prefixc);

   return result;
}


double CGreenDayBear::StrengBullS2M5(bool isDraw = false,color clr = clrGreen,int offset = 360,string prefixc = "StrengBullS2M5")
{
   if (!isFinish) return 0;

   int shift = IndexHighAfterLow();
   int period = IndexLow() - IndexHighAfterLow() + 1;

   double result = StrengBullWithSearchFirstBarM5(period,shift,isDraw,clr,offset,prefixc);

   return result;
}


int CGreenDayBear::BarsBearH1()
{
   int result = IndexPenetration() - IndexLow() + 1;

   return result;
}


int CGreenDayBear::BarsBearH2()
{
   int result = IndexLow() - IndexHighAfterLow() + 1;

   return result;
}
