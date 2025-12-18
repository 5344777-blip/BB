#include <Arrays\ArrayObj.mqh>
#include "MABull.mqh"


class CArrayMABull : public CArraySubWave
{
   public: CArrayMABull(const GraphicsSettingsStruct &graphicsSettingsStruct, CCustomMA* MA,CRed* headRedWave = NULL);
   public: void Calculation(int shift = 0);

   public: CCustomMA* _MA;

   public: bool _isPenetrationBBMiddle;
   protected: virtual void CalculationPenetrationBBMiddle(int shift = 0) = 0;
};


CArrayMABull::CArrayMABull(const GraphicsSettingsStruct &graphicsSettingsStruct, CCustomMA* MA,CRed* headRedWave = NULL):
CArraySubWave(graphicsSettingsStruct,headRedWave)
{
   _isPenetrationBBMiddle = false;
   _dtLastRefresh = 0;
   _MA = MA;
   _graphicsSettingsStruct = graphicsSettingsStruct;
}


void CArrayMABull::Calculation(int shift = 0)
{
   CalculationPenetrationBBMiddle(shift);
   CArraySubWave::Calculation(shift);
}

