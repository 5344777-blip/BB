#include <Arrays\ArrayObj.mqh>
#include "BlueBull_M30_120_HighVol.mqh"


class CArrayBlueBull_M30_120_HighVol : public CArrayMABull
{
   public: CArrayBlueBull_M30_120_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct, CCustomMA* MA,CRed* headRedWave = NULL);

   private: void CalculationPenetrationBBMiddle(int shift = 0);
   protected: virtual CBlueBull_M30_120_HighVol* NewWave() {return new CBlueBull_M30_120_HighVol(_graphicsSettingsStruct,GetPointer(this));};
};


CArrayBlueBull_M30_120_HighVol::CArrayBlueBull_M30_120_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct, CCustomMA* MA,CRed* headRedWave = NULL):
CArrayMABull(graphicsSettingsStruct, MA,headRedWave)
{
}


void CArrayBlueBull_M30_120_HighVol::CalculationPenetrationBBMiddle(int shift = 0)
{
   CRedBull* headRedWave = (CRedBull*)_headRedWave;

   if(headRedWave.TotalGreenDays() == 0)
      return;

   CGreenDayBullAdvanced *firstGreenDayBull = headRedWave.GetGreenDay(0);

   if(iHigh(Symbol(),_timeFrame,1 + shift) >= firstGreenDayBull.GetHigh(shift))
   {
      _isPenetrationBBMiddle = false;
   }

   if(_MA.MA(1 + shift) - iClose(Symbol(),_timeFrame,1 + shift) > PointATR(160))
   {
      _isPenetrationBBMiddle = true;
   }

   if(_MA.MA(1 + shift) - iLow(Symbol(),_timeFrame,1 + shift) > PointATR(200))
   {
      _isPenetrationBBMiddle = true;
   }

   if(Total() > 0)
   {
      CMABull *area = At(Total() - 1);
      if(_MA.CountBarsUnderMA(area.Length(shift),shift) >= 10 && !area.IsFinish() && area.IsStart())
         _isPenetrationBBMiddle = true;
   }
}
