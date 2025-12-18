#include <Arrays\ArrayObj.mqh>
#include "MagentaBear_M15_480_LowVol.mqh"


class CArrayMagentaBear_M15_480_LowVol : public CArrayMagentaBear
{
   public: CArrayMagentaBear_M15_480_LowVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL);
   protected: virtual CMagentaBear_M15_480_LowVol* NewWave() {return new CMagentaBear_M15_480_LowVol(_graphicsSettingsStruct,GetPointer(this));}
};


CArrayMagentaBear_M15_480_LowVol::CArrayMagentaBear_M15_480_LowVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL):
CArrayMagentaBear(graphicsSettingsStruct,headRedWave)
{
}
