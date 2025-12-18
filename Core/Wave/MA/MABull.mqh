#include "..\AreaWave.mqh"


class CMABull: public CAreaWave
{
   public: CMABull(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray);
   public: CMABull();
   public: ~CMABull();

   private: virtual bool IsTouch(int shift = 0) = 0;
   protected: virtual bool IsConditionStart(int shift = 0);
   protected: virtual bool IsConditionFinish(int shift = 0);
   protected: virtual bool IsConditionSpecial(int shift = 0);
};


CMABull::CMABull(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray):
CAreaWave(graphicsSettingsStruct,headArray)
{
   _graphicsSettingsStruct = graphicsSettingsStruct;
   _colorDraw = _graphicsSettingsStruct._colorDraw;
   _widthDraw = _graphicsSettingsStruct._widthDraw;
   _objname = _graphicsSettingsStruct._objname;
   _isDraw = _graphicsSettingsStruct._isDraw;
   _headArray = headArray;
}


CMABull::~CMABull()
{
}


bool CMABull::IsConditionFinish(int shift = 0)
{
   CRed* headWave = (CRed*)(_headArray._headRedWave);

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

   CArrayMABull* headArray = (CArrayMABull*)(_headArray);

   if(headArray._isPenetrationBBMiddle)
      return true;

   return false;
}

bool CMABull::IsConditionStart(int shift = 0)
{
   CRedBull* headWave = (CRedBull*)(_headArray._headRedWave);

   if(headWave.TotalGreenDays() == 0)
      return false;

   return IsTouch(shift) && headWave.GetGreenDay(0).GetIsFinish();
}


bool CMABull::IsConditionSpecial(int shift = 0)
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
