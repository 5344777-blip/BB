#include "..\..\Filters\BBM30BaseFilters.mqh"


class CBBM30GOLD_Filters : public CBBM30BaseFilters
{
   protected: virtual void SetThreshold(ENUM_QUALITY quality)
   {
      switch(quality)
      {
         case HIGH_QUALITY :
            _stopMinus = -10;
            _stopPlus = 18;
            _stopMix = 0.1;
            _tradeMinus = INT_MAX;
            _tradePlus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = 27;
            _maxPLus = 53;
            break;

         case NORMAL_QUALITY :
            _stopMinus = -18;
            _stopPlus = 4;
            _stopMix = -0.6;
            _tradeMinus = -8;
            _tradePlus = 31;
            _tradeMix = 0.35;
            _maxMinus = 27;
            _maxPLus = 53;
            break;
      };
   }

   public: virtual void AddSubTest()
   {

   };
};
