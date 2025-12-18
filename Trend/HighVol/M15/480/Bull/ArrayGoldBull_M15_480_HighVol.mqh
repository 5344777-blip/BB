#include <Arrays\ArrayObj.mqh>
#include "GoldBull_M15_480_HighVol.mqh"


class CArrayGoldBull_M15_480_HighVol : public CArrayMABull
{
   public: CArrayGoldBull_M15_480_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct, CCustomMA* MA,CRed* headRedWave = NULL);
   private: void CalculationPenetrationBBMiddle(int shift = 0);
   protected: virtual CGoldBull_M15_480_HighVol* NewWave() {return new CGoldBull_M15_480_HighVol(_graphicsSettingsStruct,GetPointer(this));};
};


CArrayGoldBull_M15_480_HighVol::CArrayGoldBull_M15_480_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct, CCustomMA* MA,CRed* headRedWave = NULL):
CArrayMABull(graphicsSettingsStruct, MA,headRedWave)
{
}


void CArrayGoldBull_M15_480_HighVol::CalculationPenetrationBBMiddle(int shift = 0)
{
   CRedBull* headRedWave = (CRedBull*)_headRedWave;

   if(headRedWave.TotalGreenDays() == 0)
      return;

   CGreenDayBullAdvanced *firstGreenDayBull = headRedWave.GetGreenDay(0);

   if(iHigh(Symbol(),_timeFrame,1 + shift) >= firstGreenDayBull.GetHigh(shift))
   {
      _isPenetrationBBMiddle = false;
   }

   if(_MA.MA(1 + shift) - iClose(Symbol(),_timeFrame,1 + shift) > PointATR(300))
   {
      _isPenetrationBBMiddle = true;
   }
   
   if(_MA.MA(1 + shift) - iLow(Symbol(),_timeFrame,1 + shift) > PointATR(400))
   {
      _isPenetrationBBMiddle = true;
   }
   
   if(Total() > 0)
   {
      CMABull *area = At(Total() - 1);
      if(_MA.CountBarsUnderMA(area.Length(shift),shift) >= 50 && !area.IsFinish() && area.IsStart())
         _isPenetrationBBMiddle = true;
   }
}
