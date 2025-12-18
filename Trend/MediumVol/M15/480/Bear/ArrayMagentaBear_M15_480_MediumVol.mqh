#include <Arrays\ArrayObj.mqh>
#include "MagentaBear_M15_480_MediumVol.mqh"


class CArrayMagentaBear_M15_480_MediumVol : public CArrayMagentaBear
{
   public: CArrayMagentaBear_M15_480_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL);
   protected: virtual CMagentaBear_M15_480_MediumVol* NewWave() {return new CMagentaBear_M15_480_MediumVol(_graphicsSettingsStruct,GetPointer(this));}
};


CArrayMagentaBear_M15_480_MediumVol::CArrayMagentaBear_M15_480_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL):
CArrayMagentaBear(graphicsSettingsStruct,headRedWave)
{
}
