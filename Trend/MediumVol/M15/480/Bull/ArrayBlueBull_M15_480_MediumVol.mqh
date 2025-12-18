#include <Arrays\ArrayObj.mqh>
#include "BlueBull_M15_480_MediumVol.mqh"


class CArrayBlueBull_M15_480_MediumVol : public CArrayMABull
{
   public: CArrayBlueBull_M15_480_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct, CCustomMA* MA,CRed* headRedWave = NULL);

   private: void CalculationPenetrationBBMiddle(int shift = 0);
   protected: virtual CBlueBull_M15_480_MediumVol* NewWave() {return new CBlueBull_M15_480_MediumVol(_graphicsSettingsStruct,GetPointer(this));};
};


CArrayBlueBull_M15_480_MediumVol::CArrayBlueBull_M15_480_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct, CCustomMA* MA,CRed* headRedWave = NULL):
CArrayMABull(graphicsSettingsStruct, MA,headRedWave)
{
}


void CArrayBlueBull_M15_480_MediumVol::CalculationPenetrationBBMiddle(int shift = 0)
{
   CRedBull* headRedWave = (CRedBull*)_headRedWave;

   if(headRedWave.TotalGreenDays() == 0)
      return;

   CGreenDayBullAdvanced *firstGreenDayBull = headRedWave.GetGreenDay(0);

   if(iHigh(Symbol(),_timeFrame,1 + shift) >= firstGreenDayBull.GetHigh(shift))
   {
      _isPenetrationBBMiddle = false;
   }

   if(_MA.MA(1 + shift) - iClose(Symbol(),_timeFrame,1 + shift) > PointATR(110))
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
