#include "..\AreaWave.mqh"


class CAquaBear: public CAreaWave
{
   public: CAquaBear(const GraphicsSettingsStruct &graphicsSettingsStruct,CArraySubWave* headArray);
   public: CAquaBear(){};
   public: ~CAquaBear();

   protected: virtual bool IsConditionStart(int shift = 0);
   private: virtual bool IsTouch(int shift = 0) = 0;
};


CAquaBear::CAquaBear(const GraphicsSettingsStruct &graphicsSettingsStruct,CArraySubWave* headArray):
CAreaWave(graphicsSettingsStruct,headArray)
{
}


CAquaBear::~CAquaBear()
{
}


bool CAquaBear::IsConditionStart(int shift = 0)
{
   if(_timeFrame == PERIOD_M5)
   {
      //между аквами далжна быть закончившиеся зеленная

      //если аква уже была
      if(_headArray.Total() > 0)
      {
         CRedBear* headRedWave = (CRedBear*)(_headArray._headRedWave);
         if(headRedWave.CountStopedGreenDay(iBarShift(Symbol(),_timeFrame, headRedWave.Start())) < 1)
            return false;

         CGreenDayBearAdvanced *lastGreenDay = headRedWave.GetGreenDay(headRedWave.TotalGreenDays() - 1);
         CGreenDayBearAdvanced *lastStopedGreenDay = lastGreenDay.GetIsFinish() ? lastGreenDay : headRedWave.GetGreenDay(headRedWave.TotalGreenDays() - 2);

         if(_headArray.At(_headArray.Total() - 1).Finish() > lastStopedGreenDay.GetDtFinish())
            return false;
      }
   }


   return IsTouch(shift);
}
