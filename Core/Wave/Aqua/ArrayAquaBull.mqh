#include <Arrays\ArrayObj.mqh>
#include "AquaBull.mqh"

class CArrayAquaBull : public CArraySubWave
{
   public: CArrayAquaBull(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL);

   public: void Calculation(int shift = 0);
   private: void virtual CalculationPenetrationBBMiddle(int shift = 0) = 0;
   public: bool _isPenetrationBBMiddle;
};


CArrayAquaBull::CArrayAquaBull(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL):
CArraySubWave(graphicsSettingsStruct,headRedWave)
{
   _isPenetrationBBMiddle = false;
}


void CArrayAquaBull::Calculation(int shift = 0)
{
   CalculationPenetrationBBMiddle(shift);
   CArraySubWave::Calculation(shift);
}
