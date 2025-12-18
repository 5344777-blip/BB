#include "..\..\Filters\ReversalM5BaseFilters.mqh"


class CReversalM5GOLD_Filters : public CReversalM5BaseFilters
{
   protected: virtual void SetThreshold(ENUM_QUALITY quality)
   {
      switch(quality)
      {
         case HIGH_QUALITY :
            _stopMinus = -9;
            _stopPlus = 7;
            _stopMix = 0.25;
            _tradeMinus = INT_MAX;
            _tradePlus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = 24;
            _maxPLus = 16.5;
            break;

         case NORMAL_QUALITY :
            _stopMinus = -20;
            _stopPlus = 1;
            _stopMix = -0.7;
            _tradeMinus = -7;
            _tradePlus = 9.5;
            _tradeMix = 0.4;
            _maxMinus = 24;
            _maxPLus = 16.5;
            break;
      };
   }

   public: virtual void AddSubTest()
   {

   };
};
