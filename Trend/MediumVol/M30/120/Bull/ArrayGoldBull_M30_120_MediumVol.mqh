#include <Arrays\ArrayObj.mqh>
#include "GoldBull_M30_120_MediumVol.mqh"


class CArrayGoldBull_M30_120_MediumVol : public CArrayMABull
{
   public: CArrayGoldBull_M30_120_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct, CCustomMA* MA,CRed* headRedWave = NULL);
   private: void CalculationPenetrationBBMiddle(int shift = 0);
   protected: virtual CGoldBull_M30_120_MediumVol* NewWave() {return new CGoldBull_M30_120_MediumVol(_graphicsSettingsStruct,GetPointer(this));};
};


CArrayGoldBull_M30_120_MediumVol::CArrayGoldBull_M30_120_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct, CCustomMA* MA,CRed* headRedWave = NULL):
CArrayMABull(graphicsSettingsStruct, MA,headRedWave)
{
}


void CArrayGoldBull_M30_120_MediumVol::CalculationPenetrationBBMiddle(int shift = 0)
{
   CRedBull* headRedWave = (CRedBull*)_headRedWave;

   if(headRedWave.TotalGreenDays() == 0)
      return;

   CGreenDayBullAdvanced *firstGreenDayBull = headRedWave.GetGreenDay(0);

   if(iHigh(Symbol(),_timeFrame,1 + shift) >= firstGreenDayBull.GetHigh(shift))
   {
      _isPenetrationBBMiddle = false;
   }

   if(_MA.MA(1 + shift) - iClose(Symbol(),_timeFrame,1 + shift) > PointATR(120))
   {
      _isPenetrationBBMiddle = true;
   }
   
   if(_MA.MA(1 + shift) - iLow(Symbol(),_timeFrame,1 + shift) > PointATR(240))
   {
      _isPenetrationBBMiddle = true;
   }
   
   if(Total() > 0)
   {
      CMABull *area = At(Total() - 1);
      if(_MA.CountBarsUnderMA(area.Length(shift),shift) >= 18 && !area.IsFinish() && area.IsStart())
         _isPenetrationBBMiddle = true;
   }
}
