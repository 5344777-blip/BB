#include <Arrays\ArrayObj.mqh>

#include "MagentaBear_M1_120_LowVol.mqh"

class CArrayMagentaBear_M1_120_LowVol : public CArrayMagentaBear
{
   public: CArrayMagentaBear_M1_120_LowVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL);
   protected: virtual CMagentaBear_M1_120_LowVol* NewWave() {return new CMagentaBear_M1_120_LowVol(_graphicsSettingsStruct,GetPointer(this));}
};


CArrayMagentaBear_M1_120_LowVol::CArrayMagentaBear_M1_120_LowVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL):
CArrayMagentaBear(graphicsSettingsStruct,headRedWave)
{
}
