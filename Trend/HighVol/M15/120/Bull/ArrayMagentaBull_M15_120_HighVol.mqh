#include <Arrays\ArrayObj.mqh>

#include "MagentaBull_M15_120_HighVol.mqh"

class CArrayMagentaBull_M15_120_HighVol : public CArrayMagentaBull
{
   public: CArrayMagentaBull_M15_120_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL);
   protected: virtual CMagentaBull_M15_120_HighVol* NewWave() {return new CMagentaBull_M15_120_HighVol(_graphicsSettingsStruct,GetPointer(this));}
};


CArrayMagentaBull_M15_120_HighVol::CArrayMagentaBull_M15_120_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL):
CArrayMagentaBull(graphicsSettingsStruct,headRedWave)
{
}
