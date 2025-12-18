#include "..\..\..\..\..\Core\Wave\Magenta\MagentaBear.mqh"


class CMagentaBear_M30_120_MediumVol: public CMagentaBear
{
   public: CMagentaBear_M30_120_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray);
   public: CMagentaBear_M30_120_MediumVol(){};
   public: ~CMagentaBear_M30_120_MediumVol();

   private: virtual bool IsConditionStart(int shift = 0);
   private: virtual bool IsConditionFinish(int shift = 0);
   public: virtual bool IsConditionIncTrueNumber();
};


CMagentaBear_M30_120_MediumVol::CMagentaBear_M30_120_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray):
CMagentaBear(graphicsSettingsStruct,headArray)
{
}


CMagentaBear_M30_120_MediumVol::~CMagentaBear_M30_120_MediumVol()
{
}


bool CMagentaBear_M30_120_MediumVol::IsConditionStart(int shift = 0)
{
   CRed *headWave = (CRed*)_headArray._headRedWave;

   if(headWave.TotalGreenDays() == 0)
      return false;

   if(headWave.IsFinish())
      return false;

   if(headWave.Start() == headWave.GetGreenDay(headWave.TotalGreenDays() - 1).dtStartGreenDay)
      return true;

   if(headWave.m_BB.IsTouchMiddleBottom(1 + shift,35))
      return true;

   return false;
}


bool CMagentaBear_M30_120_MediumVol::IsConditionFinish(int shift = 0)
{
   CRed *headWave = (CRed*)_headArray._headRedWave;
   if(headWave.m_BB.IsTouchMiddleBottom(1 + shift,35) && headWave.GetGreenDay(headWave.TotalGreenDays() - 1).dtStopGreenDay >= Start())
      return true;

   return false;
}


bool CMagentaBear_M30_120_MediumVol::IsConditionIncTrueNumber()
{
   if(Height() > 0.5 * ATR(1))
      if(Length() > 70)
         return true;

   if(Height() > 0.4 * ATR(1))
      if(Length() > 90)
         return true;

   return false;
}
