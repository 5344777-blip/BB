#include <Arrays\ArrayObj.mqh>

#include "MagentaBull_M5_120_MediumVol.mqh"

class CArrayMagentaBull_M5_120_MediumVol : public CArrayMagentaBull
{
   public: CArrayMagentaBull_M5_120_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL);
   protected: virtual CMagentaBull_M5_120_MediumVol* NewWave() {return new CMagentaBull_M5_120_MediumVol(_graphicsSettingsStruct,GetPointer(this));}
};


CArrayMagentaBull_M5_120_MediumVol::CArrayMagentaBull_M5_120_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL):
CArrayMagentaBull(graphicsSettingsStruct,headRedWave)
{
}
