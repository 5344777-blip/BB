#include <Arrays\ArrayObj.mqh>
#include "MagentaBull_M15_480_HighVol.mqh"


class CArrayMagentaBull_M15_480_HighVol : public CArrayMagentaBull
{
   public: CArrayMagentaBull_M15_480_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL);
   protected: virtual CMagentaBull_M15_480_HighVol* NewWave() {return new CMagentaBull_M15_480_HighVol(_graphicsSettingsStruct,GetPointer(this));}
};


CArrayMagentaBull_M15_480_HighVol::CArrayMagentaBull_M15_480_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL):
CArrayMagentaBull(graphicsSettingsStruct,headRedWave)
{
}
