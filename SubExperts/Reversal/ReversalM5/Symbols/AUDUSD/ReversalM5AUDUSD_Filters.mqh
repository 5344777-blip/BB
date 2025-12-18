#include "..\..\Filters\ReversalM5BaseFilters.mqh"


class CReversalM5AUDUSD_Filters : public CReversalM5BaseFilters
{
   protected: virtual void SetThreshold(ENUM_QUALITY quality)
   {
      switch(quality)
      {
         case HIGH_QUALITY :
            _stopMinus = -65;
            _stopPlus = 8;
            _stopMix = 0.2;
            _tradeMinus = INT_MAX;
            _tradePlus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = 19;
            _maxPLus = 19.5;
            break;

         case NORMAL_QUALITY :
            _stopMinus = -12;
            _stopPlus = 1.5;
            _stopMix = -0.7;
            _tradeMinus = -6.5;
            _tradePlus = 11.5;
            _tradeMix = 0.3;
            _maxMinus = 19;
            _maxPLus = 19.5;
            break;

      };
   }

   public: virtual void AddSubTest()
   {

   };
};
