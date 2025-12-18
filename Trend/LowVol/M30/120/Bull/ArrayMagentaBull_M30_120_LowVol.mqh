#include <Arrays\ArrayObj.mqh>

#include "MagentaBull_M30_120_LowVol.mqh"

class CArrayMagentaBull_M30_120_LowVol : public CArrayMagentaBull
{
   public: CArrayMagentaBull_M30_120_LowVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL);
   protected: virtual CMagentaBull_M30_120_LowVol* NewWave() {return new CMagentaBull_M30_120_LowVol(_graphicsSettingsStruct,GetPointer(this));}
};


CArrayMagentaBull_M30_120_LowVol::CArrayMagentaBull_M30_120_LowVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL):
CArrayMagentaBull(graphicsSettingsStruct,headRedWave)
{
}
