#include <Arrays\ArrayObj.mqh>
#include "PurpleBear_M15_480_HighVol.mqh"


class CArrayPurpleBear_M15_480_HighVol : public CArraySubWave
{
   public: CArrayPurpleBear_M15_480_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL);

   protected: virtual CPurpleBear_M15_480_HighVol* NewWave() {return new CPurpleBear_M15_480_HighVol(_graphicsSettingsStruct,GetPointer(this));};
};


CArrayPurpleBear_M15_480_HighVol::CArrayPurpleBear_M15_480_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL):
CArraySubWave(graphicsSettingsStruct,headRedWave)
{
}

