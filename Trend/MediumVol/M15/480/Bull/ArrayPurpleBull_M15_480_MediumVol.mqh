#include <Arrays\ArrayObj.mqh>
#include "PurpleBull_M15_480_MediumVol.mqh"


class CArrayPurpleBull_M15_480_MediumVol : public CArraySubWave
{
   public: CArrayPurpleBull_M15_480_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL);

   protected: virtual CPurpleBull_M15_480_MediumVol* NewWave() {return new CPurpleBull_M15_480_MediumVol(_graphicsSettingsStruct,GetPointer(this));};
};


CArrayPurpleBull_M15_480_MediumVol::CArrayPurpleBull_M15_480_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL):
CArraySubWave(graphicsSettingsStruct,headRedWave)
{
}

