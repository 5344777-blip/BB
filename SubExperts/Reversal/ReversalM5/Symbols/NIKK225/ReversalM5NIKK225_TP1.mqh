#include "..\..\Filters\ReversalM5BaseTP.mqh"


class CReversalM5NIKK225_TP1 : public CReversalM5BaseTP
{
   public:CReversalM5NIKK225_TP1(ENUM_FILTER_TYPE filterType)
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
            _stopMinus = INT_MAX;
            _stopPlus = INT_MAX;
            _stopMix = INT_MAX;
            _tradeMinus = INT_MAX;
            _tradePlus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = INT_MAX;
            _maxPLus = INT_MAX;
            break;

         case NORMAL_QUALITY :
            _stopMinus = INT_MAX;
            _stopPlus = INT_MAX;
            _stopMix = INT_MAX;
            _tradeMinus = INT_MAX;
            _tradePlus = INT_MAX;
            _tradeMix = INT_MAX;
            _maxMinus = INT_MAX;
            _maxPLus = INT_MAX;
            break;
      };
   }

};
