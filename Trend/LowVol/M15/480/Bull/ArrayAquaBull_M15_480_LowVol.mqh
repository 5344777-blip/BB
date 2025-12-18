#include <Arrays\ArrayObj.mqh>

#include "AquaBull_M15_480_LowVol.mqh"

class CArrayAquaBull_M15_480_LowVol : public CArrayAquaBull
{
   public: CArrayAquaBull_M15_480_LowVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL);

   private: void CalculationPenetrationBBMiddle(int shift = 0);
   protected: virtual CAquaBull_GPB_M15_480_LowVol* NewWave() {return new CAquaBull_GPB_M15_480_LowVol(_graphicsSettingsStruct,GetPointer(this));}
};


CArrayAquaBull_M15_480_LowVol::CArrayAquaBull_M15_480_LowVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL):
CArrayAquaBull(graphicsSettingsStruct,headRedWave)
{
}


void CArrayAquaBull_M15_480_LowVol::CalculationPenetrationBBMiddle(int shift = 0)
{
   CRedBull* headRedWave = (CRedBull*)_headRedWave;

   if(headRedWave.TotalGreenDays() == 0)
      return;

   CGreenDayBullAdvanced *firstGreenDayBull = headRedWave.GetGreenDay(0);
   int shiftDay = 1 + iBarShift(_Symbol, PERIOD_D1, iTime(_Symbol, _timeFrame, 1 + shift));

   if(iHigh(Symbol(),_timeFrame,1 + shift) >= firstGreenDayBull.GetHigh(shift))
   {
      _isPenetrationBBMiddle = false;
   }

   if(headRedWave.m_BB.Lower(1 + shift) - iClose(Symbol(),_timeFrame,1 + shift) > PointATR(120, shiftDay))
   {
      _isPenetrationBBMiddle = true;
   }

   if(headRedWave.m_BB.Lower(1 + shift) - iLow(Symbol(),_timeFrame,1 + shift) > PointATR(200, shiftDay))
   {
      _isPenetrationBBMiddle = true;
   }

   if(Total() > 0)
   {
      CArea *area = At(Total() - 1);
      if(headRedWave.m_BB.CountBarsUnderLower(area.Length(shift),shift) > 10 && !area.IsFinish() && area.IsStart())
         _isPenetrationBBMiddle = true;
   }
}
