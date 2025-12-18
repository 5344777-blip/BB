#include "..\..\Filters\BBM30BaseTP.mqh"


class CBBM30EURGBP_TP1 : public CBBM30BaseTP
{
   public:CBBM30EURGBP_TP1(ENUM_FILTER_TYPE filterType)
   {
      _filterType = filterType;
      SetMode();
   };

   public: virtual void AddSubTest()
   {

   };

   protected: virtual void SetThreshold(ENUM_QUALITY quality)
   {
      switch(quality)
      {
         case HIGH_QUALITY :
            _stopMinus = -8.5;
            _stopPlus = 5;
            _stopMix = 0.15;
            _tradeMinus = INT_MAX;
            _tradePlus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = 18;
            _maxPLus = 20;
            break;

         case NORMAL_QUALITY :
            _stopMinus = -12;
            _stopPlus = 4;
            _stopMix = -0.45;
            _tradeMinus = -7;
            _tradePlus = 25;
            _tradeMix = 0.55;
            _maxMinus = 18;
            _maxPLus = 20;
            break;
      };
   }

};
