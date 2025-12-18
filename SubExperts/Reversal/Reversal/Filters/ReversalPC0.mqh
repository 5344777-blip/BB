#include "..\..\..\..\Filter\OptObj_PC0.mqh"


class CReversalPC0:public COptObj_PC0
{
   public: virtual bool CheckPC0Long(CPositionInfo* position);
   public: virtual bool CheckPC0Short(CPositionInfo* position);
};


bool CReversalPC0::CheckPC0Long(CPositionInfo* position)
{
   if(_mode != _TRADE)
      return true;

   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   double openPrice = position.PriceOpen();

   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();

   //double maxHProfit = 0;
   //for(int i = 1; i <= MathMin(indexPosition,60); i++)
   //{
   //   maxHProfit = MathMax(maxHProfit,iHigh(_Symbol,PERIOD_M15,i) - iLow(_Symbol,PERIOD_M15,wave.IndexLow()));
   //}
   double bbProfitBull = iHigh(_Symbol,PERIOD_M15,1) - bb_120.Middle(indexPosition);
   
   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

// SL

   if(indexPosition <= 1 && Bar(1).BodySize() > PointATR(180) && Bar(1).IsBear() && Bar(1).Close() < bb_120.Middle(1) - PointATR(160))
      return false;

   if(indexPosition >= 2 && indexPosition <= 3 && Bar(1).BodySize() > PointATR(160) && Bar(1).IsBear())
      return false;

   if(indexPosition >= 4 && indexPosition <= 8 && Bar(1).BodySize() > PointATR(300) && Bar(1).IsBear())
      return false;

   if(indexPosition <= 10 && bbProfitBull > PointATR(700) && IsDayHighBarsM15(1))
      return false;


   return true;
}


bool CReversalPC0::CheckPC0Short(CPositionInfo* position)
{
   if(_mode != _TRADE)
      return true;

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   double openPrice = position.PriceOpen();

   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();

   //double maxHProfit = 0;
   //for(int i = 1; i <= MathMin(indexPosition,60); i++)
   //{
   //   maxHProfit = MathMax(maxHProfit,iHigh(_Symbol,PERIOD_M15,wave.IndexHigh()) - iLow(_Symbol,PERIOD_M15,i));
   //}

   double bbProfitBear = bb_120.Middle(indexPosition) - iLow(_Symbol,PERIOD_M15,1);

// SL

   if(indexPosition <= 1 && Bar(1).BodySize() > PointATR(180) && Bar(1).IsBull() && Bar(1).Close() > bb_120.Middle(1) + PointATR(160))
      return false;

   if(indexPosition >= 2 && indexPosition <= 3  && Bar(1).BodySize() > PointATR(160) && Bar(1).IsBull())
      return false;
      
   if(indexPosition >= 4 && indexPosition <= 8 && Bar(1).BodySize() > PointATR(300) && Bar(1).IsBull())
      return false;

   if(indexPosition <= 10 && bbProfitBear > PointATR(700) && IsDayLowBarsM15(1))
      return false;


   return true;
}
