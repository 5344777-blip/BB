#include "..\..\Filters\ReversalM5BaseFilters.mqh"


class CReversalM5EURUSD_Filters : public CReversalM5BaseFilters
{
   protected: virtual void SetThreshold(ENUM_QUALITY quality)
   {
      switch(quality)
      {
         case HIGH_QUALITY :
            _stopMinus = -6;
            _stopPlus = 15;
            _stopMix = 0.25;
            _tradeMinus = INT_MAX;
            _tradePlus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = 17;
            _maxPLus = 30.5;
            break;

         case NORMAL_QUALITY :
            _stopMinus = -10.5;
            _stopPlus = 2.5;
            _stopMix = -0.65;
            _tradeMinus = -4;
            _tradePlus = 20.5;
            _tradeMix = 0.35;
            _maxMinus = 17;
            _maxPLus = 30.5;
            break;
      };
   }

   public: virtual void AddSubTest()
   {

   };
};
