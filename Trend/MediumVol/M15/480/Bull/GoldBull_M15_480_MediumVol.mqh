#include "..\..\..\..\..\Core\Wave\MA\MABull.mqh"


class CGoldBull_M15_480_MediumVol: public CMABull
{
   public: CGoldBull_M15_480_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray);
   public: CGoldBull_M15_480_MediumVol();
   public: ~CGoldBull_M15_480_MediumVol();

   public: CGoldBull_M15_480_MediumVol(const CMABull &waveBlue);
   public: CGoldBull_M15_480_MediumVol(const CGoldBull_M15_480_MediumVol &waveBlue);

   protected: bool IsConditionStart(int shift = 0);
   private: virtual bool IsTouch(int shift = 0);
};


CGoldBull_M15_480_MediumVol::CGoldBull_M15_480_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray):
CMABull(graphicsSettingsStruct,headArray)
{
}


CGoldBull_M15_480_MediumVol::~CGoldBull_M15_480_MediumVol()
{
}


bool CGoldBull_M15_480_MediumVol::IsConditionStart(int shift = 0)
{
   CRedBull* headRedWave = (CRedBull*)(_headArray._headRedWave);

   if(headRedWave.CountStopedGreenDay(iBarShift(Symbol(),_timeFrame, headRedWave.Start())) < 1)
      return false;

   CGreenDayBullAdvanced *lastGreenDay = headRedWave.GetGreenDay(headRedWave.TotalGreenDays() - 1);
   CGreenDayBullAdvanced *lastStopedGreenDay = lastGreenDay.GetIsFinish() ? lastGreenDay : headRedWave.GetGreenDay(headRedWave.TotalGreenDays() - 2);
   CArrayMABull* headArray = (CArrayMABull*)(_headArray);

   if(headArray.Total() > 0)
      if(headArray.At(headArray.Total() - 1).Finish() > lastStopedGreenDay.GetDtFinish())
         return false;

   return IsTouch(shift) && headArray._MA.CountBarsOverMA(24*4,shift) > headArray._MA.CountBarsUnderMA(24*4,shift);
}


bool CGoldBull_M15_480_MediumVol::IsTouch(int shift = 0)
{
   CArrayMABull* headArray = (CArrayMABull*)(_headArray);
   bool result = false;

   result = result ||((headArray._MA.MA(1) - headArray._MA.MA(10)) > PointATR(40) &&
   !headArray._isPenetrationBBMiddle && (headArray._MA.IsTouchTop(1 + shift,90)));


   return result || (!headArray._isPenetrationBBMiddle && (headArray._MA.IsTouchTop(1 + shift,50)));
}
