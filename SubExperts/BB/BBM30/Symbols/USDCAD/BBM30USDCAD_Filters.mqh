#include "..\..\Filters\BBM30BaseFilters.mqh"


class CBBM30USDCAD_Filters : public CBBM30BaseFilters
{
   protected: virtual void SetThreshold(ENUM_QUALITY quality)
   {
      switch(quality)
      {
         case HIGH_QUALITY :
            _stopMinus = -7;
            _stopPlus = 13;
            _stopMix = 0.15;
            _tradeMinus = INT_MAX;
            _tradePlus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = 16;
            _maxPLus = 27;
            break;

         case NORMAL_QUALITY :
            _stopMinus = -11;
            _stopPlus = 3;
            _stopMix = -0.6;
            _tradeMinus = -5;
            _tradePlus = 16;
            _tradeMix = 0.3;
            _maxMinus = 16;
            _maxPLus = 27;
            break;
      };
   }

   public: virtual void AddSubTest()
   {

   };
};
