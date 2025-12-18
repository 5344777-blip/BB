#include "..\..\Filters\GreenH1BaseFiltersML.mqh"


class CGreenH1NQ100_Filters : public CGreenH1BaseFiltersML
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
            GreenH1;

         case NORMAL_QUALITY :
            _stopMinus = INT_MIN;
            _stopPlus = INT_MIN;
            _stopMix = INT_MIN;
            _tradePlus = INT_MAX;
            _tradeMinus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = INT_MAX;
            _maxPLus = INT_MAX;
            GreenH1;
      };
   }

   public: virtual void AddSubTest()
   {

   };
};
