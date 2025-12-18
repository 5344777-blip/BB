#include <Arrays\ArrayObj.mqh>
#include "PurpleBull_M15_480_LowVol.mqh"


class CArrayPurpleBull_M15_480_LowVol : public CArraySubWave
{
   public: CArrayPurpleBull_M15_480_LowVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL);

   protected: virtual CPurpleBull_M15_480_LowVol* NewWave() {return new CPurpleBull_M15_480_LowVol(_graphicsSettingsStruct,GetPointer(this));};
};


CArrayPurpleBull_M15_480_LowVol::CArrayPurpleBull_M15_480_LowVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL):
CArraySubWave(graphicsSettingsStruct,headRedWave)
{
}

