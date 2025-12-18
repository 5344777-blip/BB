#include <Arrays\ArrayObj.mqh>
#include "AquaBear.mqh"

class CArrayAquaBear : public CArraySubWave
{
   public: CArrayAquaBear(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL);

   public: void Calculation(int shift = 0);
   private: virtual void CalculationPenetrationBBMiddle(int shift = 0) = 0;
   public: bool _isPenetrationBBMiddle;
};


CArrayAquaBear::CArrayAquaBear(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL):
CArraySubWave(graphicsSettingsStruct,headRedWave)
{
   _isPenetrationBBMiddle = false;
}


void CArrayAquaBear::Calculation(int shift = 0)
{
   CalculationPenetrationBBMiddle(shift);
   CArraySubWave::Calculation(shift);
}
