#include "..\..\..\..\Filter\OptObj_PC0.mqh"


class CBBM1PC0:public COptObj_PC0
{
   public: virtual bool CheckPC0Long(CPositionInfo* position);
   public: virtual bool CheckPC0Short(CPositionInfo* position);
};


bool CBBM1PC0::CheckPC0Long(CPositionInfo* position)
{
   if(_mode != _TRADE)
      return true;

   int indexPosition = iBarShift(_Symbol,PERIOD_M1,position.Time());
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M1();

   double maxBBProfit = 0;

   //for(int i = 1; i <= MathMin(indexPosition,60); i++)
   //{
   //   maxBBProfit = MathMax(maxBBProfit,iHigh(_Symbol,PERIOD_M5,i) - bb_120.Lower(indexPosition));
   //}

//   if(bb_120.Lower(1) - Bar_M5(1).Close() > PointATR(100) && indexPosition <= 2)
//      return false;
//
//   if(bb_120.Lower(1) - Bar_M5(1).Close() > PointATR(120) && indexPosition <= 4)
//      return false;
//
//   if(Bar_M5(1).IsBear() && Bar_M5(1).BodySize() > PointATR(200) && indexPosition <= 4)
//      return false;
//
//   if(bb_120.CountBarsUnderLower(indexPosition,1) >= 8 && indexPosition <= 10)
//      return false;
//
//   if(maxBBProfit < PointATR(200) && indexPosition > 40)
//      return false;


   return true;
}


bool CBBM1PC0::CheckPC0Short(CPositionInfo* position)
{
   if(_mode != _TRADE)
      return true;

   int indexPosition = iBarShift(_Symbol,PERIOD_M1,position.Time());
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M1();

   //double maxBBProfit = 0;
   //for(int i = 1; i <= MathMin(indexPosition,60); i++)
   //{
   //   maxBBProfit = MathMax(maxBBProfit,bb_120.Upper(indexPosition) - iLow(_Symbol,PERIOD_M5,i));
   //}

//   if(Bar_M5(1).Close() - bb_120.Upper(1) > PointATR(100) && indexPosition <= 2)
//      return false;
//
//   if(Bar_M5(1).Close() - bb_120.Upper(1) > PointATR(120) && indexPosition <= 4)
//      return false;
//
//   if(Bar_M5(1).IsBull() && Bar_M5(1).BodySize() > PointATR(200) && indexPosition <= 4)
//      return false;
//
//   if(bb_120.CountBarsOverUpper(indexPosition,1) >= 8 && indexPosition <= 10)
//      return false;
//
//   if(maxBBProfit < PointATR(200) && indexPosition > 40)
//      return false;


   return true;
}
