#include "OptObj.mqh"

class COptObj_PC0 : public COptObj
{
   public: COptObj_PC0();
   public: virtual bool CheckPC0Long(CPositionInfo* position) = 0;
   public: virtual bool CheckPC0Short(CPositionInfo* position) = 0;
};


COptObj_PC0::COptObj_PC0()
{
   //_filterType = PC0;
   SetMode();
}
