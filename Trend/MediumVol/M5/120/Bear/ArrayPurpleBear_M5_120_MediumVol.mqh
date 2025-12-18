#include <Arrays\ArrayObj.mqh>
#include "PurpleBear_M5_120_MediumVol.mqh"


class CArrayPurpleBear_M5_120_MediumVol : public CArrayPurpleBear
{
   public: CArrayPurpleBear_M5_120_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CCustomBB* BB);

   protected: virtual CPurpleBear_M5_120_MediumVol* NewWave() {return new CPurpleBear_M5_120_MediumVol(_graphicsSettingsStruct,GetPointer(this));};
};


CArrayPurpleBear_M5_120_MediumVol::CArrayPurpleBear_M5_120_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CCustomBB* BB):
CArrayPurpleBear(graphicsSettingsStruct,BB)
{
}

