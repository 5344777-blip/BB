#include "..\..\..\..\Filter\OptObj_PC0.mqh"


class CBreakM5PC0:public COptObj_PC0
{
   public: virtual bool CheckPC0Long(CPositionInfo* position);
   public: virtual bool CheckPC0Short(CPositionInfo* position);
};


bool CBreakM5PC0::CheckPC0Long(CPositionInfo* position)
{
   if(_mode != _OFF)
      return true;

   CCustomBB* bb_120 = ExtExpert.GetBB_120_M5();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);

   int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());
   int countStopedGreenDay = wave.CountStopedGreenDay(indexPosition);

   double openPrice = position.PriceOpen();

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);




   return true;
}


bool CBreakM5PC0::CheckPC0Short(CPositionInfo* position)
{
   if(_mode != _OFF)
      return true;

   CCustomBB* bb_120 = ExtExpert.GetBB_120_M5();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM5;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);

   int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());
   int countStopedGreenDay = wave.CountStopedGreenDay(indexPosition);

   double openPrice = position.PriceOpen();

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);


// SL




   return true;
}
