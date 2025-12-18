#include "..\..\..\..\Filter\OptObj_PC0.mqh"


class CMA120H1PC0:public COptObj_PC0
{
   public: virtual bool CheckPC0Long(CPositionInfo* position);
   public: virtual bool CheckPC0Short(CPositionInfo* position);
};


bool CMA120H1PC0::CheckPC0Long(CPositionInfo* position)
{
   if(_mode != _OFF)
      return true;

   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();

   double maxBBProfit = 0;
   for(int i = 1; i <= MathMin(indexPosition,60); i++)
   {
      maxBBProfit = MathMax(maxBBProfit,iHigh(_Symbol,PERIOD_M15,i) - BB_120H1.Lower(indexPosition));
   }

//   if(BB_120H1.Lower(1) - Bar(1).Close() > PointATR(100) && indexPosition <= 4)
//      return false;
//
//   if(Bar(1).IsBear() && Bar(1).BodySize() > PointATR(220) && indexPosition <= 2)
//      return false;
//
//   if(BB_120H1.CountBarsUnderLower(indexPosition,1) >= 8 && indexPosition <= 10)
//      return false;
//
//   if(maxBBProfit < PointATR(200) && indexPosition > 40)
//      return false;


   return true;
}


bool CMA120H1PC0::CheckPC0Short(CPositionInfo* position)
{
   if(_mode != _OFF)
      return true;

   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();

   double maxBBProfit = 0;
   for(int i = 1; i <= MathMin(indexPosition,60); i++)
   {
      maxBBProfit = MathMax(maxBBProfit,BB_120H1.Upper(indexPosition) - iLow(_Symbol,PERIOD_M15,i));
   }

//   if(Bar(1).Close() - BB_120H1.Upper(1) > PointATR(100) && indexPosition <= 4)
//      return false;
//
//   if(Bar(1).IsBull() && Bar(1).BodySize() > PointATR(220) && indexPosition <= 2)
//      return false;
//
//   if(BB_120H1.CountBarsOverUpper(indexPosition,1) >= 8 && indexPosition <= 10)
//      return false;
//
//   if(maxBBProfit < PointATR(200) && indexPosition > 40)
//      return false;


   return true;
}
