#include "..\..\..\..\..\Core\Wave\MA\MABear.mqh"


class CGoldBear_M30_120_MediumVol: public CMABear
{
   public: CGoldBear_M30_120_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray);
   public: CGoldBear_M30_120_MediumVol(){};
   public: ~CGoldBear_M30_120_MediumVol();

   //public: CGoldBear_M30_120_MediumVol(const CMABear &waveBlue);
   //public: CGoldBear_M30_120_MediumVol(const CGoldBear_M30_120_MediumVol &waveBlue);

   protected: bool IsConditionStart(int shift = 0);
   private: virtual bool IsTouch(int shift = 0);
};


CGoldBear_M30_120_MediumVol::CGoldBear_M30_120_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray):
CMABear(graphicsSettingsStruct, headArray)
{
}


CGoldBear_M30_120_MediumVol::~CGoldBear_M30_120_MediumVol()
{
}


bool CGoldBear_M30_120_MediumVol::IsConditionStart(int shift = 0)
{
   CRedBear* headRedWave = (CRedBear*)(_headArray._headRedWave);

   if(headRedWave.CountStopedGreenDay(iBarShift(Symbol(),_timeFrame, headRedWave.Start())) < 1)
      return false;

   CGreenDayBearAdvanced *lastGreenDay = headRedWave.GetGreenDay(headRedWave.TotalGreenDays() - 1);
   CGreenDayBearAdvanced *lastStopedGreenDay = lastGreenDay.GetIsFinish() ? lastGreenDay : headRedWave.GetGreenDay(headRedWave.TotalGreenDays() - 2);
   CArrayMABear* headArray = (CArrayMABear*)(_headArray);

   if(headArray.Total() > 0)
      if(headArray.At(headArray.Total() - 1).Finish() > lastStopedGreenDay.GetDtFinish())
         return false;

   return IsTouch(shift) && headArray._MA.CountBarsOverMA(24*4,shift) < headArray._MA.CountBarsUnderMA(24*4,shift);
}


bool CGoldBear_M30_120_MediumVol::IsTouch(int shift = 0)
{
   CArrayMABear* headArray = (CArrayMABear*)(_headArray);
   bool result = false;

   result = result ||((headArray._MA.MA(10) - headArray._MA.MA(1)) > PointATR(20) && !headArray._isPenetrationBBMiddle &&
   (headArray._MA.IsTouchBottom(1 + shift,80)));


   return result || (!headArray._isPenetrationBBMiddle && (headArray._MA.IsTouchBottom(1 + shift,30)));
}
