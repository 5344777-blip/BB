#include "..\..\Filters\ReversalM5BaseFilters.mqh"


class CReversalM5BTCUSD_Filters : public CReversalM5BaseFilters
{
   protected: virtual void SetThreshold(ENUM_QUALITY quality)
   {
      switch(quality)
      {
         case HIGH_QUALITY :
            _stopMinus = INT_MIN;
            _stopPlus = 12;
            _stopMix = INT_MIN;
            _tradeMinus = INT_MAX;
            _tradePlus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = 33;
            _maxPLus = 28;
            break;

         case NORMAL_QUALITY :
            _stopMinus = INT_MIN;
            _stopPlus = 0;
            _stopMix = INT_MIN;
            _tradeMinus = INT_MAX;
            _tradePlus = 13;
            _tradeMix = INT_MAX;
            _maxMinus = 33;
            _maxPLus = 28;
            break;
      };
   }

   public: virtual void AddSubTest()
   {

   };
};
