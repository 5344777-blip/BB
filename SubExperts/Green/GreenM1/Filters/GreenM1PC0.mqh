#include "..\..\..\..\Filter\OptObj_PC0.mqh"


class CGreenM1PC0:public COptObj_PC0
{
   public: virtual bool CheckPC0Long(CPositionInfo* position);
   public: virtual bool CheckPC0Short(CPositionInfo* position);
};


bool CGreenM1PC0::CheckPC0Long(CPositionInfo* position)
{
   if(_mode != _TRADE)
      return true;

   CCustomBB* bb_120M1 = ExtExpert.GetBB_120_M1();

   CArrayRed *arrayWaveM1 = ExtExpert.arrayWaveBearM1;
   CRedBear *waveM1 = arrayWaveM1.At(arrayWaveM1.Total() - 1);

   int indexPosition = iBarShift(_Symbol,PERIOD_M1,position.Time());
   double openPrice = position.PriceOpen();

   double maxHProfit = 0;

   for(int i = 1; i <= MathMin(indexPosition,60); i++)
   {
      maxHProfit = MathMax(maxHProfit,iHigh(_Symbol,PERIOD_M1,i) - iLow(_Symbol,PERIOD_M1,waveM1.IndexLow()));
   }

   if(indexPosition <= 2 && Bar_M1(1).BodySize() > PointATR(200) && Bar_M1(1).IsBear())
      return false;

   if(waveM1.IndexLow() >= 70 && maxHProfit < PointATR(300))
      return false;


   return true;
}


bool CGreenM1PC0::CheckPC0Short(CPositionInfo* position)
{
   if(_mode != _TRADE)
      return true;

   CCustomBB* bb_120M1 = ExtExpert.GetBB_120_M1();

   CArrayRed *arrayWaveM1 = ExtExpert.arrayWaveBullM1;
   CRedBull *waveM1 = arrayWaveM1.At(arrayWaveM1.Total() - 1);

   int indexPosition = iBarShift(_Symbol,PERIOD_M1,position.Time());
   double openPrice = position.PriceOpen();

   double maxHProfit = 0;

   for(int i = 1; i <= MathMin(indexPosition,60); i++)
   {
      maxHProfit = MathMax(maxHProfit,iHigh(_Symbol,PERIOD_M1,waveM1.IndexHigh()) - iLow(_Symbol,PERIOD_M1,i));
   }

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

// SL

   if(indexPosition <= 2 && Bar_M1(1).BodySize() > PointATR(200) && Bar_M1(1).IsBull())
      return false;

   if(waveM1.IndexHigh() >= 70 && maxHProfit < PointATR(300))
      return false;


   return true;
}
