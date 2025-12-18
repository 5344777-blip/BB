enum TYPE_CANDLESTICK
{
   CAND_NONE,           //Неопознаная
   CAND_MARIBOZU,       //Марибозу         
   CAND_HAMMER,         //Молот
   CAND_INVERT_HAMMER,
   CAND_HAMMER_FAT,
   CAND_INVERT_HAMMER_FAT,  //Перевернутый молот
   CAND_STAR,               //Звезда  
   CAND_SPIN_TOP_FAT, 
   CAND_SPIN_TOP,   //Волчки
   CAND_SPIN_TOP_MEDIUM,
   CAND_SPIN_TOP_LONG                            
};

enum TYPE_BODYSIZE_CANDLESTICK
{
   BODYSIZE_DOJI,            //Дожи 
   BODYSIZE_SHORT,          //Короткая     
   BODYSIZE_MEDIUM,        //Обычная, не короткая и не длинная
   BODYSIZE_LONG,           //Длинная
   BODYSIZE_SUPER_LONG
};

enum TYPE_TREND
{
   TREND_BEAR,
   TREND_BULL
};

class CBar
{
   private: double _open;
   private: double _high;
   private: double _low;
   private: double _close;
   private: int _averPeriod;
   private: string _symbol;
   private: ENUM_TIMEFRAMES _timeFrame;
   private: datetime _time;
   private: TYPE_TREND _typeTrend;

   public: double Open() const {return _open;};
   public: double High() const {return _high;};
   public: double Low() const {return _low;};
   public: double Close() const {return _close;};
   public: datetime Time() const {return _time;};
   public: ENUM_TIMEFRAMES TimeFrame() const {return _timeFrame;};

   private: double _bodySize;
   private: double _bodySizeHL;
   private: double _shadeHigh;
   private: double _shadeLow;
   private: TYPE_CANDLESTICK  _type;
   private: TYPE_BODYSIZE_CANDLESTICK _bodySizeType;
   private: TYPE_BODYSIZE_CANDLESTICK _bodySizeHLType;

   public: double BodySize() const {return _bodySize;};
   public: double BodySizeHL() const {return _bodySizeHL;};
   public: double ShadeHigh() const {return _shadeHigh;};
   public: double ShadeLow() const {return _shadeLow;};
   public: TYPE_CANDLESTICK  Type() const {return _type;};
   public: TYPE_BODYSIZE_CANDLESTICK BodySizeType() const {return _bodySizeType;};
   public: TYPE_BODYSIZE_CANDLESTICK BodySizeHLType() const {return _bodySizeHLType;};

   public: bool IsBull() const {return _typeTrend == TREND_BULL;};
   public: bool IsBear() const {return _typeTrend == TREND_BEAR;};

   private: bool _isFull;
   private: bool _isSuperFull;

   public: bool IsFull()const {return _isFull;};
   public: bool IsSuperFull()const {return _isSuperFull;};

   public: CBar(){};
   public: CBar(string symbol, ENUM_TIMEFRAMES timeFrame, int shift,CBar* preLastBar = NULL);
   public: ~CBar(){};
   public: CBar(const CBar &bar);

   private: void Calculate();
   private: void CalculateOHLC();
   private: void CalculateTrend();
   private: void CalculateBodyAndShade();

   private: double BodySize(string symbol, ENUM_TIMEFRAMES timeFrames, int shift);
   private: double BodySizeHL(string symbol, ENUM_TIMEFRAMES timeFrames, int shift);

   private: CBar* _preLastBar;

   private: double _sum;
   public: double Sum(){return _sum;};
   private: double _sumHL;
   public: double SumHL(){return _sumHL;};
};

CBar::CBar(string symbol, ENUM_TIMEFRAMES timeFrame, int shift, CBar* preLastBar = NULL)
{
   _symbol = symbol;
   _timeFrame = timeFrame;
   _time = iTime(_symbol, _timeFrame, shift);

   _preLastBar = preLastBar;

   Calculate();
}

void CBar::Calculate()
{
   CalculateOHLC();
   CalculateTrend();
   CalculateBodyAndShade();
}

CBar::CBar(const CBar &bar)
{
   _open = bar._open;
   _high = bar._high;
   _low = bar._low;
   _close = bar._close;
   _averPeriod = bar._averPeriod;
   _symbol = bar._symbol;
   _timeFrame = bar._timeFrame;
   _time = bar._time;
   _typeTrend = bar._typeTrend;

   _bodySize = bar._bodySize;
   _bodySizeHL = bar._bodySizeHL;
   _shadeHigh = bar._shadeHigh;
   _shadeLow = bar._shadeLow;
   _type = bar._type;
   _bodySizeType = bar._bodySizeType;
   _bodySizeHLType = bar._bodySizeHLType;

   _isFull = bar._isFull;
   _isSuperFull = bar._isSuperFull;

   _sum = bar._sum;
   _sumHL = bar._sumHL;
}

void CBar::CalculateOHLC()
{
   int shift = Bars(_symbol, _timeFrame, _time, iTime(_symbol, _timeFrame, 1));

   _open = iOpen(_symbol, _timeFrame, shift);
   _high = iHigh(_symbol, _timeFrame, shift);
   _low = iLow(_symbol, _timeFrame, shift);
   _close = iClose(_symbol, _timeFrame, shift);
   _time = iTime(_symbol, _timeFrame, shift);
}

void CBar::CalculateTrend()
{
   if(_open != _close)
   {
      _typeTrend = _open < _close ? TREND_BULL : TREND_BEAR;
   }
   else
   {
      if(_preLastBar != NULL)
      {
         _typeTrend = _preLastBar._typeTrend;
      }
      else
      {
         int shift = Bars(_symbol, _timeFrame, _time, iTime(_symbol, _timeFrame, 1));
         int totalBars  = iBars(_symbol, _timeFrame);

         if(totalBars > shift + 1)
         {
            CBar preLastBar(_symbol, _timeFrame, shift + 1);
            _typeTrend = preLastBar._typeTrend;
         }
         else
         {
            _typeTrend = TREND_BEAR;
         }
      }
   }
}

void CBar::CalculateBodyAndShade()
{
   _bodySize = MathAbs(_open - _close);
   _bodySizeHL = _high - _low;

   if(_typeTrend == TREND_BEAR)
   {
      _shadeHigh = _high - _open;
      _shadeLow = _close - _low;
   }

   if(_typeTrend == TREND_BULL)
   {
      _shadeHigh =_high - _close;
      _shadeLow = _open - _low;
   }
}


double CBar::BodySize(string symbol, ENUM_TIMEFRAMES timeFrames, int shift)
{
   return MathAbs(iClose(symbol, timeFrames, shift) - iOpen(symbol, timeFrames, shift));
}


double CBar::BodySizeHL(string symbol, ENUM_TIMEFRAMES timeFrames, int shift)
{
   return (iHigh(symbol, timeFrames, shift) - iLow(symbol, timeFrames, shift));
}
