#include "..\..\Filters\BBH1BaseFiltersML.mqh"


class CBBH1GBPJPY_Filters : public CBBH1BaseFiltersML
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
            BBH1;

         case NORMAL_QUALITY :
            _stopMinus = -10.5;
            _stopPlus = 2.5;
            _stopMix = -0.65;
            _tradePlus = 20.5;
            _tradeMinus = -4;
            _tradeMix = 0.35;
            _maxMinus = 17;
            _maxPLus = 30.5;
            BBH1;
      };
   }

   public: virtual void AddSubTest()
   {

   };
};
