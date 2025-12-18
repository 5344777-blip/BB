#include <Arrays\ArrayObj.mqh>
#include "GoldBear_M15_480_HighVol.mqh"


class CArrayGoldBear_M15_480_HighVol : public CArrayMABear
{
   public: CArrayGoldBear_M15_480_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct, CCustomMA* MA,CRed* headRedWave = NULL);
   private: void CalculationPenetrationBBMiddle(int shift = 0);
   protected: virtual CGoldBear_M15_480_HighVol* NewWave() {return new CGoldBear_M15_480_HighVol(_graphicsSettingsStruct,GetPointer(this));};
};


CArrayGoldBear_M15_480_HighVol::CArrayGoldBear_M15_480_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct, CCustomMA* MA,CRed* headRedWave = NULL):
CArrayMABear(graphicsSettingsStruct, MA,headRedWave)
{
}


void CArrayGoldBear_M15_480_HighVol::CalculationPenetrationBBMiddle(int shift = 0)
{
   CRedBear* headRedWave = (CRedBear*)_headRedWave;

   if(headRedWave.TotalGreenDays() == 0)
      return;

   CGreenDayBearAdvanced *firstGreenDayBear = headRedWave.GetGreenDay(0);

   if(firstGreenDayBear.GetLow(shift) >= iLow(Symbol(),_timeFrame,1 + shift))
   {
      _isPenetrationBBMiddle = false;
   }

   if(iClose(Symbol(),_timeFrame,1 + shift) - _MA.MA(1 + shift) > PointATR(300))
   {
      _isPenetrationBBMiddle = true;
   }
   
   if(iHigh(Symbol(),_timeFrame,1 + shift) - _MA.MA(1 + shift) > PointATR(400))
   {
      _isPenetrationBBMiddle = true;
   }
   
   if(Total() > 0)
   {
      CMABear *area = At(Total() - 1);
      if(_MA.CountBarsOverMA(area.Length(shift),shift) >= 50 && !area.IsFinish() && area.IsStart())
         _isPenetrationBBMiddle = true;
   }
}
