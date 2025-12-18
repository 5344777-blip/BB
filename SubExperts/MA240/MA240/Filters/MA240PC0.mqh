#include "..\..\..\..\Filter\OptObj_PC0.mqh"


class CMA240PC0:public COptObj_PC0
{
   public: virtual bool CheckPC0Long(CPositionInfo* position);
   public: virtual bool CheckPC0Short(CPositionInfo* position);
};


bool CMA240PC0::CheckPC0Long(CPositionInfo* position)
{
   if(_mode != _OFF)
      return true;

   CCustomMA* MA_240 = ExtExpert.GetMA_240_M15();
   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

   if(indexPosition <= 2 && MA_240.MA(1) - Bar(1).Close() > PointATR(0))
      return false;

   if(indexPosition <= 3 && MA_240.MA(1) - Bar(1).Close() > PointATR(60))
      return false;

   if(indexPosition <= 6 && MA_240.MA(1) - Bar(1).Close() > PointATR(160))
      return false;


   return true;
}


bool CMA240PC0::CheckPC0Short(CPositionInfo* position)
{
   if(_mode != _OFF)
      return true;

   CCustomMA* MA_240 = ExtExpert.GetMA_240_M15();
   int indexPosition = iBarShift(_Symbol,PERIOD_M15,position.Time());

   if(indexPosition <= 2 && Bar(1).Close() - MA_240.MA(1) > PointATR(0))
      return false;

   if(indexPosition <= 3 && Bar(1).Close() - MA_240.MA(1) > PointATR(60))
      return false;

   if(indexPosition <= 6 && Bar(1).Close() - MA_240.MA(1) > PointATR(160))
      return false;


   return true;
}
