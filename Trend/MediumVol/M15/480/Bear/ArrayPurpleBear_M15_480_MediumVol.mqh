#include <Arrays\ArrayObj.mqh>
#include "PurpleBear_M15_480_MediumVol.mqh"


class CArrayPurpleBear_M15_480_MediumVol : public CArraySubWave
{
   public: CArrayPurpleBear_M15_480_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL);

   protected: virtual CPurpleBear_M15_480_MediumVol* NewWave() {return new CPurpleBear_M15_480_MediumVol(_graphicsSettingsStruct,GetPointer(this));};
};


CArrayPurpleBear_M15_480_MediumVol::CArrayPurpleBear_M15_480_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL):
CArraySubWave(graphicsSettingsStruct,headRedWave)
{
}

