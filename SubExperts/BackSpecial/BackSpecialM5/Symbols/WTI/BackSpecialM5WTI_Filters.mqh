#include "..\..\Filters\BackSpecialM5BaseFiltersML.mqh"


class CBackSpecialM5WTI_Filters : public CBackSpecialM5BaseFiltersML
{
   protected: virtual void SetThreshold(ENUM_QUALITY quality)
   {
      switch(quality)
      {
         case HIGH_QUALITY :
            _stopMinus = -7.5;
            _stopPlus = 13;
            _stopMix = 0.25;
            _tradePlus = INT_MAX;
            _tradeMinus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = 21;
            _maxPLus = 22;
            break;

         case NORMAL_QUALITY :
            _stopMinus = -14.5;
            _stopPlus = 1.54;
            _stopMix = -0.63;
            _tradePlus = 15;
            _tradeMinus = -7;
            _tradeMix = 0.35;
            _maxMinus = 21;
            _maxPLus = 22;
            break;
      };
   }

   public: virtual void AddSubTest()
   {

   };
};
