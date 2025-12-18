#include <Arrays\ArrayObj.mqh>
#include "MagentaBull_M15_480_MediumVol.mqh"


class CArrayMagentaBull_M15_480_MediumVol : public CArrayMagentaBull
{
   public: CArrayMagentaBull_M15_480_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL);
   protected: virtual CMagentaBull_M15_480_MediumVol* NewWave() {return new CMagentaBull_M15_480_MediumVol(_graphicsSettingsStruct,GetPointer(this));}
};


CArrayMagentaBull_M15_480_MediumVol::CArrayMagentaBull_M15_480_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL):
CArrayMagentaBull(graphicsSettingsStruct,headRedWave)
{
}
