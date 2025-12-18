#include "..\..\..\..\..\Core\Wave\Magenta\MagentaBear.mqh"


class CMagentaBear_M15_120_HighVol: public CMagentaBear
{
   public: CMagentaBear_M15_120_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray);
   public: CMagentaBear_M15_120_HighVol(){};
   public: ~CMagentaBear_M15_120_HighVol();

   private: virtual bool IsConditionStart(int shift = 0);
   private: virtual bool IsConditionFinish(int shift = 0);
   public: virtual bool IsConditionIncTrueNumber();
};


CMagentaBear_M15_120_HighVol::CMagentaBear_M15_120_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray):
CMagentaBear(graphicsSettingsStruct,headArray)
{
}


CMagentaBear_M15_120_HighVol::~CMagentaBear_M15_120_HighVol()
{
}


bool CMagentaBear_M15_120_HighVol::IsConditionStart(int shift = 0)
{
   CRed *headWave = (CRed*)_headArray._headRedWave;

   if(headWave.TotalGreenDays() == 0)
      return false;

   if(headWave.IsFinish())
      return false;

   if(headWave.Start() == headWave.GetGreenDay(headWave.TotalGreenDays() - 1).dtStartGreenDay)
      return true;

   if(headWave.TotalGreenDays() == 1)
      if(iTime(_Symbol,_timeFrame, 1 + shift) == headWave.GetGreenDay(headWave.TotalGreenDays() - 1).dtStartGreenDay)
         return true;

   if(headWave.m_BB.IsTouchMiddleBottom(1 + shift,40))
      return true;


   return false;
}


bool CMagentaBear_M15_120_HighVol::IsConditionFinish(int shift = 0)
{
   CRed *headWave = (CRed*)_headArray._headRedWave;
   if(headWave.m_BB.IsTouchMiddleBottom(1 + shift,40) && headWave.GetGreenDay(headWave.TotalGreenDays() - 1).dtStopGreenDay >= Start())
      return true;

   return false;
}


bool CMagentaBear_M15_120_HighVol::IsConditionIncTrueNumber()
{
   if(Height() > 0.5 * ATR(1))
      if(Length() > 100)
         return true;

   return false;
}
