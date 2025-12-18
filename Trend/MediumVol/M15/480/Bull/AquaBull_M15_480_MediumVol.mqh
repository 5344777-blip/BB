#include "..\..\..\..\..\Core\Wave\Aqua\AquaBull.mqh"


class CAquaBull_GPB_M15_480_MediumVol: public CAquaBull
{
   public: CAquaBull_GPB_M15_480_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArraySubWave* headArray);
   public: ~CAquaBull_GPB_M15_480_MediumVol();

   protected: virtual bool IsConditionFinish(int shift = 0);
   protected: virtual bool IsConditionSpecial(int shift = 0);
   private: virtual bool IsTouch(int shift = 0);
};


CAquaBull_GPB_M15_480_MediumVol::CAquaBull_GPB_M15_480_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArraySubWave* headArray):
CAquaBull(graphicsSettingsStruct,headArray)
{
}


CAquaBull_GPB_M15_480_MediumVol::~CAquaBull_GPB_M15_480_MediumVol()
{
}


bool CAquaBull_GPB_M15_480_MediumVol::IsConditionFinish(int shift = 0)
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


bool CAquaBull_GPB_M15_480_MediumVol::IsConditionSpecial(int shift = 0)
{
   CRedBull* headWave = (CRedBull*)(_headArray._headRedWave);

   if(headWave.TotalGreenDays() == 0)
      return false;

   CGreenDayBullAdvanced *firstGreenDayBull = headWave.GetGreenDay(0);

   if(IsStart() && !IsSpecial())
      if(firstGreenDayBull.GetHigh(shift) - iHigh(Symbol(),_timeFrame,1 + shift) <= PointATR(15))
         return true;


   return false;
}


bool CAquaBull_GPB_M15_480_MediumVol::IsTouch(int shift = 0)
{
   CArrayAquaBull* headArray = (CArrayAquaBull*)(_headArray);
   CRedBull* headRedWave = (CRedBull*)headArray._headRedWave;
   int shiftDay = 1 + iBarShift(_Symbol, PERIOD_D1, iTime(_Symbol, _timeFrame, 1 + shift));

   bool result = false;

   result = result || (headRedWave.m_BB.Lower(1 + shift) - headRedWave.m_BB.Lower(5 + shift) > PointATR(60, shiftDay) &&
   (headRedWave.m_BB.IsTouchLowerTop(1 + shift,230)));

   result = result || (headRedWave.m_BB.Lower(1 + shift) - headRedWave.m_BB.Lower(5 + shift) > PointATR(10, shiftDay) &&
   (headRedWave.m_BB.IsTouchLowerTop(1 + shift,150)));
   
   result = result || (headRedWave.m_BB.Upper(1 + shift) - headRedWave.m_BB.Lower(1 + shift) > PointATR(1400, shiftDay) &&
   (headRedWave.m_BB.IsTouchLowerTop(1 + shift,120)));

   result = result || (headRedWave.m_BB.Upper(1 + shift) - headRedWave.m_BB.Lower(1 + shift) < PointATR(1000, shiftDay) &&
   (headRedWave.m_BB.IsTouchLowerTop(1 + shift,160)));

   result = (result && !headArray._isPenetrationBBMiddle ) || (!headArray._isPenetrationBBMiddle &&
   (headRedWave.m_BB.IsTouchLowerTop(1 + shift,100)));


   return result;
}
