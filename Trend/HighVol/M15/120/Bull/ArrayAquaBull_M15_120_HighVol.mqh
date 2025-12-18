#include <Arrays\ArrayObj.mqh>

#include "AquaBull_M15_120_HighVol.mqh"

class CArrayAquaBull_M15_120_HighVol : public CArrayAquaBull
{
   public: CArrayAquaBull_M15_120_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL);

   private: void CalculationPenetrationBBMiddle(int shift = 0);
   protected: virtual CAquaBull_M15_120_HighVol* NewWave() {return new CAquaBull_M15_120_HighVol(_graphicsSettingsStruct,GetPointer(this));}
};


CArrayAquaBull_M15_120_HighVol::CArrayAquaBull_M15_120_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL):
CArrayAquaBull(graphicsSettingsStruct,headRedWave)
{
}


void CArrayAquaBull_M15_120_HighVol::CalculationPenetrationBBMiddle(int shift = 0)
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

   if(headRedWave.m_BB.Lower(1 + shift) - iClose(Symbol(),_timeFrame,1 + shift) > PointATR(140, shiftDay))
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
      if(headRedWave.m_BB.CountBarsUnderLower(area.Length(shift),shift) > 4 && !area.IsFinish() && area.IsStart())
         _isPenetrationBBMiddle = true;
   }
}
