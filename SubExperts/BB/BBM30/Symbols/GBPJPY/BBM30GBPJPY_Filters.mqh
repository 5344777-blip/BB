#include "..\..\Filters\BBM30BaseFilters.mqh"


class CBBM30GBPJPY_Filters : public CBBM30BaseFilters
{
   protected: virtual void SetThreshold(ENUM_QUALITY quality)
   {
      switch(quality)
      {
         case HIGH_QUALITY :
            _stopMinus = -9.5;
            _stopPlus = 43;
            _stopMix = -0.25;
            _tradeMinus = INT_MAX;
            _tradePlus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = 27;
            _maxPLus = 78;
            break;

         case NORMAL_QUALITY :
            _stopMinus = -22;
            _stopPlus = 10;
            _stopMix = -0.7;
            _tradeMinus = -8.5;
            _tradePlus = 45;
            _tradeMix = 0.35;
            _maxMinus = 27;
            _maxPLus = 78;
            break;
      };
   }

   public: virtual void AddSubTest()
   {

   };
};
