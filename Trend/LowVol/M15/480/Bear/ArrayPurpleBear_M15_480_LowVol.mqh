#include <Arrays\ArrayObj.mqh>
#include "PurpleBear_M15_480_LowVol.mqh"


class CArrayPurpleBear_M15_480_LowVol : public CArraySubWave
{
   public: CArrayPurpleBear_M15_480_LowVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL);

   protected: virtual CPurpleBear_M15_480_LowVol* NewWave() {return new CPurpleBear_M15_480_LowVol(_graphicsSettingsStruct,GetPointer(this));};
};


CArrayPurpleBear_M15_480_LowVol::CArrayPurpleBear_M15_480_LowVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL):
CArraySubWave(graphicsSettingsStruct,headRedWave)
{
}

