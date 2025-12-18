#include "HelperDraw.mqh"
#include "HelperInd.mqh"
#include "../Wraps/CustomBB.mqh"

class CArrayBar
{
   public: CArrayBar(string symbol, ENUM_TIMEFRAMES timeFrame);
   public: ~CArrayBar();
   public: void Calculate();

   private: CBar* _bars[10001];
   public: CBar* GetBars(int i){return GetPointer(_bars[5001 - i + _k]);};
   
   //private: int _averPeriod;
   private: ENUM_TIMEFRAMES _timeFrame;
   private: string _symbol;
   private: int _k;
};


CArrayBar::~CArrayBar()
{
   for(int i = 0; i < 10001; i++)
      if(CheckPointer(_bars[i]) != POINTER_INVALID)
         delete _bars[i];
}


CArrayBar::CArrayBar(string symbol, ENUM_TIMEFRAMES timeFrame)
{
   _timeFrame = timeFrame;
   _symbol = symbol;

   _k = 0;
   _bars[1] = new CBar(_symbol, _timeFrame, 5000);
   for(int i = 2; i <= 5000; i++)
   {
      _bars[i] = new CBar(_symbol, _timeFrame, 5001 - i, _bars[i - 1]);
   }
}

void CArrayBar::Calculate()
{
   datetime dt1 = GetBars(1).Time();
   datetime dt2 = iTime(_symbol,_timeFrame,2);

   if(GetBars(1).Time() == iTime(_symbol,_timeFrame,2))
   {
      _k++;
      if(_k < 5000)
      {
         if(_bars[5000 + _k] != NULL)
            delete _bars[5000 + _k];
         _bars[5000 + _k] = new CBar(_symbol, _timeFrame, 1, _bars[5000 + _k - 1]);
      }
      else
      {
         for(int i = 1; i <= 5000; i++)
         {
            if(_bars[i] != NULL)
               delete _bars[i];
            _bars[i] = _bars[5000 + i];
         }
         _k = 0;
         if(_bars[5000] != NULL)
            delete _bars[5000];
         _bars[5000] = new CBar(_symbol, _timeFrame, 1, _bars[5000 - 1]);
      }
   }
}
