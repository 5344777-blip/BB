class CCustomCCI
{
   protected: int _handle;
   public: double Value(const int index) const {double a[1];CopyBuffer(_handle,0,index,1,a);return(a[0]);};
   public: bool Create(int periodMA, color clrMA);

   //protected: string _symbol;
   //protected: ENUM_TIMEFRAMES _timeFrame;

   public: CCustomCCI(string symbol,ENUM_TIMEFRAMES timeFrame,int periodMA);
};


CCustomCCI::CCustomCCI(string symbol,ENUM_TIMEFRAMES timeFrame,int periodMA)
{
   //_symbol = symbol;
   //_timeFrame = timeFrame;

   MqlParam parameters[2];
   parameters[0].type = TYPE_INT;
   parameters[0].integer_value = periodMA;
   parameters[1].type = TYPE_INT;
   parameters[1].integer_value = PRICE_TYPICAL;
   _handle = IndicatorCreate(symbol,timeFrame,IND_CCI,2,parameters);
}
