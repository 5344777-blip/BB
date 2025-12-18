class CCustomMA
{
   protected: int _handle;
   public: double MA(const int index) const {
      double closeBars[];
      CopyClose(Symbol(),PERIOD_CURRENT,1,100,closeBars);

      int barsCalculated = BarsCalculated(_handle);

      double a[];
      int i = CopyBuffer(_handle,0,index,1,a);
      return(a[0]);
   };
   public: bool Create(CIndicators *indicators,int periodMA, color clrMA);

   protected: string _symbol;
   protected: ENUM_TIMEFRAMES _timeFrame;

   public: CCustomMA();
   public: CCustomMA(const CCustomMA &ma);
   public: CCustomMA(string symbol,ENUM_TIMEFRAMES timeFrame);

   public: int CountBarsUnderMA(int period, int shift = 0);
   public: int CountBarsOverMA(int period, int shift = 0);
   public: bool IsTouchBottom(int shift = 1,int point = 30);
   public: bool IsTouchTop(int shift = 1,int point = 30);

   public: int IndexTouchBottom();
   public: int IndexTouchTop();

   public: int IndexMinMA(int period, int shift = 0);
   public: int IndexMaxMA(int period, int shift = 0);
};

CCustomMA::CCustomMA(){}

CCustomMA::CCustomMA(string symbol,ENUM_TIMEFRAMES timeFrame)
{
   _symbol = symbol;
   _timeFrame = timeFrame;
}


CCustomMA::CCustomMA(const CCustomMA &ma)
{
   _timeFrame = ma._timeFrame;
   _symbol = ma._symbol;
   _handle = ma._handle;
}


bool CCustomMA::Create(CIndicators *indicators,int periodMA, color clrMA)
{
   MqlParam parameters[5];
   parameters[0].type=TYPE_STRING;
   parameters[0].string_value = "::Indicator\\MA.ex5";
   parameters[1].type = TYPE_INT;
   parameters[1].integer_value = periodMA;
   parameters[2].type = TYPE_INT;
   parameters[2].integer_value = 0;
   parameters[3].type = TYPE_INT;
   parameters[3].integer_value = MODE_SMA;
   parameters[4].type = TYPE_INT;
   parameters[4].integer_value = clrMA;
   _handle = IndicatorCreate(_symbol,_timeFrame,IND_CUSTOM,5,parameters);

   while(BarsCalculated(_handle) < 0)
      Sleep(50);

   return(true);
}


int CCustomMA::CountBarsUnderMA(int period, int shift = 0)
{
   int result = 0;

   double arrayValueMA[];
   CopyBuffer(_handle,0,1 + shift,period,arrayValueMA);

   double arrayValueClose[];
   CopyClose(_symbol,_timeFrame,1 + shift,period,arrayValueClose);

   for(int i = 0; i < period; i++)
      if(arrayValueMA[i] > arrayValueClose[i])
         result++;

   return result;
}


int CCustomMA::CountBarsOverMA(int period, int shift = 0)
{
   return (period - CountBarsUnderMA(period, shift));
}


bool CCustomMA::IsTouchTop(int shift = 1,int point = 30)
{
   int shiftDay = 1 + iBarShift(_Symbol, PERIOD_D1, iTime(_Symbol, _timeFrame, 1 + shift));
   return (iLow(_symbol,_timeFrame,shift) - MA(shift) < PointATR(point,shiftDay));
}


bool CCustomMA::IsTouchBottom(int shift = 1,int point = 30)
{
   int shiftDay = 1 + iBarShift(_Symbol, PERIOD_D1, iTime(_Symbol, _timeFrame, 1 + shift));
   return (MA(shift) - iHigh(_symbol,_timeFrame,shift) < PointATR(point,shiftDay));
}


int CCustomMA::IndexTouchBottom()
{
   int i = 1;
   while (i < 2000)
   {
      if (IsTouchBottom(i))
      {
         return i;
      }
      i++;
   }

   return 2000;
}


int CCustomMA::IndexTouchTop()
{
   int i = 1;
   while (i < 2000)
   {
      if (IsTouchTop(i))
      {
         return i;
      }
      i++;
   }

   return 2000;
}


int CCustomMA::IndexMinMA(int period, int shift = 0)
{
   double arrayValueMA[];
   CopyBuffer(_handle,0,1 + shift,period,arrayValueMA);

   return shift + period - ArrayMinimum(arrayValueMA);
}


int CCustomMA::IndexMaxMA(int period, int shift = 0)
{
   double arrayValueMA[];
   CopyBuffer(_handle,0,1 + shift,period,arrayValueMA);

   return shift + period - ArrayMaximum(arrayValueMA);
}
