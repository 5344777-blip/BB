#include "..\..\..\..\..\Core\Wave\Aqua\AquaBear.mqh"


class CAquaBear_M30_120_LowVol: public CAquaBear
{
   public: CAquaBear_M30_120_LowVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArraySubWave* headArray);
   public: ~CAquaBear_M30_120_LowVol();

   protected: virtual bool IsConditionFinish(int shift = 0);
   protected: virtual bool IsConditionSpecial(int shift = 0);
   private: virtual bool IsTouch(int shift = 0);
};


CAquaBear_M30_120_LowVol::CAquaBear_M30_120_LowVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArraySubWave* headArray):
CAquaBear(graphicsSettingsStruct,headArray)
{
}


CAquaBear_M30_120_LowVol::~CAquaBear_M30_120_LowVol()
{
}


bool CAquaBear_M30_120_LowVol::IsConditionFinish(int shift = 0)
{
   CRedBear* headWave = (CRedBear*)(_headArray._headRedWave);

   int countGreensDays = headWave.TotalGreenDays();
   CGreenDay *lastGreenDayBear = headWave.GetGreenDay(countGreensDays - 1);

   if(IsSpecial())
   {
      int indexStart = Bars(Symbol(),_timeFrame,lastGreenDayBear.dtStartGreenDay,iTime(Symbol(),_timeFrame,1 + shift));

      if(indexStart == 1)
         return true;
   }

   if(IsSpecial())
      if(IsTouch(shift))
         return true;

   CArrayAquaBear* headArray = (CArrayAquaBear*)(_headArray);
   CRed* headRedWave = (CRed*)(_headArray._headRedWave);

   if(headArray._isPenetrationBBMiddle)
      return true;

   return false;
}


bool CAquaBear_M30_120_LowVol::IsConditionSpecial(int shift = 0)
{
   CRedBear* headWave = (CRedBear*)(_headArray._headRedWave);

   if(headWave.TotalGreenDays() == 0)
      return false;

   CGreenDayBearAdvanced *firstGreenDayBear = headWave.GetGreenDay(0);

   if(IsStart() && !IsSpecial())
      if(iLow(Symbol(),_timeFrame,1 + shift) - firstGreenDayBear.GetLow(shift) <= PointATR(15))
         return true;

   return false;
}


bool CAquaBear_M30_120_LowVol::IsTouch(int shift = 0)
{
   CArrayAquaBear* headArray = (CArrayAquaBear*)(_headArray);
   CRedBear* headRedWave = (CRedBear*)headArray._headRedWave;

   bool result = false;
   
   double minUpper = INT_MAX;
   for(int i = 1; i < 25; i++)
   {
      minUpper = MathMin(headRedWave.m_BB.Upper(i + shift),minUpper);
   }

   int shiftDay = 1 + iBarShift(_Symbol, PERIOD_D1, iTime(_Symbol, _timeFrame, 1 + shift));

   result = result || minUpper - iHigh(_Symbol,_timeFrame,1 + shift) < PointATR(60, shiftDay);
   
   result = result || (headRedWave.m_BB.Upper(5 + shift) - headRedWave.m_BB.Upper(1 + shift) > PointATR(50, shiftDay) &&
   (headRedWave.m_BB.IsTouchUpperBottom(1 + shift,120)));

   result = result || (headRedWave.m_BB.Upper(1 + shift) - headRedWave.m_BB.Lower(1 + shift) < PointATR(750, shiftDay) &&
   (headRedWave.m_BB.IsTouchUpperBottom(1 + shift,100)));

   result = result || (headRedWave.m_BB.Upper(1 + shift) - headRedWave.m_BB.Lower(1 + shift) > PointATR(1500, shiftDay) &&
   (headRedWave.m_BB.IsTouchUpperBottom(1 + shift,100)));

   result = (result && !headArray._isPenetrationBBMiddle )|| (!headArray._isPenetrationBBMiddle &&
   (headRedWave.m_BB.IsTouchUpperBottom(1 + shift,60)));


   return result;
}
