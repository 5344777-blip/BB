#include "..\..\..\..\Filter\OptObj_PC0.mqh"


class CBreakPC0:public COptObj_PC0
{
   public: virtual bool CheckPC0Long(CPositionInfo* position);
   public: virtual bool CheckPC0Short(CPositionInfo* position);
};


bool CBreakPC0::CheckPC0Long(CPositionInfo* position)
{
   if(_mode != _TRADE)
      return true;

   CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);

   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   double openPrice = position.PriceOpen();

   int countStopedGreenDay = wave.CountStopedGreenDay(indexPosition);

   double maxprofit = 0;
   double maxBBProfit = 0;
   for(int i = 1; i <= MathMin(60,indexPosition); i++)
   {
      maxprofit = MathMax(maxprofit,iHigh(_Symbol,PERIOD_M15,i) - openPrice);
      maxBBProfit = MathMax(maxBBProfit,iHigh(_Symbol,PERIOD_M15,i) - bb_120.Upper(indexPosition));
   }

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);


   return true;
}


bool CBreakPC0::CheckPC0Short(CPositionInfo* position)
{
   if(_mode != _TRADE)
      return true;

   CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();

   int countStopedGreenDay = wave.CountStopedGreenDay(indexPosition);

   double openPrice = position.PriceOpen();

   double maxBBProfit = 0;
   for(int i = 1; i <= MathMin(60,indexPosition); i++)
   {
      maxBBProfit = MathMax(maxBBProfit,bb_120.Lower(indexPosition) - iLow(_Symbol,PERIOD_M15,i));
   }


   return true;
}
