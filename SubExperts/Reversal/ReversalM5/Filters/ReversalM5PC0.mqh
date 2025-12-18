#include "..\..\..\..\Filter\OptObj_PC0.mqh"


class CReversalM5PC0:public COptObj_PC0
{
   public: virtual bool CheckPC0Long(CPositionInfo* position);
   public: virtual bool CheckPC0Short(CPositionInfo* position);
};


bool CReversalM5PC0::CheckPC0Long(CPositionInfo* position)
{
   if(_mode != _TRADE)
      return true;

   CCustomBB* bb_120M5 = ExtExpert.GetBB_120_M5();

   int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());
   double openPrice = position.PriceOpen();

   double maxHProfit = 0;
   for(int i = 1; i <= MathMin(indexPosition,60); i++)
   {
      maxHProfit = MathMax(maxHProfit,iHigh(_Symbol,PERIOD_M5,i) - bb_120M5.Middle(indexPosition));
   }
   double bbProfitBull = iHigh(_Symbol,PERIOD_M5,1) - bb_120M5.Middle(indexPosition);
   
   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);


   if(indexPosition <= 1 && Bar_M5(1).BodySize() > PointATR(260) && Bar_M5(1).IsBear() && Bar_M5(1).Close() < bb_120M5.Middle(1) - PointATR(60))
      return false;

   if(indexPosition >= 2 && indexPosition <= 3 && Bar_M5(1).BodySize() > PointATR(140) && Bar_M5(1).IsBear())
      return false;

   if(indexPosition >= 4 && indexPosition <= 8 && Bar_M5(1).BodySize() > PointATR(200) && Bar_M5(1).IsBear())
      return false;

   if(indexPosition <= 10 && bbProfitBull > PointATR(700) && IsDayHighBarsM5(1))
      return false;


   return true;
}


bool CReversalM5PC0::CheckPC0Short(CPositionInfo* position)
{
   if(_mode != _TRADE)
      return true;

   CCustomBB* bb_120M5 = ExtExpert.GetBB_120_M5();

   int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());
   double openPrice = position.PriceOpen();

   double maxHProfit = 0;
   for(int i = 1; i <= MathMin(indexPosition,60); i++)
   {
      maxHProfit = MathMax(maxHProfit,bb_120M5.Middle(indexPosition) - iLow(_Symbol,PERIOD_M5,i));
   }
   double bbProfitBear = bb_120M5.Middle(indexPosition) - iLow(_Symbol,PERIOD_M5,1);

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   if(indexPosition <= 1 && Bar_M5(1).BodySize() > PointATR(260) && Bar_M5(1).IsBull() && Bar_M5(1).Close() > bb_120M5.Middle(1) + PointATR(60))
      return false;

   if(indexPosition >= 2 && indexPosition <= 3  && Bar_M5(1).BodySize() > PointATR(140) && Bar_M5(1).IsBull())
      return false;
      
   if(indexPosition >= 4 && indexPosition <= 8 && Bar_M5(1).BodySize() > PointATR(200) && Bar_M5(1).IsBull())
      return false;

   if(indexPosition <= 10 && bbProfitBear > PointATR(700) && IsDayLowBarsM5(1))
      return false;


   return true;
}
