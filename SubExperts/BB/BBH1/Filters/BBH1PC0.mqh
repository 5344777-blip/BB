#include "..\..\..\..\Filter\OptObj_PC0.mqh"


class CBBH1PC0:public COptObj_PC0
{
   public: virtual bool CheckPC0Long(CPositionInfo* position);
   public: virtual bool CheckPC0Short(CPositionInfo* position);
};


bool CBBH1PC0::CheckPC0Long(CPositionInfo* position)
{
   if(_mode != _OFF)
      return true;

   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();

   double maxBBProfit = 0;


   return true;
}


bool CBBH1PC0::CheckPC0Short(CPositionInfo* position)
{
   if(_mode != _OFF)
      return true;

   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();


   return true;
}
