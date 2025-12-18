#include <Arrays\ArrayObj.mqh>

#include "MagentaBear_M5_120_HighVol.mqh"

class CArrayMagentaBear_M5_120_HighVol : public CArrayMagentaBear
{
   public: CArrayMagentaBear_M5_120_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL);
   protected: virtual CMagentaBear_M5_120_HighVol* NewWave() {return new CMagentaBear_M5_120_HighVol(_graphicsSettingsStruct,GetPointer(this));}
};


CArrayMagentaBear_M5_120_HighVol::CArrayMagentaBear_M5_120_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL):
CArrayMagentaBear(graphicsSettingsStruct,headRedWave)
{
}
