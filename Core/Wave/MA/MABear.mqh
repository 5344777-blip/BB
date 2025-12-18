#include "..\AreaWave.mqh"


class CMABear: public CAreaWave
{
   public: CMABear(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray);
   public: CMABear(){};
   public: ~CMABear();

   private: virtual bool IsTouch(int shift = 0) = 0;
   protected: virtual bool IsConditionStart(int shift = 0);
   protected: virtual bool IsConditionFinish(int shift = 0);
   protected: virtual bool IsConditionSpecial(int shift = 0);
};


CMABear::CMABear(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray):
CAreaWave(graphicsSettingsStruct,headArray)
{
   _graphicsSettingsStruct = graphicsSettingsStruct;
   _colorDraw = _graphicsSettingsStruct._colorDraw;
   _widthDraw = _graphicsSettingsStruct._widthDraw;
   _objname = _graphicsSettingsStruct._objname;
   _isDraw = _graphicsSettingsStruct._isDraw;
   _headArray = headArray;
}


CMABear::~CMABear()
{
}


bool CMABear::IsConditionStart(int shift = 0)
{
   CRedBear* headWave = (CRedBear*)(_headArray._headRedWave);

   if(headWave.TotalGreenDays() == 0)
      return false;

   return IsTouch(shift) && headWave.GetGreenDay(0).GetIsFinish();
}


bool CMABear::IsConditionFinish(int shift = 0)
{
   CRed* headWave = (CRed*)(_headArray._headRedWave);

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

   CArrayMABear* headArray = (CArrayMABear*)(_headArray);

   if(headArray._isPenetrationBBMiddle)
      return true;

   return false;
}


bool CMABear::IsConditionSpecial(int shift = 0)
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
