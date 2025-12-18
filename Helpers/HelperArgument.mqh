//+------------------------------------------------------------------+
//|                                               HelperArgument.mqh |
//+------------------------------------------------------------------+
//|                                                                  |
//|                                    Copyright 2019, StabilityAlgo |
//|                                                                  |
//+------------------------------------------------------------------+

#property copyright "StabilityAlgo"
#property link      ""
#include "HelperDraw.mqh"
#include "HelperInd.mqh"
#include "..//Filter/ArrFilter.mqh"

int Lowest(int coundDay,ENUM_TIMEFRAMES timeframes)//вернет индекс наименьшего элемента за count дней, 0 только текущий день,1- сегодня и вчера
{
   int countBars = Bars(Symbol(),timeframes,iTime(Symbol(),PERIOD_D1,coundDay),iTime(Symbol(),timeframes,1));
   return iLowest(Symbol(),timeframes,MODE_CLOSE,countBars,0);
}


int Highest(int coundDay,ENUM_TIMEFRAMES timeframes)//вернет индекс наименьшего элемента за count дней, 0 только текущий день,1- сегодня и вчера
{
   int countBars = Bars(Symbol(),timeframes,iTime(Symbol(),PERIOD_D1,coundDay),iTime(Symbol(),timeframes,1));
   return iHighest(Symbol(),timeframes,MODE_CLOSE,countBars,0);
}


double BodySize(int shift)
{
   return BodySize(Symbol(),Period(),shift);
}


double BodySize(string symbol, ENUM_TIMEFRAMES timeFrames, int shift)
{
   return MathAbs(iClose(symbol, timeFrames, shift) - iOpen(symbol, timeFrames, shift));
}


double BodySizeHL(int shift)
{
   return BodySizeHL(Symbol(),Period(),shift);
}


double BodySizeHL(string symbol, ENUM_TIMEFRAMES timeFrames, int shift)
{
   return (iHigh(symbol, timeFrames, shift) - iLow(symbol, timeFrames, shift));
}


bool IsCloseToUpperM15(int count)
{
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();

   bool result = false;
   for(int i=1;i <= count;i++)
   {
      result = result || Bar(i).High() > bb_120.Upper(i) - PointATR(30);
   }

   return result;

   return false;
}


bool IsCloseToLowerM15(int count)
{
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();

   bool result = false;
   for(int i=1;i <= count;i++)
   {
      result = result || Bar(i).Low() < bb_120.Lower(i) + PointATR(30);
   }

   return result;

   return false;
}


bool IsCloseToUpperH1M15(int count)
{
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   
   bool result = false;
   for(int i=1;i <= count;i++)
   {
      result = result || Bar(i).High() > BB_120H1.Upper(i) - PointATR(50);
   }

   return result;

   return false;
}


bool IsCloseToLowerH1M15(int count)
{
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
  
   bool result = false;
   for(int i=1;i <= count;i++)
   {
      result = result || Bar(i).Low() < BB_120H1.Upper(i) + PointATR(50);
   }

   return result;

   return false;
}


bool IsCloseToUpperM5(int count)
{
   CCustomBB *bb_120M5 = ExtExpert.GetBB_120_M5();

   bool result = false;
   for(int i=1;i <= count;i++)
   {
      result = result || Bar_M5(i).High() > bb_120M5.Upper(i) - PointATR(30);
   }

   return result;

   return false;
}


bool IsCloseToLowerM5(int count)
{
   CCustomBB *bb_120M5 = ExtExpert.GetBB_120_M5();

   bool result = false;
   for(int i=1;i <= count;i++)
   {
      result = result || Bar_M5(i).Low() < bb_120M5.Lower(i) + PointATR(30);
   }

   return result;

   return false;
}


double CountBarShadesLowM15(int count,int shift = 0, ENUM_TIMEFRAMES period = PERIOD_M15)
{
   double result = 0;
   for(int i=1; i <= count;i++)
   {
      result = result + MathMin(iOpen(_Symbol, period, i + shift) - iLow(_Symbol, period, i + shift), iClose(_Symbol, period, i + shift) - iLow(_Symbol, period, i + shift));
   }

   return result;
}


double CountBarShadesHighM15(int count, int shift = 0, ENUM_TIMEFRAMES period = PERIOD_M15)
{
   double result = 0;
   for(int i=1; i <= count;i++)
   {
      result = result + MathMin(iHigh(_Symbol, period, i + shift) - iClose(_Symbol, period, i + shift), iHigh(_Symbol, period, i + shift) - iOpen(_Symbol, period, i + shift));
   }

   return result;
}


double CountBarShadesLowM5 (int count, int shift = 0)
{
   double result = 0;
   for(int i=1; i <= count;i++)
   {
      result = result + Bar_M5(i + shift).ShadeLow();
   }

   return result;
}


double CountBarShadesHighM5 (int count, int shift = 0)
{
   double result = 0;
   for(int i=1; i <= count;i++)
   {
      result = result + Bar_M5(i + shift).ShadeHigh();
   }

   return result;
}


double CountBarBodyShadesHighM5 (int count)
{
   double result = 0;
   for(int i=1; i <= count;i++)
     {
         if(Bar_M5(i).ShadeHigh() > PointATR(25))
            result = result + 0.8 * Bar_M5(i).ShadeHigh();

         if(Bar_M5(i).IsBear() && Bar_M5(i).BodySize() > PointATR(40))
            result = result + Bar_M5(i).BodySize();
     }

   return result;
}


double CountBarBodyShadesLowM5 (int count)
{
   double result = 0;
   for(int i=1; i <= count;i++)
     {
         if(Bar_M5(i).ShadeLow() > PointATR(25))
            result = result + 0.8 * Bar_M5(i).ShadeLow();

         if(Bar_M5(i).IsBull() && Bar_M5(i).BodySize() > PointATR(40))
            result = result + Bar_M5(i).BodySize();
     }

   return result;
}


double CountBarBodyShadesHighM15 (int count)
{
   double result = 0;
   for(int i=1; i <= count;i++)
     {
         if(Bar(i).ShadeHigh() > PointATR(40))
            result = result + 0.8 * Bar(i).ShadeHigh();
         
         if(Bar(i).IsBear() && Bar(i).BodySize() > PointATR(60))
            result = result + Bar(i).BodySize();
     }

   return result;
}


double CountBarBodyShadesLowM15 (int count)
{
   double result = 0;
   for(int i=1; i <= count;i++)
     {
         if(Bar(i).ShadeLow() > PointATR(40))
            result = result + 0.8 * Bar(i).ShadeLow();
         
         if(Bar(i).IsBull() && Bar(i).BodySize() > PointATR(60))
            result = result + Bar(i).BodySize();
     }

   return result;
}


int LowBarsM15 (int count,int shift = 0)
{
   return iLowest(_Symbol,PERIOD_M15,MODE_LOW,count,shift);
}


int HighBarsM15 (int count,int shift = 0)
{
   return iHighest(_Symbol,PERIOD_M15,MODE_HIGH,count,shift);
}


int LowBarsM5 (int count,int shift = 0)
{
   return iLowest(_Symbol,PERIOD_M5,MODE_LOW,count,shift);
}


int HighBarsM5 (int count,int shift = 0)
{
   return iHighest(_Symbol,PERIOD_M5,MODE_HIGH,count,shift);
}


double K12Bear (int count)
{

   return (Bar(1).Close() - iLow(_Symbol,PERIOD_M15,LowBarsM15(count))) / 
      (iHigh(_Symbol,PERIOD_M15,HighBarsM15(count)) - iLow(_Symbol,PERIOD_M15,LowBarsM15(count))) ;
}

double K12Bull (int count)
{

   return (iHigh(_Symbol,PERIOD_M15,HighBarsM15(count)) - Bar(1).Close()) / 
      (iHigh(_Symbol,PERIOD_M15,HighBarsM15(count)) - iLow(_Symbol,PERIOD_M15,LowBarsM15(count))) ;
}

double K12BearM5 (int count)
{

   return (Bar_M5(1).Close() - iLow(_Symbol,PERIOD_M5,LowBarsM5(count))) / 
      (iHigh(_Symbol,PERIOD_M5,HighBarsM5(count)) - iLow(_Symbol,PERIOD_M5,LowBarsM5(count))) ;
}

double K12BullM5 (int count)
{

   return (iHigh(_Symbol,PERIOD_M5,HighBarsM5(count)) - Bar_M5(1).Close()) / 
      (iHigh(_Symbol,PERIOD_M5,HighBarsM5(count)) - iLow(_Symbol,PERIOD_M5,LowBarsM5(count))) ;
}


int LowBarsM1 (int count,int shift = 0)
{
   return iLowest(_Symbol,PERIOD_M1,MODE_LOW,count,shift);
}


int HighBarsM1 (int count,int shift = 0)
{
   return iHighest(_Symbol,PERIOD_M1,MODE_HIGH,count,shift);
}

double K12BearM1 (int count)
{
   return (Bar_M1(1).Close() - iLow(_Symbol,PERIOD_M1,LowBarsM1(count))) / 
      (iHigh(_Symbol,PERIOD_M1,HighBarsM1(count)) - iLow(_Symbol,PERIOD_M1,LowBarsM1(count))) ;
}


double K12BullM1 (int count)
{
   return (iHigh(_Symbol,PERIOD_M1,HighBarsM1(count)) - Bar_M1(1).Close()) / 
      (iHigh(_Symbol,PERIOD_M1,HighBarsM1(count)) - iLow(_Symbol,PERIOD_M1,LowBarsM1(count))) ;
}


//period количество свечей в свечах timeframes за который ищем максимум
//shift  количество свечей в свечах timeframes смещения влево от текущей
double KK(int period,int shift,ENUM_TIMEFRAMES tm,bool isDraw = false,color clr = clrWhite,int offset = 200,string prefixc = "KK")
{
   double amountBodySizeHL = 0;
   double amountBodySize = 0;
   double result;

   double opens[];
   CopyOpen(_Symbol,tm,shift,period,opens);

   double closes[];
   CopyClose(_Symbol,tm,shift,period,closes);

   double highs[];
   CopyHigh(_Symbol,tm,shift,period,highs);

   double lowes[];
   CopyLow(_Symbol,tm,shift,period,lowes);
   double amountBodySizeHLTest = 0;
   double amountBodySizeTest = 0;
   for (int i = 0; i < period; i++)
   {
      amountBodySizeHL += highs[i] - lowes[i];
      amountBodySize += MathAbs(opens[i] - closes[i]);
   }

   if(amountBodySize == 0)
      return 100;
   else
      result = amountBodySizeHL / amountBodySize;

   if (isDraw)
   {
      string patterns = prefixc + " " + TimeToString(iTime(Symbol(),tm,shift)) + " " + string(tm);
      DrawNumber(1,tm,clr,offset,prefixc + ":" + DoubleToString(NormalizeDouble(result,4),4),patterns);
   }

   return result;
}


//base

//period количество свечей в свечах timeframes за который ищем максимум
//shift  количество свечей в свечах timeframes смещения влево от текущей
double RSIBase(int period,int shift,CArrayBar* arrayBar = NULL)
{
   double result = 0;
   double bodysSizeBear = 0;
   double bodysSizeBull = 0;

   if(shift == 0 || arrayBar == NULL)
   {
      return INT_MIN;
   }

   for(int i = 0; i < period; i++)
   {
      CBar *bar = arrayBar.GetBars(shift + i);

      if(bar.IsBear())
      {
         bodysSizeBear += bar.BodySize();
      }
      else
      {
         bodysSizeBull += bar.BodySize();
      }
   }
   if(bodysSizeBull == 0)
   {
      return 100;
   }
   else
   {
      result = bodysSizeBear / bodysSizeBull;
   }

   return result;
}


double RSIBullBase(int period,int shift,CArrayBar* arrayBar = NULL,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSIBull")
{
   if(shift == 0 || arrayBar == NULL)
   {
      return INT_MIN;
   }

   double result = RSIBase(period,shift,arrayBar);
   if(result == 0)
   {
      result = 100;
   }
   else
   {
      result = 1/result;
   }

   if (isDraw)
   {
      ENUM_TIMEFRAMES timeFrame = arrayBar.GetBars(1).TimeFrame();
      string patterns = prefixc + " " + TimeToString(iTime(Symbol(),timeFrame,shift)) + " " +string(timeFrame);
      DrawNumber(1,timeFrame,clr,offset,prefixc + ":" + DoubleToString(NormalizeDouble(result,4),4),patterns);
   }

   return result;
}


double RSIBearBase(int period,int shift,CArrayBar* arrayBar = NULL,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSIBear")
{
   if(shift == 0 || arrayBar == NULL)
   {
      return INT_MIN;
   }

   double result = RSIBase(period,shift,arrayBar);

   if (isDraw)
   {
      ENUM_TIMEFRAMES timeFrame = arrayBar.GetBars(1).TimeFrame();
      string patterns = prefixc + " " + TimeToString(iTime(Symbol(),timeFrame,shift)) + " " +string(timeFrame);
      DrawNumber(1,timeFrame,clr,offset,prefixc + ":" + DoubleToString(NormalizeDouble(result,4),4),patterns);
   }

   return result;
}


double RSIBullWithSearchFirstBarBase(int period,int shift,CArrayBar* arrayBar = NULL,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSIBullWithSearchFirstBar")
{
   int indexStart = period + shift - 1;
   if(indexStart > 2000 || indexStart < 1 || arrayBar == NULL)
      return INT_MIN;
   CBar *bar = arrayBar.GetBars(indexStart);

   if(bar.IsBear())
   {
      indexStart = indexStart - 1;
   }

   int truePeriod = indexStart - shift + 1;
   if (truePeriod <= 0)
   {
      return INT_MIN;
   }

   double result = RSIBullBase(truePeriod,shift,arrayBar,isDraw,clr,offset,prefixc);

   return result;
}


double RSIBearWithSearchFirstBarBase(int period,int shift,CArrayBar* arrayBar = NULL,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSIBearWithSearchFirstBar")
{
   int indexStart = period + shift - 1;
   if(indexStart > 2000 || indexStart < 1 || arrayBar == NULL)
      return INT_MIN;
   CBar *bar = arrayBar.GetBars(indexStart);

   if (bar.IsBull())
   {
      indexStart = indexStart - 1;
   }

   int truePeriod = indexStart - shift + 1;
   if (truePeriod <= 0)
   {
      return INT_MIN;
   }

   double result = RSIBearBase(truePeriod,shift,arrayBar,isDraw,clr,offset,prefixc);

   return result;
}


//period количество свечей в свечах timeframes за который ищем максимум
//shift  количество свечей в свечах timeframes смещения влево от текущей
double RSILowBase(int period,int shift,CArrayBar* arrayBar = NULL,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSILow")
{
   if(arrayBar ==  NULL) return INT_MIN;
   ENUM_TIMEFRAMES timeFrame = arrayBar.GetBars(1).TimeFrame();
   int indexLow = iLowest(_Symbol,timeFrame,MODE_LOW,period - 1,shift + 1);

   int truePeriod = indexLow - shift + 1;

   if(truePeriod <= 1) return INT_MIN;

   double result = RSIBullWithSearchFirstBarBase(truePeriod,shift,arrayBar,isDraw,clr,offset,prefixc);

   return result;
}

//period количество свечей за который ищем максимум в 15M свечах
//shift  количество свечей смещения влево от текущей в 15M свечах
double RSIHighBase(int period,int shift,CArrayBar* arrayBar = NULL,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSIHigh")
{
   if(arrayBar ==  NULL) return INT_MIN;
   ENUM_TIMEFRAMES timeFrame = arrayBar.GetBars(1).TimeFrame();
   int indexHigh = iHighest(Symbol(),timeFrame,MODE_HIGH,period - 1,shift + 1);

   int truePeriod = indexHigh - shift + 1;
   
   if(truePeriod <= 1) return INT_MIN;

   double result = RSIBearWithSearchFirstBarBase(truePeriod,shift,arrayBar,isDraw,clr,offset,prefixc);

   return result;
}


double RSITouchBBLowBase(int shift,int touchDistance,CCustomBB *BB,CArrayBar* arrayBar = NULL,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSITouchBBLow")
{
   if(arrayBar == NULL)
   {
      return INT_MIN;
   }
   int indexLow = 0;
   CCustomBB *bb = BB;

   int i = shift;
   while (i < 1000)
   {
      if (bb.IsTouchLowerTop(i,touchDistance))
      {
         indexLow = i;
         break;
      }
      i++;
   }

   if (indexLow == 0)
   {
      return INT_MIN;
   }

   int truePeriod = indexLow - shift + 1;
   
   if(truePeriod <= 1) return INT_MIN;

   double result = RSIBullWithSearchFirstBarBase(truePeriod,shift,arrayBar,isDraw,clr,offset,prefixc);

   return result;
}


double RSITouchBBHighBase(int shift,int touchDistance,CCustomBB *BB,CArrayBar* arrayBar = NULL,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSITouchBBHigh")
{
   if(arrayBar == NULL)
   {
      return INT_MIN;
   }
   int indexHigh = 0;
   CCustomBB *bb = BB;

   int i = shift;
   while (i < 1000)
   {
      if (bb.IsTouchUpperBottom(i,touchDistance))
      {
         indexHigh = i;
         break;
      }
      i++;
   }

   if (indexHigh == 0)
   {
      return INT_MIN;
   }

   int truePeriod = indexHigh - shift + 1;

   if(truePeriod <= 1) return INT_MIN;

   double result = RSIBearWithSearchFirstBarBase(truePeriod,shift,arrayBar,isDraw,clr,offset,prefixc);

   return result;
}


double RSITouchMA240LowBase(int shift,CCustomMA *MA,CArrayBar* arrayBar = NULL,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSITouchMA240Low")
{
   if(arrayBar == NULL)
   {
      return INT_MIN;
   }
   int indexLow = 0;
   CCustomMA *ma = MA;

   int i = shift;
   while (i < 1000)
   {
      if (ma.IsTouchTop(i))
      {
         indexLow = i;
         break;
      }
      i++;
   }

   if (indexLow == 0)
   {
      return INT_MIN;
   }

   int truePeriod = indexLow - shift + 1;

   double result = RSIBullWithSearchFirstBarBase(truePeriod,shift,arrayBar,isDraw,clr,offset,prefixc);

   return result;
}


double RSITouchMA240HighBase(int shift,CCustomMA *MA,CArrayBar* arrayBar = NULL,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSITouchMA240High")
{
   if(arrayBar == NULL)
   {
      return INT_MIN;
   }
   int indexHigh = 0;
   CCustomMA *ma = MA;

   int i = shift;
   while (i < 1000)
   {
      if (ma.IsTouchBottom(i))
      {
         indexHigh = i;
         break;
      }
      i++;
   }

   if (indexHigh == 0)
   {
      return INT_MIN;
   }

   int truePeriod = indexHigh - shift + 1;

   double result = RSIBearWithSearchFirstBarBase(truePeriod,shift,arrayBar,isDraw,clr,offset,prefixc);

   return result;
}


double RSITouchMA120LowBase(int shift,CCustomBB *BB,CArrayBar* arrayBar = NULL,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSITouchMA120Low")
{
   if(arrayBar == NULL)
   {
      return INT_MIN;
   }
   int indexLow = 0;
   CCustomBB *bb = BB;

   int i = shift;
   while (i < 1000)
   {
      if (bb.IsTouchMiddleTop(i))
      {
         indexLow = i;
         break;
      }
      i++;
   }

   if (indexLow == 0)
   {
      return INT_MIN;
   }

   int truePeriod = indexLow - shift + 1;

   double result = RSIBullWithSearchFirstBarBase(truePeriod,shift,arrayBar,isDraw,clr,offset,prefixc);

   return result;
}


double RSITouchMA120HighBase(int shift,CCustomBB *BB,CArrayBar* arrayBar = NULL,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSITouchMA120High")
{
   if(arrayBar == NULL)
   {
      return INT_MIN;
   }
   int indexHigh = 0;
   CCustomBB *bb = BB;

   int i = shift;
   while (i < 1000)
   {
      if (bb.IsTouchMiddleBottom(i))
      {
         indexHigh = i;
         break;
      }
      i++;
   }

   if (indexHigh == 0)
   {
      return INT_MIN;
   }

   int truePeriod = indexHigh - shift + 1;

   double result = RSIBearWithSearchFirstBarBase(truePeriod,shift,arrayBar,isDraw,clr,offset,prefixc);

   return result;
}


//возвращает количество свеч bull за интервал period свечей(со смещением shift)
int HowManyBullCandBase(int period = 7,int shift = 1,CArrayBar* arrayBar = NULL)
{
   int result = 0;

   if(shift == 0 || arrayBar == NULL)
      return INT_MIN;

   for(int i = 0; i < period; i++)
   {
      CBar *bar = arrayBar.GetBars(shift + i);
      if(bar.IsBull())
      {
         result++;
      }
   }
   return result;
}


int HowManyBearCandBase(int period = 7,int shift = 1,CArrayBar* arrayBar = NULL)
{
   int result = 0;

   if(shift == 0 || arrayBar == NULL)
      return INT_MIN;

   for(int i = 0; i < period; i++)
   {
      CBar *bar = arrayBar.GetBars(shift + i);
      if(bar.IsBear())
      {
         result++;
      }
   }
   return result;
}


int HowManyCandNonStopBase(int period = 7,int shift = 1,CArrayBar* arrayBar = NULL,bool isDraw = false,color clr = clrWhite,int offset = 520,string prefixc = "HowManyNonStopBase")
{
   int result = 0;
   string type = "";

   if(shift == 0 || arrayBar == NULL)
   {
      return INT_MIN;
   }

   CBar *bar = arrayBar.GetBars(shift);

   if (bar.IsBull())
   {
      type = "Bull";
      result++;

      for(int i = 1; i < period; i++)
      {
         bar = Bar(shift + i);
         if (bar.IsBull())
         {
            result++;
         }
         else break;
      }
   }
   else if (bar.IsBear())
   {
      type = "Bear";
      result++;

      for(int i = 1; i < period; i++)
      {
         bar = Bar(shift + i);
         if (bar.IsBear())
         {
            result++;
         }
         else break;
      }
   }

   ENUM_TIMEFRAMES timeFrame = bar.TimeFrame();
   string patterns = prefixc + " " + TimeToString(iTime(Symbol(),timeFrame,shift)) + " " +string(timeFrame);
   if (isDraw) DrawNumber(1,timeFrame,clr,offset,prefixc + type + ":" + IntegerToString(result),patterns);

   return result;
}


double SawBase(int period,int shift,ENUM_TIMEFRAMES timeFrame,bool isDraw = false,color clr = clrWhite,int offset = 400,string prefixc = "Saw")
{
   if(period <= 1)
   {
      return INT_MIN;
   }

   double bodySize = 0;

   double opens[];
   CopyOpen(_Symbol,timeFrame,shift,period,opens);

   double closes[];
   CopyClose(_Symbol,timeFrame,shift,period,closes);

   for (int i = 0; i < period; i++)
   {
      bodySize += MathAbs(opens[i] - closes[i]);
   }

   int indexHigh = iHighest(Symbol(),timeFrame,MODE_CLOSE,period,shift);
   int indexLow = iLowest(Symbol(),timeFrame,MODE_CLOSE,period,shift);

   if(indexHigh == indexLow)
      return INT_MIN;

   double high = iClose(Symbol(),timeFrame,indexHigh);
   double low = iClose(Symbol(),timeFrame, indexLow);

   double result = bodySize / (high - low);

   if (isDraw) 
   {
      string patterns = prefixc + " " + TimeToString(iTime(Symbol(),timeFrame,shift)) + " " +string(timeFrame);
      DrawNumber(1,timeFrame,clr,offset,prefixc + ":" + DoubleToString(NormalizeDouble(result,4),4),patterns);
   }

   return result;
}


double StrengBullBase(int period,int shift,ENUM_TIMEFRAMES timeFrame,bool isDraw = false,color clr = clrWhite,int offset = 450,string prefixc = "StrengBull")
{
   double hL = iHigh(Symbol(),timeFrame,shift) - iLow(Symbol(),timeFrame,period + shift);
   double amountBodySizeHL = 0;

   for(int i = 0; i < period;i++)
   {
      amountBodySizeHL += BodySizeHL(Symbol(),timeFrame,i + shift);
   }

   double result = hL/(amountBodySizeHL + DBL_EPSILON);

   string patterns = prefixc + " " + TimeToString(iTime(Symbol(),timeFrame,shift)) + " " +string(timeFrame);
   if (isDraw) DrawNumber(1,timeFrame,clr,offset,prefixc + ":" + DoubleToString(NormalizeDouble(result,4),4),patterns);

   return result;
}


double StrengBearBase(int period,int shift,ENUM_TIMEFRAMES timeFrame,bool isDraw = false,color clr = clrWhite,int offset = 450,string prefixc = "StrengBear")
{
   double hL = iHigh(Symbol(),timeFrame,period + shift) - iLow(Symbol(),timeFrame,shift);
   double amountBodySizeHL = 0;

   for(int i = 0; i < period;i++)
   {
      amountBodySizeHL += BodySizeHL(Symbol(),timeFrame,i + shift);
   }

   double result = hL/(amountBodySizeHL + DBL_EPSILON);

   string patterns = prefixc + " " + TimeToString(iTime(Symbol(),timeFrame,shift)) + " " +string(timeFrame);
   if (isDraw) DrawNumber(1,timeFrame,clr,offset,prefixc + ":" + DoubleToString(NormalizeDouble(result,4),4),patterns);

   return result;
}


double StrengBullWithSearchFirstBarBase(int period,int shift,CArrayBar* arrayBar = NULL,bool isDraw = false,color clr = clrWhite,int offset = 450,string prefixc = "StrengBullWithSearchFirstBar")
{
   if(arrayBar == NULL)
   {
      return INT_MIN;
   }

   int indexStart = period + shift - 1;
   CBar* bar = arrayBar.GetBars(indexStart);
   if (bar.IsBear())
   {
      indexStart = indexStart - 1;
   }

   int truePeriod = indexStart - shift + 1;
   if (truePeriod <= 1)
   {
      return INT_MIN;
   }

   ENUM_TIMEFRAMES timeFrame = bar.TimeFrame();
   double result = StrengBullBase(truePeriod,shift,timeFrame,isDraw,clr,offset,prefixc);

   return result;
}


double StrengBearWithSearchFirstBarBase(int period,int shift,CArrayBar* arrayBar = NULL,bool isDraw = false,color clr = clrWhite,int offset = 450,string prefixc = "StrengBearWithSearchFirstBar")
{
   if(arrayBar == NULL)
   {
      return INT_MIN;
   }

   int indexStart = period + shift - 1;
   CBar *bar = arrayBar.GetBars(indexStart);
   if (bar.IsBull())
   {
      indexStart = indexStart - 1;
   }

   int truePeriod = indexStart - shift + 1;
   if (truePeriod <= 1)
   {
      return INT_MIN;
   }

   ENUM_TIMEFRAMES timeFrame = bar.TimeFrame();
   double result = StrengBearBase(truePeriod,shift,timeFrame,isDraw,clr,offset,prefixc);

   return result;
}


double StrengBearHighBase(int period,int shift,CArrayBar* arrayBar = NULL,bool isDraw = false,color clr = clrWhite,int offset = 450,string prefixc = "StrengBearHigh")
{
   if(arrayBar == NULL)
   {
      return INT_MIN;
   }

   ENUM_TIMEFRAMES timeFrame = arrayBar.GetBars(1).TimeFrame();
   int indexHigh = iHighest(Symbol(),timeFrame,MODE_HIGH,period - 1,shift + 1);

   int truePeriod = indexHigh - shift + 1;

   double result = StrengBearWithSearchFirstBarBase(truePeriod,shift,arrayBar,isDraw,clr,offset,prefixc);

   return result;
}


double StrengBullLowBase(int period,int shift,CArrayBar* arrayBar = NULL,bool isDraw = false,color clr = clrWhite,int offset = 450,string prefixc = "StrengBullLow")
{
   if(arrayBar == NULL)
   {
      return INT_MIN;
   }

   ENUM_TIMEFRAMES timeFrame = arrayBar.GetBars(1).TimeFrame();
   int indexLow = iLowest(Symbol(),timeFrame,MODE_LOW,period - 1,shift + 1);

   int truePeriod = indexLow - shift + 1;

   double result = StrengBullWithSearchFirstBarBase(truePeriod,shift,arrayBar,isDraw,clr,offset,prefixc);

   return result;
}


bool IsDayHighBarsBase(int count,CArrayBar* arrayBar = NULL)
{  
   if(arrayBar == NULL)
   {
      return false;
   }

   bool result = false;
   for(int i = 1; i <= count; i++)
   {
      result = result || iHigh(_Symbol,PERIOD_D1,0) == arrayBar.GetBars(i).High();
   }

   return result;
}


bool IsDayLowBarsBase(int count,CArrayBar* arrayBar = NULL)
{
   if(arrayBar == NULL)
   {
      return false;
   }

   bool result = false;
   for(int i = 1; i <= count; i++)
   {
      result = result || iLow(_Symbol,PERIOD_D1,0) == arrayBar.GetBars(i).Low();
   }

   return result;
}


double maxVolBase(int bars,int shift = 1,CArrayBar* arrayBar = NULL)
{
   double high = 0;
   double low = INT_MAX;
   
   if(shift == 0 || arrayBar == NULL)
      return 0;

   for(int i = shift; i <= bars + shift - 1; i++)
   {
      CBar *bar = arrayBar.GetBars(i);
      if(bar.Low() < low)
         low = bar.Low();

      if(bar.High() > high)
         high = bar.High();
   }

   return high - low;
}


//M15

int HowManyBearCand(int period = 7,int shift = 1)
{
   return HowManyBearCandBase(period,shift,ExtExpert._arrayBar_M15);
}


int HowManyBullCand(int period = 7,int shift = 1)
{
   return HowManyBullCandBase(period,shift,ExtExpert._arrayBar_M15);
}


int HowManyCandNonStop(int period = 7,int shift = 1,bool isDraw = false,color clr = clrWhite,int offset = 520,string prefixc = "HowManyNonStopM15")
{
   return HowManyCandNonStopBase(period,shift,ExtExpert._arrayBar_M15,isDraw,clr,offset,prefixc);
}


double RSI(int period,int shift)
{
   return RSIBase(period,shift,ExtExpert._arrayBar_M15);
}


double RSIBull(int period,int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSIBull")
{
   return RSIBullBase(period,shift,ExtExpert._arrayBar_M15,isDraw,clr,offset,prefixc);
}


double RSIBear(int period,int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSIBear")
{
   return RSIBearBase(period,shift,ExtExpert._arrayBar_M15,isDraw,clr,offset,prefixc);
}


double RSIBullWithSearchFirstBar(int period,int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSIBullWithSearchFirstBar")
{
   return RSIBullWithSearchFirstBarBase(period,shift,ExtExpert._arrayBar_M15,isDraw,clr,offset,prefixc);
}


double RSIBearWithSearchFirstBar(int period,int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSIBearWithSearchFirstBar")
{
   return RSIBearWithSearchFirstBarBase(period,shift,ExtExpert._arrayBar_M15,isDraw,clr,offset,prefixc);
}


double RSILow(int period,int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSILow")
{
   return RSILowBase(period,shift,ExtExpert._arrayBar_M15,isDraw,clr,offset,prefixc);
}


double RSIHigh(int period,int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSIHigh")
{
   return RSIHighBase(period,shift,ExtExpert._arrayBar_M15,isDraw,clr,offset,prefixc);
}


double RSITouchBBLow(int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSITouchBBLow")
{
   return RSITouchBBLowBase(shift,20,ExtExpert.GetBB_120_M15(),ExtExpert._arrayBar_M15,isDraw,clr,offset,prefixc);
}


double RSITouchBBHigh(int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSITouchBBHigh")
{
   return RSITouchBBHighBase(shift,20,ExtExpert.GetBB_120_M15(),ExtExpert._arrayBar_M15,isDraw,clr,offset,prefixc);
}


double RSITouchMA240Low(int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSITouchMA240Low")
{
   return RSITouchMA240LowBase(shift,ExtExpert.GetMA_240_M15(),ExtExpert._arrayBar_M15,isDraw,clr,offset,prefixc);
}


double RSITouchMA240High(int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSITouchMA240High")
{
   return RSITouchMA240HighBase(shift,ExtExpert.GetMA_240_M15(),ExtExpert._arrayBar_M15,isDraw,clr,offset,prefixc);
}


double RSITouchMA120Low(int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSITouchMA120Low")
{
   return RSITouchMA120LowBase(shift,ExtExpert.GetBB_120_M15(),ExtExpert._arrayBar_M15,isDraw,clr,offset,prefixc);
}


double RSITouchMA120High(int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSITouchMA120High")
{
   return RSITouchMA120HighBase(shift,ExtExpert.GetBB_120_M15(),ExtExpert._arrayBar_M15,isDraw,clr,offset,prefixc);
}


double Saw(int period,int shift,bool isDraw = false,color clr = clrWhite,int offset = 400,string prefixc = "Saw")
{
   return SawBase(period,shift,PERIOD_M15,isDraw,clr,offset,prefixc);
}

double StrengBull(int period,int shift,bool isDraw = false,color clr = clrWhite,int offset = 450,string prefixc = "StrengBull")
{
   return StrengBullBase(period,shift,PERIOD_M15,isDraw,clr,offset,prefixc);
}


double StrengBear(int period,int shift,bool isDraw = false,color clr = clrWhite,int offset = 450,string prefixc = "StrengBear")
{
   return StrengBearBase(period,shift,PERIOD_M15,isDraw,clr,offset,prefixc);
}


double StrengBullWithSearchFirstBar(int period,int shift,bool isDraw = false,color clr = clrWhite,int offset = 450,string prefixc = "StrengBullWithSearchFirstBar")
{
   return StrengBullWithSearchFirstBarBase(period,shift,ExtExpert._arrayBar_M15,isDraw,clr,offset,prefixc);
}


double StrengBearWithSearchFirstBar(int period,int shift,bool isDraw = false,color clr = clrWhite,int offset = 450,string prefixc = "StrengBearWithSearchFirstBar")
{
   return StrengBearWithSearchFirstBarBase(period,shift,ExtExpert._arrayBar_M15,isDraw,clr,offset,prefixc);
}


double StrengBearHigh(int period,int shift,bool isDraw = false,color clr = clrWhite,int offset = 450,string prefixc = "StrengBearHigh")
{
   return StrengBearHighBase(period,shift,ExtExpert._arrayBar_M15,isDraw,clr,offset,prefixc);
}


double StrengBullLow(int period,int shift,bool isDraw = false,color clr = clrWhite,int offset = 450,string prefixc = "StrengBullLow")
{
   return StrengBullLowBase(period,shift,ExtExpert._arrayBar_M15,isDraw,clr,offset,prefixc);
}

//M1

int HowManyBearCandM1(int period = 7,int shift = 1)
{
   return HowManyBearCandBase(period,shift,ExtExpert._arrayBar_M1);
}


int HowManyBullCandM1(int period = 7,int shift = 1)
{
   return HowManyBullCandBase(period,shift,ExtExpert._arrayBar_M1);
}


int HowManyCandNonStopM1(int period = 7,int shift = 1,bool isDraw = false,color clr = clrWhite,int offset = 520,string prefixc = "HowManyNonStopM5")
{
   return HowManyCandNonStopBase(period,shift,ExtExpert._arrayBar_M1,isDraw,clr,offset,prefixc);
}


bool IsDayHighBarsM15(int count)
{
   return IsDayHighBarsBase(count,ExtExpert._arrayBar_M15);
}


bool IsDayLowBarsM15(int count)
{
   return IsDayLowBarsBase(count,ExtExpert._arrayBar_M15);
}


double maxVolM15(int bars,int shift = 1)
{
   return maxVolBase(bars,shift,ExtExpert._arrayBar_M15);
}


double maxVolM1 (int bars,int shift = 1)
{
   return maxVolBase(bars,shift,ExtExpert._arrayBar_M1);
}


bool IsDayHighBarsM1(int count)
{
   return IsDayHighBarsBase(count,ExtExpert._arrayBar_M1);
}


bool IsDayLowBarsM1(int count)
{
   return IsDayLowBarsBase(count,ExtExpert._arrayBar_M1);
}


double RSIM1(int period,int shift)
{
   return RSIBase(period,shift,ExtExpert._arrayBar_M1);
}


double RSITouchMA240LowM1(int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSITouchMA240Low")
{
   return RSITouchMA240LowBase(shift,ExtExpert.GetMA_240_M1(),ExtExpert._arrayBar_M15,isDraw,clr,offset,prefixc);
}


double RSITouchMA240HighM1(int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSITouchMA240High")
{
   return RSITouchMA240HighBase(shift,ExtExpert.GetMA_240_M1(),ExtExpert._arrayBar_M15,isDraw,clr,offset,prefixc);
}


double RSITouchMA120LowM1(int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSITouchMA120Low")
{
   return RSITouchMA120LowBase(shift,ExtExpert.GetBB_120_M1(),ExtExpert._arrayBar_M1,isDraw,clr,offset,prefixc);
}


double RSITouchMA120HighM1(int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSITouchMA120High")
{
   return RSITouchMA120HighBase(shift,ExtExpert.GetBB_120_M1(),ExtExpert._arrayBar_M1,isDraw,clr,offset,prefixc);
}


double SawM1(int period,int shift,bool isDraw = false,color clr = clrWhite,int offset = 400,string prefixc = "Saw")
{
   return SawBase(period,shift,PERIOD_M1,isDraw,clr,offset,prefixc);
}


double RSIBullM1(int period,int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSIBullM1")
{
   return RSIBullBase(period,shift,ExtExpert._arrayBar_M1,isDraw,clr,offset,prefixc);
}


double RSIBearM1(int period,int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSIBearM1")
{
   return RSIBearBase(period,shift,ExtExpert._arrayBar_M1,isDraw,clr,offset,prefixc);
}


double RSIBullWithSearchFirstBarM1(int period,int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSIBullWithSearchFirstBarM1")
{
   return RSIBullWithSearchFirstBarBase(period,shift,ExtExpert._arrayBar_M1,isDraw,clr,offset,prefixc);
}


double RSIBearWithSearchFirstBarM1(int period,int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSIBearWithSearchFirstBarM1")
{
   return RSIBearWithSearchFirstBarBase(period,shift,ExtExpert._arrayBar_M1,isDraw,clr,offset,prefixc);
}


double RSILowM1(int period,int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSILowM1")
{
   return RSILowBase(period,shift,ExtExpert._arrayBar_M1,isDraw,clr,offset,prefixc);
}


double RSIHighM1(int period,int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSIHighM1")
{
   return RSIHighBase(period,shift,ExtExpert._arrayBar_M1,isDraw,clr,offset,prefixc);
}


double RSITouchBBLowM1(int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSITouchBBLowM1")
{
   return RSITouchBBLowBase(shift,12,ExtExpert.GetBB_120_M1(),ExtExpert._arrayBar_M15,isDraw,clr,offset,prefixc);
}


double RSITouchBBHighM1(int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSITouchBBHighM1")
{
   return RSITouchBBHighBase(shift,12,ExtExpert.GetBB_120_M1(),ExtExpert._arrayBar_M15,isDraw,clr,offset,prefixc);
}

//M5

int HowManyBearCandM5(int period = 7,int shift = 1)
{
   return HowManyBearCandBase(period,shift,ExtExpert._arrayBar_M5);
}


int HowManyBullCandM5(int period = 7,int shift = 1)
{
   return HowManyBullCandBase(period,shift,ExtExpert._arrayBar_M5);
}


int HowManyCandNonStopM5(int period = 7,int shift = 1,bool isDraw = false,color clr = clrWhite,int offset = 520,string prefixc = "HowManyNonStopM5")
{
   return HowManyCandNonStopBase(period,shift,ExtExpert._arrayBar_M5,isDraw,clr,offset,prefixc);
}


bool IsDayHighBarsM5(int count)
{
   return IsDayHighBarsBase(count,ExtExpert._arrayBar_M5);
}


bool IsDayLowBarsM5(int count)
{
   return IsDayLowBarsBase(count,ExtExpert._arrayBar_M5);
}


double maxVolM5 (int bars,int shift = 1)
{
   return maxVolBase(bars,shift,ExtExpert._arrayBar_M5);
}


double RSIM5(int period,int shift)
{
   return RSIBase(period,shift,ExtExpert._arrayBar_M5);
}


double StrengBullM5(int period,int shift,bool isDraw = false,color clr = clrWhite,int offset = 450,string prefixc = "StrengBullM5")
{
   return StrengBullBase(period,shift,PERIOD_M5,isDraw,clr,offset,prefixc);
}


double StrengBearM5(int period,int shift,bool isDraw = false,color clr = clrWhite,int offset = 450,string prefixc = "StrengBearM5")
{
   return StrengBearBase(period,shift,PERIOD_M5,isDraw,clr,offset,prefixc);
}


double StrengBullWithSearchFirstBarM5(int period,int shift,bool isDraw = false,color clr = clrWhite,int offset = 450,string prefixc = "StrengBullWithSearchFirstBarM5")
{
   return StrengBullWithSearchFirstBarBase(period,shift,ExtExpert._arrayBar_M5,isDraw,clr,offset,prefixc);
}


double StrengBearWithSearchFirstBarM5(int period,int shift,bool isDraw = false,color clr = clrWhite,int offset = 450,string prefixc = "StrengBearWithSearchFirstBarM5")
{
   return StrengBearWithSearchFirstBarBase(period,shift,ExtExpert._arrayBar_M5,isDraw,clr,offset,prefixc);
}


double StrengBearHighM5(int period,int shift,bool isDraw = false,color clr = clrWhite,int offset = 450,string prefixc = "StrengBearHighM5")
{
   return StrengBearHighBase(period,shift,ExtExpert._arrayBar_M5,isDraw,clr,offset,prefixc);
}


double StrengBullLowM5(int period,int shift,bool isDraw = false,color clr = clrWhite,int offset = 450,string prefixc = "StrengBullLowM5")
{
   return StrengBullLowBase(period,shift,ExtExpert._arrayBar_M5,isDraw,clr,offset,prefixc);
}

//M30

//H1

double RSITouchBBLowH1(int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSITouchBBLow")
{
   return RSITouchBBLowBase(shift,100,ExtExpert.GetBB_480_M15(),ExtExpert._arrayBar_M15,isDraw,clr,offset,prefixc);
}


double RSITouchBBHighH1(int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSITouchBBHigh")
{
   return RSITouchBBHighBase(shift,100,ExtExpert.GetBB_480_M15(),ExtExpert._arrayBar_M15,isDraw,clr,offset,prefixc);
}


double RSITouchMA120LowH1(int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSITouchMA120Low")
{
   return RSITouchMA120LowBase(shift,ExtExpert.GetBB_480_M15(),ExtExpert._arrayBar_M15,isDraw,clr,offset,prefixc);
}


double RSITouchMA120HighH1(int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSITouchMA120High")
{
   return RSITouchMA120HighBase(shift,ExtExpert.GetBB_480_M15(),ExtExpert._arrayBar_M15,isDraw,clr,offset,prefixc);
}


double SawM5(int period,int shift,bool isDraw = false,color clr = clrWhite,int offset = 400,string prefixc = "Saw")
{
   return SawBase(period,shift,PERIOD_M5,isDraw,clr,offset,prefixc);
}


double RSIBullM5(int period,int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSIBullM5")
{
   return RSIBullBase(period,shift,ExtExpert._arrayBar_M5,isDraw,clr,offset,prefixc);
}


double RSIBearM5(int period,int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSIBearM5")
{
   return RSIBearBase(period,shift,ExtExpert._arrayBar_M5,isDraw,clr,offset,prefixc);
}


double RSIBullWithSearchFirstBarM5(int period,int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSIBullWithSearchFirstBarM5")
{
   return RSIBullWithSearchFirstBarBase(period,shift,ExtExpert._arrayBar_M5,isDraw,clr,offset,prefixc);
}


double RSIBearWithSearchFirstBarM5(int period,int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSIBearWithSearchFirstBarM5")
{
   return RSIBearWithSearchFirstBarBase(period,shift,ExtExpert._arrayBar_M5,isDraw,clr,offset,prefixc);
}


double RSILowM5(int period,int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSILowM5")
{
   return RSILowBase(period,shift,ExtExpert._arrayBar_M5,isDraw,clr,offset,prefixc);
}


double RSIHighM5(int period,int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSIHighM5")
{
   return RSIHighBase(period,shift,ExtExpert._arrayBar_M5,isDraw,clr,offset,prefixc);
}


double RSITouchBBLowM5(int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSITouchBBLowM5")
{
   return RSITouchBBLowBase(shift,12,ExtExpert.GetBB_120_M5(),ExtExpert._arrayBar_M5,isDraw,clr,offset,prefixc);
}


double RSITouchBBHighM5(int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSITouchBBHighM5")
{
   return RSITouchBBHighBase(shift,12,ExtExpert.GetBB_120_M5(),ExtExpert._arrayBar_M5,isDraw,clr,offset,prefixc);
}


double RSITouchMA240LowM5(int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSITouchMA240LowM5")
{
   return RSITouchMA240LowBase(shift,ExtExpert.GetMA_240_M5(),ExtExpert._arrayBar_M5,isDraw,clr,offset,prefixc);
}


double RSITouchMA240HighM5(int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSITouchMA240HighM5")
{
   return RSITouchMA240HighBase(shift,ExtExpert.GetMA_240_M5(),ExtExpert._arrayBar_M5,isDraw,clr,offset,prefixc);
}


double RSITouchMA120LowM5(int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSITouchMA120LowM5")
{
   return RSITouchMA120LowBase(shift,ExtExpert.GetBB_120_M5(),ExtExpert._arrayBar_M5,isDraw,clr,offset,prefixc);
}


double RSITouchMA120HighM5(int shift,bool isDraw = false,color clr = clrRed,int offset = 300,string prefixc = "RSITouchMA120HighM5")
{
   return RSITouchMA120HighBase(shift,ExtExpert.GetBB_120_M5(),ExtExpert._arrayBar_M5,isDraw,clr,offset,prefixc);
}


//not base
double RSIAverageLow(int period,int shift)
{
   double result = (RSIBull(period,shift) + RSIBull(period + 1,shift) + RSIBull(period + 2,shift)) / 3;

   return result;
}


double RSIAverageHigh(int period,int shift)
{
   double result = (RSIBear(period,shift) + RSIBear(period + 1,shift) + RSIBear(period + 2,shift)) / 3;

   return result;
}


double RSIAverageLowM5(int period,int shift)
{
   double result = (RSIBullM5(period,shift) + RSIBullM5(period + 1,shift) + RSIBullM5(period + 2,shift)) / 3;

   return result;
}


double RSIAverageHighM5(int period,int shift)
{
   double result = (RSIBearM5(period,shift) + RSIBearM5(period + 1,shift) + RSIBearM5(period + 2,shift)) / 3;

   return result;
}


double RSIAverageLowM1(int period,int shift)
{
   double result = (RSIBullM1(period,shift) + RSIBullM1(period + 1,shift) + RSIBullM1(period + 2,shift)) / 3;

   return result;
}


double RSIAverageHighM1(int period,int shift)
{
   double result = (RSIBearM1(period,shift) + RSIBearM1(period + 1,shift) + RSIBearM1(period + 2,shift)) / 3;

   return result;
}