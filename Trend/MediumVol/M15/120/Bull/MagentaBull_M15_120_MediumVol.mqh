#include "..\..\..\..\..\Core\Wave\Magenta\MagentaBull.mqh"


class CMagentaBull_M15_120_MediumVol: public CMagentaBull
{
   public: CMagentaBull_M15_120_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray);
   public: CMagentaBull_M15_120_MediumVol();
   public: ~CMagentaBull_M15_120_MediumVol();

   private: virtual bool IsConditionStart(int shift = 0);
   private: virtual bool IsConditionFinish(int shift = 0);
   public: bool IsConditionIncTrueNumber();
};


CMagentaBull_M15_120_MediumVol::CMagentaBull_M15_120_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray):
CMagentaBull(graphicsSettingsStruct,headArray)
{
}


CMagentaBull_M15_120_MediumVol::~CMagentaBull_M15_120_MediumVol()
{
}


bool CMagentaBull_M15_120_MediumVol::IsConditionStart(int shift = 0)
{
   CRed *headWave = (CRed*)_headArray._headRedWave;

   if(headWave.TotalGreenDays() == 0)
      return false;

   if(headWave.IsFinish())
      return false;

   if(headWave.Start() == headWave.GetGreenDay(headWave.TotalGreenDays() - 1).dtStartGreenDay)
      return true;

   if(headWave.m_BB.IsTouchMiddleTop(1 + shift,35))
      return true;

   return false;
}


bool CMagentaBull_M15_120_MediumVol::IsConditionFinish(int shift = 0)
{
   CRed *headWave = (CRed*)_headArray._headRedWave;
   if(headWave.m_BB.IsTouchMiddleTop(1 + shift,35) && headWave.GetGreenDay(headWave.TotalGreenDays() - 1).dtStopGreenDay >= Start())
      return true;

   return false;
}


bool CMagentaBull_M15_120_MediumVol::IsConditionIncTrueNumber()
{
   if(Height() > 0.5 * ATR(1))
      if(Length() > 70)
         return true;

   if(Height() > 0.4 * ATR(1))
      if(Length() > 90)
         return true;

   return false;
}
