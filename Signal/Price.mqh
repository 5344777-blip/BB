class CPrice
{
   protected: datetime calcExpiration() {return(TimeCurrent() + m_exp_bars * PeriodSeconds(PERIOD_M15));}
   public: CPrice(double optTP,int optSL,int optBorder);

   protected: int m_exp_bars;

   public: virtual bool ValidationSettings(void);

   protected: double m_order_open_long;
   protected: double m_order_stop_long;
   protected: double m_order_take_long;
   protected: datetime m_order_expiration_long;
   protected: double m_order_open_short;
   protected: double m_order_stop_short;
   protected: double m_order_take_short;
   protected: datetime m_order_expiration_short;

   public: virtual double OrderOpenLong(){return m_order_open_long;};
   public: virtual double OrderStopLong(){return m_order_stop_long;};
   public: virtual double OrderTakeLong(){return m_order_take_long;};
   public: virtual datetime OrderExpirationLong(){return m_order_expiration_long;};
   public: virtual double OrderOpenShort(){return m_order_open_short;};
   public: virtual double OrderStopShort(){return m_order_stop_short;};
   public: virtual double OrderTakeShort(){return m_order_take_short;};
   public: virtual datetime OrderExpirationShort(){return m_order_expiration_short;};

   public: virtual bool OpenLongParams(double &price, double &sl, double &tp, datetime &expiration);
   public: virtual bool OpenShortParams(double &price, double &sl, double &tp, datetime &expiration);
   public: virtual double Prices() = 0;

   protected: double _optTP;
   protected: int _optSL;
   protected: int _optBorder;

   protected: int _stepTP;
   protected: int _stepSL;
   protected: int _valueMaxTP;
   protected: int _valueMaxSL;
   protected: double _valueZeroLevelLong;
   protected: double _valueZeroLevelShort;

   public: void AddFrames();
};


CPrice::CPrice(double optTP,int optSL,int optBorder) : m_exp_bars(10)
{
   _stepTP = 100;
   _stepSL = 20;
   _valueMaxTP = 5000;
   _valueMaxSL = 400;

   //при сборке данных для R меняем значения полученные из конструктора CSubExpertBB
   //InpWhichPrintOrModel == _PRICE первый шаг
   if(InpWhichPrintOrModel == _PRICE) { optTP = _valueMaxTP; optSL = _valueMaxSL; optBorder = 400;}

   _optTP = optTP;
   _optSL = optSL;
   _optBorder = optBorder;
}


bool CPrice::OpenLongParams(double &price, double &sl, double &tp, datetime &expiration)
{
   Prices();
   if(m_order_open_long != EMPTY_VALUE)
   {
      price = m_order_open_long;
      sl = m_order_stop_long;
      tp = m_order_take_long;
      expiration = m_order_expiration_long;
      return(true);
   }
   return(false);
}


bool CPrice::OpenShortParams(double &price, double &sl, double &tp, datetime &expiration)
{
   Prices();
   if(m_order_open_short != EMPTY_VALUE)
   {
      price = m_order_open_short;
      sl = m_order_stop_short;
      tp = m_order_take_short;
      expiration = m_order_expiration_short;
      return(true);
   }
   return(false);
}


void CPrice::AddFrames()
{
   if(InpNumberBarPrint == 1 && InpWhichPrintOrModel == _PRICE)
   {
      string str = "";
      string timeString = TimeToString(iTime(Symbol(),PERIOD_CURRENT,0),TIME_DATE|TIME_SECONDS);
      char stat_fil[];

      for(int i = 0; i <= _valueMaxTP / _stepTP; i++)
      {
         int optTP = i * _stepTP;

         str = timeString + " " + IntegerToString(optTP) + " " + DoubleToString(_valueZeroLevelLong + PointATR(optTP),8);
         StringToCharArray(str,stat_fil);
         if(!FrameAdd("TP_Long",1,0,stat_fil))
            Print(__FUNCTION__,"(): Error: "+IntegerToString(GetLastError()));

         str = timeString + " " + IntegerToString(optTP) + " " + DoubleToString(_valueZeroLevelShort - PointATR(optTP),8);
         StringToCharArray(str,stat_fil);
         if(!FrameAdd("TP_Short",1,0,stat_fil))
            Print(__FUNCTION__,"(): Error: "+IntegerToString(GetLastError()));
      }

      for(int i = 0; i <= _valueMaxSL / _stepSL; i++)
      {
         int optSL = i * _stepSL;

         str = timeString + " " + IntegerToString(optSL) + " " + DoubleToString(_valueZeroLevelLong - PointATR(optSL),8);
         StringToCharArray(str,stat_fil);
         if(!FrameAdd("SL_Long",1,0,stat_fil))
            Print(__FUNCTION__,"(): Error: "+IntegerToString(GetLastError()));

         str = timeString + " " + IntegerToString(optSL) + " " + DoubleToString(_valueZeroLevelShort + PointATR(optSL),8);
         StringToCharArray(str,stat_fil);
         if(!FrameAdd("SL_Short",1,0,stat_fil))
            Print(__FUNCTION__,"(): Error: "+IntegerToString(GetLastError()));
      }

      str = timeString + " " + DoubleToString(ATR(1));
      StringToCharArray(str,stat_fil);
      if(!FrameAdd("Indicators",1,0,stat_fil))
         Print(__FUNCTION__,"(): Error: "+IntegerToString(GetLastError()));
   }
}
