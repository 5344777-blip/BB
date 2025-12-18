#include "..\..\Filters\ReversalM5BaseFilters.mqh"


class CReversalM5ETHUSD_Filters : public CReversalM5BaseFilters
{
   protected: virtual void SetThreshold(ENUM_QUALITY quality)
   {
      switch(quality)
      {
         case HIGH_QUALITY :
            _stopMinus = -6.5;
            _stopPlus = 30;
            _stopMix = 0.2;
            _tradeMinus = INT_MAX;
            _tradePlus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = 22;
            _maxPLus = 60;
            break;

         case NORMAL_QUALITY :
            _stopMinus = -18;
            _stopPlus = 3;
            _stopMix = -0.6;
            _tradeMinus = -5.5;
            _tradePlus = 32;
            _tradeMix = 0.3;
            _maxMinus = 22;
            _maxPLus = 60;
            break;
      };
   }

   public: virtual void AddSubTest()
   {

   };
};
