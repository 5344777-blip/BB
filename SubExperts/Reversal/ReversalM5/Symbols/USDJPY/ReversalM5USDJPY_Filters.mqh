#include "..\..\Filters\ReversalM5BaseFilters.mqh"


class CReversalM5USDJPY_Filters : public CReversalM5BaseFilters
{
   protected: virtual void SetThreshold(ENUM_QUALITY quality)
   {
      switch(quality)
      {
         case HIGH_QUALITY :
            _stopMinus = -3.5;
            _stopPlus = 10;
            _stopMix = 0.6;
            _tradePlus = INT_MAX;
            _tradeMinus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = 14;
            _maxPLus = 12.5;
            break;
         
         case NORMAL_QUALITY :
            _stopMinus = -5;
            _stopPlus = 1;
            _stopMix = -1;
            _tradePlus = 11;
            _tradeMinus = -1.5;
            _tradeMix = 0.75;
            _maxMinus = 14;
            _maxPLus = 12.5;
            break;
      };
   }

   public: virtual void AddSubTest()
   {

   };
};
