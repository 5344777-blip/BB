#include "..\..\..\..\..\Core\Wave\Aqua\AquaBear.mqh"


class CAquaBear_M15_480_MediumVol: public CAquaBear
{
   public: CAquaBear_M15_480_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArraySubWave* headArray);
   public: ~CAquaBear_M15_480_MediumVol();

   protected: virtual bool IsConditionFinish(int shift = 0);
   protected: virtual bool IsConditionSpecial(int shift = 0);
   private: virtual bool IsTouch(int shift = 0);
};


CAquaBear_M15_480_MediumVol::CAquaBear_M15_480_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArraySubWave* headArray):
CAquaBear(graphicsSettingsStruct,headArray)
{
}


CAquaBear_M15_480_MediumVol::~CAquaBear_M15_480_MediumVol()
{
}


bool CAquaBear_M15_480_MediumVol::IsConditionFinish(int shift = 0)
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


bool CAquaBear_M15_480_MediumVol::IsConditionSpecial(int shift = 0)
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


bool CAquaBear_M15_480_MediumVol::IsTouch(int shift = 0)
{
   CArrayAquaBear* headArray = (CArrayAquaBear*)(_headArray);
   CRedBear* headRedWave = (CRedBear*)headArray._headRedWave;

   int shiftDay = 1 + iBarShift(_Symbol, PERIOD_D1, iTime(_Symbol, _timeFrame, 1 + shift));
   bool result = false;

   result = result || (headRedWave.m_BB.Upper(5 + shift) - headRedWave.m_BB.Upper(1 + shift) > PointATR(60, shiftDay) &&
   (headRedWave.m_BB.IsTouchUpperBottom(1 + shift,230)));

   result = result || (headRedWave.m_BB.Upper(5 + shift) - headRedWave.m_BB.Upper(1 + shift) > PointATR(10, shiftDay) &&
   (headRedWave.m_BB.IsTouchUpperBottom(1 + shift,150)));

   result = result || (headRedWave.m_BB.Upper(1 + shift) - headRedWave.m_BB.Lower(1 + shift) > PointATR(1400, shiftDay) &&
   (headRedWave.m_BB.IsTouchUpperBottom(1 + shift,120)));

   result = result || (headRedWave.m_BB.Upper(1 + shift) - headRedWave.m_BB.Lower(1 + shift) < PointATR(1000, shiftDay) &&
   (headRedWave.m_BB.IsTouchUpperBottom(1 + shift,160)));
   
   result = (result && !headArray._isPenetrationBBMiddle) || (!headArray._isPenetrationBBMiddle &&
   (headRedWave.m_BB.IsTouchUpperBottom(1 + shift,100)));


   return result;
}
