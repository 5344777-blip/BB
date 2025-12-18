#include <Arrays\ArrayObj.mqh>

#include "AquaBear_M30_120_HighVol.mqh"

class CArrayAquaBear_M30_120_HighVol : public CArrayAquaBear
{
   public: CArrayAquaBear_M30_120_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL);

   private: void CalculationPenetrationBBMiddle(int shift = 0);
   protected: virtual CAquaBear_M30_120_HighVol* NewWave() {return new CAquaBear_M30_120_HighVol(_graphicsSettingsStruct,GetPointer(this));}
};


CArrayAquaBear_M30_120_HighVol::CArrayAquaBear_M30_120_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL):
CArrayAquaBear(graphicsSettingsStruct,headRedWave)
{
}


void CArrayAquaBear_M30_120_HighVol::CalculationPenetrationBBMiddle(int shift = 0)
{
   CRedBear* headRedWave = (CRedBear*)_headRedWave;

   if(headRedWave.TotalGreenDays() == 0)
      return;

   CGreenDayBearAdvanced *firstGreenDayBear = headRedWave.GetGreenDay(0);
   int shiftDay = 1 + iBarShift(_Symbol, PERIOD_D1, iTime(_Symbol, _timeFrame, 1 + shift));

   if(firstGreenDayBear.GetLow(shift) >= iLow(Symbol(),_timeFrame,1 + shift))
   {
      _isPenetrationBBMiddle = false;
   }

   if(iClose(Symbol(),_timeFrame,1 + shift) - headRedWave.m_BB.Upper(1 + shift) > PointATR(200, shiftDay))
   {
      _isPenetrationBBMiddle = true;
   }

   if(iHigh(Symbol(),_timeFrame,1 + shift) - headRedWave.m_BB.Upper(1 + shift) > PointATR(260, shiftDay))
   {
      _isPenetrationBBMiddle = true;
   }

   if(Total() > 0)
   {
      CArea *area = At(Total() - 1);
      if(headRedWave.m_BB.CountBarsOverUpper(area.Length(shift),shift) > 4 && !area.IsFinish() && area.IsStart())
         _isPenetrationBBMiddle = true;
   }
}
