#include <Arrays\ArrayObj.mqh>
#include "PurpleBull_M15_480_HighVol.mqh"


class CArrayPurpleBull_M15_480_HighVol : public CArraySubWave
{
   public: CArrayPurpleBull_M15_480_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL);

   protected: virtual CPurpleBull_M15_480_HighVol* NewWave() {return new CPurpleBull_M15_480_HighVol(_graphicsSettingsStruct,GetPointer(this));};
};


CArrayPurpleBull_M15_480_HighVol::CArrayPurpleBull_M15_480_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL):
CArraySubWave(graphicsSettingsStruct,headRedWave)
{
}

