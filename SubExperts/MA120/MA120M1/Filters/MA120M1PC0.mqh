#include "..\..\..\..\Filter\OptObj_PC0.mqh"


class CMA120M1PC0:public COptObj_PC0
{
   public: virtual bool CheckPC0Long(CPositionInfo* position);
   public: virtual bool CheckPC0Short(CPositionInfo* position);
};


bool CMA120M1PC0::CheckPC0Long(CPositionInfo* position)
{
   if(_mode != _TRADE)
      return true;

   int indexPosition = iBarShift(_Symbol,PERIOD_M1,position.Time());
   CCustomBB* bb_120_M1 = ExtExpert.GetBB_120_M1();

   double maxBBProfit = 0;
   for(int i = 1; i <= MathMin(indexPosition,60); i++)
   {
      maxBBProfit = MathMax(maxBBProfit,iHigh(_Symbol,PERIOD_M1,i) - bb_120_M1.Lower(indexPosition));
   }

//   if(indexPosition <= 2 && bb_120.Middle(1) - Bar(1).Close() > PointATR(100))
//      return false;
//
//   if(indexPosition <= 3 && bb_120.Middle(1) - Bar(1).Close() > PointATR(120))
//      return false;
//
//   if(indexPosition <= 6 && bb_120.Middle(1) - Bar(1).Close() > PointATR(160))
//      return false;


   return true;
}


bool CMA120M1PC0::CheckPC0Short(CPositionInfo* position)
{
   if(_mode != _TRADE)
      return true;

   CCustomBB* bb_120_M1 = ExtExpert.GetBB_120_M1();
   int indexPosition = iBarShift(_Symbol,PERIOD_M1,position.Time());

   double maxBBProfit = 0;
   for(int i = 1; i <= MathMin(indexPosition,60); i++)
   {
      maxBBProfit = MathMax(maxBBProfit,bb_120_M1.Upper(indexPosition) - iLow(_Symbol,PERIOD_M1,i));
   }

//   if(indexPosition <= 2 && Bar(1).Close() - bb_120.Middle(1) > PointATR(100))
//      return false;
//
//   if(indexPosition <= 3 && Bar(1).Close() - bb_120.Middle(1) > PointATR(120))
//      return false;
//
//   if(indexPosition <= 6 && Bar(1).Close() - bb_120.Middle(1) > PointATR(160))
//      return false;


   return true;
}
