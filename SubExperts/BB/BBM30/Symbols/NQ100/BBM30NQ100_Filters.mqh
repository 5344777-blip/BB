#include "..\..\Filters\BBM30BaseFilters.mqh"


class CBBM30NQ100_Filters : public CBBM30BaseFilters
{
   protected: virtual void SetThreshold(ENUM_QUALITY quality)
   {
      switch(quality)
      {
         case HIGH_QUALITY :
            _stopMinus = -14;
            _stopPlus = 28;
            _stopMix = 0.3;
            _tradeMinus = INT_MAX;
            _tradePlus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = 50.5;
            _maxPLus = 51;
            break;

         case NORMAL_QUALITY :
            _stopMinus = -39;
            _stopPlus = 6;
            _stopMix = -0.66;
            _tradeMinus = -11.5;
            _tradePlus = 32;
            _tradeMix = 0.45;
            _maxMinus = 50.5;
            _maxPLus = 51;
            break;
      };
   }

   public: virtual void AddSubTest()
   {

   };
};
