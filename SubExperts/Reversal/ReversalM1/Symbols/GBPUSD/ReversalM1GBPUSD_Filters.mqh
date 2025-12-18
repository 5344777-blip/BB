#include "..\..\Filters\ReversalM1BaseFilters.mqh"


class CReversalM1GBPUSD_Filters : public CReversalM1BaseFilters
{
   protected: virtual void SetThreshold(ENUM_QUALITY quality)
   {
      switch(quality)
      {
         case HIGH_QUALITY :
            _stopMinus = INT_MAX;
            _stopPlus = INT_MAX;
            _stopMix = INT_MAX;
            _tradeMinus = INT_MAX;
            _tradePlus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = INT_MAX;
            _maxPLus = INT_MAX;
            break;

         case NORMAL_QUALITY :
            _stopMinus = INT_MAX;
            _stopPlus = INT_MAX;
            _stopMix = INT_MAX;
            _tradeMinus = INT_MAX;
            _tradePlus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = INT_MAX;
            _maxPLus = INT_MAX;
            break;
      };
   }

   public: virtual void AddSubTest()
   {

   };
};
