#include <Arrays\ArrayObj.mqh>
#include "MagentaBull_M15_480_LowVol.mqh"


class CArrayMagentaBull_M15_480_LowVol : public CArrayMagentaBull
{
   public: CArrayMagentaBull_M15_480_LowVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL);
   protected: virtual CMagentaBull_M15_480_LowVol* NewWave() {return new CMagentaBull_M15_480_LowVol(_graphicsSettingsStruct,GetPointer(this));}
};


CArrayMagentaBull_M15_480_LowVol::CArrayMagentaBull_M15_480_LowVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL):
CArrayMagentaBull(graphicsSettingsStruct,headRedWave)
{
}
