#include "..\..\..\..\..\Core\Wave\Aqua\AquaBull.mqh"


class CAquaBull_M30_120_MediumVol: public CAquaBull
{
   public: CAquaBull_M30_120_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArraySubWave* headArray);
   public: ~CAquaBull_M30_120_MediumVol();

   protected: virtual bool IsConditionFinish(int shift = 0);
   protected: virtual bool IsConditionSpecial(int shift = 0);
   private: virtual bool IsTouch(int shift = 0);
};


CAquaBull_M30_120_MediumVol::CAquaBull_M30_120_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArraySubWave* headArray):
CAquaBull(graphicsSettingsStruct,headArray)
{
}


CAquaBull_M30_120_MediumVol::~CAquaBull_M30_120_MediumVol()
{
}


bool CAquaBull_M30_120_MediumVol::IsConditionFinish(int shift = 0)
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


bool CAquaBull_M30_120_MediumVol::IsConditionSpecial(int shift = 0)
{
   CRedBull* headWave = (CRedBull*)(_headArray._headRedWave);

   if(headWave.TotalGreenDays() == 0)
      return false;

   CGreenDayBullAdvanced *firstGreenDayBull = headWave.GetGreenDay(0);

   if(IsStart() && !IsSpecial())
      if(firstGreenDayBull.GetHigh(shift) - iHigh(Symbol(),_timeFrame,1 + shift) <= PointATR(25))
         return true;

   return false;
}


bool CAquaBull_M30_120_MediumVol::IsTouch(int shift = 0)
{
   CArrayAquaBull* headArray = (CArrayAquaBull*)(_headArray);
   CRedBull* headRedWave = (CRedBull*)headArray._headRedWave;

   bool result = false;

   double maxLower = 0;
   for(int i = 1; i < 25; i++)
   {
      maxLower = MathMax(headRedWave.m_BB.Lower(i + shift),maxLower);
   }

   int shiftDay = 1 + iBarShift(_Symbol, PERIOD_D1, iTime(_Symbol, _timeFrame, 1 + shift));

   result = result || iLow(_Symbol,_timeFrame,1 + shift) - maxLower < PointATR(70, shiftDay);

   result = result || (headRedWave.m_BB.Lower(1 + shift) - headRedWave.m_BB.Lower(5 + shift) > PointATR(70, shiftDay) &&
   (headRedWave.m_BB.IsTouchLowerTop(1 + shift,150)));

   result = result || (headRedWave.m_BB.Upper(1 + shift) - headRedWave.m_BB.Lower(1 + shift) < PointATR(750, shiftDay) &&
   (headRedWave.m_BB.IsTouchLowerTop(1 + shift,100)));

   result = result || (headRedWave.m_BB.Upper(1 + shift) - headRedWave.m_BB.Lower(1 + shift) > PointATR(1500, shiftDay) &&
   (headRedWave.m_BB.IsTouchLowerTop(1 + shift,100)));

   result = (result && !headArray._isPenetrationBBMiddle ) || (!headArray._isPenetrationBBMiddle &&
   (headRedWave.m_BB.IsTouchLowerTop(1 + shift,70)));


   return result;
}
