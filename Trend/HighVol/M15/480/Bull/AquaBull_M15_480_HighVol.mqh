#include "..\..\..\..\..\Core\Wave\Aqua\AquaBull.mqh"


class CAquaBull_GPB_M15_480_HighVol: public CAquaBull
{
   public: CAquaBull_GPB_M15_480_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArraySubWave* headArray);
   public: ~CAquaBull_GPB_M15_480_HighVol();

   protected: virtual bool IsConditionFinish(int shift = 0);
   protected: virtual bool IsConditionSpecial(int shift = 0);
   private: virtual bool IsTouch(int shift = 0);
};


CAquaBull_GPB_M15_480_HighVol::CAquaBull_GPB_M15_480_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArraySubWave* headArray):
CAquaBull(graphicsSettingsStruct,headArray)
{
}


CAquaBull_GPB_M15_480_HighVol::~CAquaBull_GPB_M15_480_HighVol()
{
}


bool CAquaBull_GPB_M15_480_HighVol::IsConditionFinish(int shift = 0)
{
   CRedBull* headWave = (CRedBull*)(_headArray._headRedWave);

   int countGreensDays = headWave.TotalGreenDays();
   CGreenDay *lastGreenDayBull = headWave.GetGreenDay(countGreensDays - 1);

   if(IsSpecial())
   {
      int indexStart = Bars(Symbol(),_timeFrame,lastGreenDayBull.dtStartGreenDay,iTime(Symbol(),_timeFrame,1 + shift));

      if(indexStart == 1)
         return true;
   }

   if(IsSpecial())
      if(IsTouch(shift))
         return true;

   CArrayAquaBull* headArray = (CArrayAquaBull*)(_headArray);
   CRed* headRedWave = (CRed*)(_headArray._headRedWave);

   if(headArray._isPenetrationBBMiddle)
      return true;


   return false;
}


bool CAquaBull_GPB_M15_480_HighVol::IsConditionSpecial(int shift = 0)
{
   CRedBull* headWave = (CRedBull*)(_headArray._headRedWave);

   if(headWave.TotalGreenDays() == 0)
      return false;

   CGreenDayBullAdvanced *firstGreenDayBull = headWave.GetGreenDay(0);

   if(IsStart() && !IsSpecial())
      if(firstGreenDayBull.GetHigh(shift) - iHigh(Symbol(),_timeFrame,1 + shift) <= PointATR(50))
         return true;


   return false;
}


bool CAquaBull_GPB_M15_480_HighVol::IsTouch(int shift = 0)
{
   CArrayAquaBull* headArray = (CArrayAquaBull*)(_headArray);
   CRedBull* headRedWave = (CRedBull*)headArray._headRedWave;
   int shiftDay = 1 + iBarShift(_Symbol, PERIOD_D1, iTime(_Symbol, _timeFrame, 1 + shift));

   bool result = false;

   result = result || (headRedWave.m_BB.Lower(1 + shift) - headRedWave.m_BB.Lower(50 + shift) > PointATR(300, shiftDay) &&
   (headRedWave.m_BB.IsTouchLowerTop(1 + shift,200)));

   result = result || (headRedWave.m_BB.Upper(1 + shift) - headRedWave.m_BB.Lower(1 + shift) > PointATR(2000, shiftDay) &&
   (headRedWave.m_BB.IsTouchLowerTop(1 + shift,250)));

   result = (result && !headArray._isPenetrationBBMiddle ) || (!headArray._isPenetrationBBMiddle &&
   (headRedWave.m_BB.IsTouchLowerTop(1 + shift,150)));


   return result;
}
