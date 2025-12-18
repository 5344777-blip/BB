#include <Arrays\ArrayObj.mqh>

#include "AquaBull_M30_120_MediumVol.mqh"

class CArrayAquaBull_M30_120_MediumVol : public CArrayAquaBull
{
   public: CArrayAquaBull_M30_120_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL);

   private: void CalculationPenetrationBBMiddle(int shift = 0);
   protected: virtual CAquaBull_M30_120_MediumVol* NewWave() {return new CAquaBull_M30_120_MediumVol(_graphicsSettingsStruct,GetPointer(this));}
};


CArrayAquaBull_M30_120_MediumVol::CArrayAquaBull_M30_120_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL):
CArrayAquaBull(graphicsSettingsStruct,headRedWave)
{
}


void CArrayAquaBull_M30_120_MediumVol::CalculationPenetrationBBMiddle(int shift = 0)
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

   if(headRedWave.m_BB.Lower(1 + shift) - iClose(Symbol(),_timeFrame,1 + shift) > PointATR(180, shiftDay))
   {
      _isPenetrationBBMiddle = true;
   }

   if(headRedWave.m_BB.Lower(1 + shift) - iLow(Symbol(),_timeFrame,1 + shift) > PointATR(240, shiftDay))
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
