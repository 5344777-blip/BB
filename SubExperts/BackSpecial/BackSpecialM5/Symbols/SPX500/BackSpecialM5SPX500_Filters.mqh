#include "..\..\Filters\BackSpecialM5BaseFiltersML.mqh"


class CBackSpecialM5SPX500_Filters : public CBackSpecialM5BaseFiltersML
{
   protected: virtual void SetThreshold(ENUM_QUALITY quality)
   {
      //NEED FIX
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
            _stopMinus = INT_MIN;
            _stopPlus = INT_MIN;
            _stopMix = INT_MIN;
            _tradePlus = INT_MAX;
            _tradeMinus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = INT_MAX;
            _maxPLus = INT_MAX;
            break;
      };
   }

   public: virtual void AddSubTest()
   {

   };
};
