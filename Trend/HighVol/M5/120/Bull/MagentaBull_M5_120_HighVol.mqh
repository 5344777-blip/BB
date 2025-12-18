#include "..\..\..\..\..\Core\Wave\Magenta\MagentaBull.mqh"


class CMagentaBull_M5_120_HighVol: public CMagentaBull
{
   public: CMagentaBull_M5_120_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray);
   public: CMagentaBull_M5_120_HighVol();
   public: ~CMagentaBull_M5_120_HighVol();

   private: virtual bool IsConditionStart(int shift = 0);
   private: virtual bool IsConditionFinish(int shift = 0);
   public: bool IsConditionIncTrueNumber();
};


CMagentaBull_M5_120_HighVol::CMagentaBull_M5_120_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray):
CMagentaBull(graphicsSettingsStruct,headArray)
{
}


CMagentaBull_M5_120_HighVol::~CMagentaBull_M5_120_HighVol()
{
}


bool CMagentaBull_M5_120_HighVol::IsConditionStart(int shift = 0)
{
   CRed *headWave = (CRed*)_headArray._headRedWave;

   if(headWave.TotalGreenDays() == 0)
      return false;

   if(headWave.IsFinish())
      return false;

   if(headWave.TotalGreenDays() == 1 && headWave.GetGreenDay(headWave.TotalGreenDays() - 1).dtStartGreenDay == iTime(_Symbol, _timeFrame, 1 + shift))
      return true;

   if(headWave.TotalGreenDays() == 2 && headWave.GetGreenDay(headWave.TotalGreenDays() - 2).dtStartGreenDay < headWave.Start() &&
    headWave.GetGreenDay(headWave.TotalGreenDays() - 1).dtStartGreenDay == iTime(_Symbol, _timeFrame, 1 + shift))
      return true;
      
   if(headWave.Start() == headWave.GetGreenDay(headWave.TotalGreenDays() - 1).dtStartGreenDay)
      return true;

   if(headWave.m_BB.IsTouchMiddleTop(1 + shift,20))
      return true;

   return false;
}


bool CMagentaBull_M5_120_HighVol::IsConditionFinish(int shift = 0)
{
   CRed *headWave = (CRed*)_headArray._headRedWave;
   if(headWave.m_BB.IsTouchMiddleTop(1 + shift,20) && headWave.GetGreenDay(headWave.TotalGreenDays() - 1).dtStopGreenDay >= Start())
      return true;

   return false;
}


bool CMagentaBull_M5_120_HighVol::IsConditionIncTrueNumber()
{
   if(Height() > 0.3 * ATR(1))
      if(Length() > 100)
         return true;

   return false;
}
