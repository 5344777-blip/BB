#include <Arrays\ArrayObj.mqh>
#include "BlueBear_M15_120_MediumVol.mqh"


class CArrayBlueBear_M15_120_MediumVol : public CArrayMABear
{
   public: CArrayBlueBear_M15_120_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct, CCustomMA* MA,CRed* headRedWave = NULL);

   private: void CalculationPenetrationBBMiddle(int shift = 0);
   protected: virtual CBlueBear_M15_120_MediumVol* NewWave() {return new CBlueBear_M15_120_MediumVol(_graphicsSettingsStruct,GetPointer(this));};
};


CArrayBlueBear_M15_120_MediumVol::CArrayBlueBear_M15_120_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct, CCustomMA* MA,CRed* headRedWave = NULL):
CArrayMABear(graphicsSettingsStruct, MA,headRedWave)
{
}


void CArrayBlueBear_M15_120_MediumVol::CalculationPenetrationBBMiddle(int shift = 0)
{
   CRedBear* headRedWave = (CRedBear*)_headRedWave;

   if(headRedWave.TotalGreenDays() == 0)
      return;

   CGreenDayBearAdvanced *firstGreenDayBear = headRedWave.GetGreenDay(0);

   if(firstGreenDayBear.GetLow(shift) >= iLow(Symbol(),_timeFrame,1 + shift))
   {
      _isPenetrationBBMiddle = false;
   }

   if(iClose(Symbol(),_timeFrame,1 + shift) - _MA.MA(1 + shift) > PointATR(80))
   {
      _isPenetrationBBMiddle = true;
   }

   if(iHigh(Symbol(),_timeFrame,1 + shift) - _MA.MA(1 + shift) > PointATR(160))
   {
      _isPenetrationBBMiddle = true;
   }

   if(Total() > 0)
   {
      CMABear *area = At(Total() - 1);
      if(_MA.CountBarsOverMA(area.Length(shift),shift) >= 16 && !area.IsFinish() && area.IsStart())
         _isPenetrationBBMiddle = true;
   }
}
