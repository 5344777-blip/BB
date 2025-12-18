#include "CustomMA.mqh"
#include "CustomMA.mqh"


class CCustomBB:public CCustomMA
{
   public: double Middle(const int index) const {double a[1];CopyBuffer(_handle,0,index,1,a);return(a[0]);}
   public: double Upper(const int index) const {double a[1];CopyBuffer(_handle,2,index,1,a);return(a[0]);}
   public: double Lower(const int index) const {double a[1];CopyBuffer(_handle,3,index,1,a);return(a[0]);}
   public: double Delta(const int index) {return Upper(index) - Lower(index);};

   public: CCustomBB();
   public: CCustomBB(string symbol = "", ENUM_TIMEFRAMES timeFrame = 0);
   public: bool Create(int bandsPeriodFast, int bandsPeriodSlow,int bandsShift, double bandsDeviations,
                       color colorMiddleFast, color colorMiddleSlow, int width,
                       double threshold,
                       CiCustom* ATR_Price,
                       int ATRFast = 1, int ATR5Period = 5, int ATRSlow = 10, int ATRSupSlow = 50);

   public: ENUM_TIMEFRAMES Period(){return _timeFrame;}

   public: bool IsTouchMiddleBottom(int shift = 1,int point = 30);//касание МА снизу
   public: bool IsTouchMiddleTop(int shift = 1,int point = 30);//касание МА сверху
   public: bool IsTouchUpperBottom(int shift = 1,int point = 30);//касание верхней границы снизу;
   public: bool IsTouchLowerTop(int shift = 1,int point = 30);//касание нижней границы сверху;

   public: int IndexTouchMiddleBottom(int shift = 0, int period = 1000, int point = 30);
   public: int IndexTouchMiddleTop(int shift = 0, int period = 1000, int point = 30);
   public: int IndexTouchUpperBottom(int shift = 0, int period = 1000, int point = 30);
   public: int IndexTouchLowerTop(int shift = 0, int period = 1000, int point = 30);

   public: int CountBarsOverUpper(int period, int shift = 0);
   public: int CountBarsUnderUpper(int period, int shift = 0);

   public: int CountBarsOverLower(int period, int shift = 0);
   public: int CountBarsUnderLower(int period, int shift = 0);

   public: int CountBarsOverMiddle(int period, int shift = 0);
   public: int CountBarsUnderMiddle(int period, int shift = 0);
};


CCustomBB::CCustomBB(){}


CCustomBB::CCustomBB(string symbol = "", ENUM_TIMEFRAMES timeFrame = 0)
{
   if(symbol == "")
      _symbol = _Symbol;
   else
      _symbol = symbol;

   if(timeFrame == 0)
      _timeFrame = PERIOD_CURRENT;
   else
      _timeFrame = timeFrame;
}

bool CCustomBB::Create(int bandsPeriodFast, int bandsPeriodSlow,int bandsShift, double bandsDeviations,
                       color colorMiddleFast, color colorMiddleSlow, int width,
                       double threshold,
                       CiCustom* ATR_Price,
                       int ATRFast = 1, int ATR5Period = 5, int ATRSlow = 10, int ATRSupSlow = 50)
{
datetime dt1 = iTime(_Symbol,PERIOD_M5,1);
   MqlParam parameters[17];
   parameters[0].type = TYPE_STRING;
   parameters[0].string_value = "::Indicator\\AdaptiveBB.ex5";

   parameters[1].type = TYPE_STRING;
   parameters[1].string_value = "Bands";
   parameters[2].type = TYPE_INT;
   parameters[2].integer_value = bandsPeriodFast;
   parameters[3].type = TYPE_INT;
   parameters[3].integer_value = bandsPeriodSlow;
   parameters[4].type = TYPE_INT;
   parameters[4].integer_value = bandsShift;
   parameters[5].type = TYPE_DOUBLE;
   parameters[5].double_value = bandsDeviations;

   parameters[6].type = TYPE_STRING;
   parameters[6].string_value = "DrawMiddle";
   parameters[7].type = TYPE_INT;
   parameters[7].integer_value = colorMiddleFast;
   parameters[8].type = TYPE_INT;
   parameters[8].integer_value = colorMiddleFast;
   parameters[9].type = TYPE_INT;
   parameters[9].integer_value = width;

   parameters[10].type = TYPE_STRING;
   parameters[10].string_value = "Threshold";
   parameters[11].type = TYPE_DOUBLE;
   parameters[11].double_value = threshold;

   parameters[12].type = TYPE_STRING;
   parameters[12].string_value = "ATR";
   parameters[13].type = TYPE_INT;
   parameters[13].integer_value = ATR_Price.ParamLong(1);
   parameters[14].type = TYPE_INT;
   parameters[14].integer_value = ATR_Price.ParamLong(2);
   parameters[15].type = TYPE_INT;
   parameters[15].integer_value = ATR_Price.ParamLong(3);
   parameters[16].type = TYPE_INT;
   parameters[16].integer_value = ATR_Price.ParamLong(4);

dt1 = iTime(_Symbol,PERIOD_M5,1);

   _handle = IndicatorCreate(_symbol, _timeFrame, IND_CUSTOM, 17, parameters);
dt1 = iTime(_Symbol,PERIOD_M5,1);
   while(BarsCalculated(_handle) < 0)
      Sleep(50);

dt1 = iTime(_Symbol,PERIOD_M5,1);

   return true;
}


bool CCustomBB::IsTouchMiddleBottom(int shift = 1,int point = 30)
{
   int shiftDay = 1 + iBarShift(_Symbol, PERIOD_D1, iTime(_Symbol, _timeFrame, 1 + shift));
   return (Middle(shift) - iHigh(_symbol,_timeFrame,shift)) < PointATR(point,shiftDay);
}


bool CCustomBB::IsTouchMiddleTop(int shift = 1,int point = 30)
{
   int shiftDay = 1 + iBarShift(_Symbol, PERIOD_D1, iTime(_Symbol, _timeFrame, 1 + shift));
   return (iLow(_symbol,_timeFrame,shift) - Middle(shift)) < PointATR(point,shiftDay);
}


bool CCustomBB::IsTouchUpperBottom(int shift = 1,int point = 30)
{
   int shiftDay = 1 + iBarShift(_Symbol, PERIOD_D1, iTime(_Symbol, _timeFrame, 1 + shift));
   return (Upper(shift) - iHigh(_symbol,_timeFrame,shift)) < PointATR(point,shiftDay);
}


bool CCustomBB::IsTouchLowerTop(int shift = 1,int point = 30)
{
   int shiftDay = 1 + iBarShift(_Symbol, PERIOD_D1, iTime(_Symbol, _timeFrame, 1 + shift));
   return (iLow(_symbol,_timeFrame,shift) - Lower(shift)) < PointATR(point,shiftDay);
}


int CCustomBB::IndexTouchMiddleBottom(int shift = 0, int period = 1000, int point = 30)
{
   for(int i = 1; i < period; i++)
      if(IsTouchMiddleBottom(i + shift, point))
         return i;

   return 1000;
}


int CCustomBB::IndexTouchMiddleTop(int shift = 0, int period = 1000, int point = 30)
{
   for(int i = 1; i < period; i++)
      if(IsTouchMiddleTop(i + shift, point))
         return i;

   return 1000;
}


int CCustomBB::IndexTouchUpperBottom(int shift = 0, int period = 1000, int point = 30)
{
   for(int i = 1; i < period; i++)
      if(IsTouchUpperBottom(i + shift, point))
         return i;

   return 1000;
}


int CCustomBB::IndexTouchLowerTop(int shift = 0, int period = 1000, int point = 30)
{
   for(int i = 1; i < period; i++)
      if(IsTouchLowerTop(i + shift, point))
         return i;

   return 1000;
}


int CCustomBB::CountBarsUnderUpper(int period, int shift = 0)
{
   int result = 0;

   double arrayValueUpper[];
   CopyBuffer(_handle,2,1 + shift,period,arrayValueUpper);

   double arrayValueClose[];
   CopyClose(_symbol,_timeFrame,1 + shift,period,arrayValueClose);

   for(int i = 0; i < period; i++)
      if(arrayValueUpper[i] > arrayValueClose[i])
         result++;

   return result;
}


int CCustomBB::CountBarsOverUpper(int period, int shift = 0)
{
   return (period - CountBarsUnderUpper(period,shift));
}


int CCustomBB::CountBarsUnderLower(int period,  int shift = 0)
{
   int result = 0;

   double arrayValueLower[];
   CopyBuffer(_handle,3,1 + shift,period,arrayValueLower);

   double arrayValueClose[];
   CopyClose(_symbol,_timeFrame,1 + shift,period,arrayValueClose);

   for(int i = 0; i < period; i++)
      if(arrayValueLower[i] > arrayValueClose[i])
         result++;

   return result;
}


int CCustomBB::CountBarsOverLower(int period, int shift = 0)
{
   return (period - CountBarsUnderLower(period,shift));
}


int CCustomBB::CountBarsUnderMiddle(int period, int shift = 0)
{
   int result = 0;

   double arrayValueMA[];
   CopyBuffer(_handle,0,1 + shift,period,arrayValueMA);

   double arrayValueClose[];
   double numbersCopyClose = CopyClose(_symbol,_timeFrame,1 + shift,period,arrayValueClose);

   for(int i = 0; i < numbersCopyClose; i++)
   {
      if(arrayValueMA[i] > arrayValueClose[i])
         result++;
   }

   return result;
}


int CCustomBB::CountBarsOverMiddle(int period, int shift = 0)
{
   return (period - CountBarsUnderMiddle(period, shift));
}
