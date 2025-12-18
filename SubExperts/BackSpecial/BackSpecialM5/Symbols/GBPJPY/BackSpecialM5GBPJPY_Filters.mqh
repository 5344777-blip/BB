#include "..\..\Filters\BackSpecialM5BaseFiltersML.mqh"


class CBackSpecialM5GBPJPY_Filters : public CBackSpecialM5BaseFiltersML
{
   protected: virtual void SetThreshold(ENUM_QUALITY quality)
   {
      switch(quality)
      {
         case HIGH_QUALITY :
            _stopMinus = INT_MIN;
            _stopPlus = INT_MIN;
            _stopMix = INT_MIN;
            _tradePlus = INT_MAX;
            _tradeMinus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = INT_MAX;
            _maxPLus = INT_MAX;
            break;

         case NORMAL_QUALITY :
            _stopMinus = -10.5;
            _stopPlus = 2.5;
            _stopMix = -0.65;
            _tradePlus = 20.5;
            _tradeMinus = -4;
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
