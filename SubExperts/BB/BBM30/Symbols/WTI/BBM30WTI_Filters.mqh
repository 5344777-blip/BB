#include "..\..\Filters\BBM30BaseFilters.mqh"


class CBBM30WTI_Filters : public CBBM30BaseFilters
{
   protected: virtual void SetThreshold(ENUM_QUALITY quality)
   {
      switch(quality)
      {
         case HIGH_QUALITY :
            _stopMinus = -6.5;
            _stopPlus = 22;
            _stopMix = 0.4;
            _tradeMinus = INT_MAX;
            _tradePlus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = 18.5;
            _maxPLus = 39;
            break;

         case NORMAL_QUALITY :
            _stopMinus = -13.5;
            _stopPlus = 2.73;
            _stopMix = -0.672;
            _tradeMinus = -5.5;
            _tradePlus = 24;
            _tradeMix = 0.3;
            _maxMinus = 18.5;
            _maxPLus = 39;
            break;
      };
   }

   public: virtual void AddSubTest()
   {

   };
};
