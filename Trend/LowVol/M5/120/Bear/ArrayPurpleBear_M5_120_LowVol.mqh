#include <Arrays\ArrayObj.mqh>
#include "PurpleBear_M5_120_LowVol.mqh"


class CArrayPurpleBear_M5_120_LowVol : public CArrayPurpleBear
{
   public: CArrayPurpleBear_M5_120_LowVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CCustomBB* BB);

   protected: virtual CPurpleBear_M5_120_LowVol* NewWave() {return new CPurpleBear_M5_120_LowVol(_graphicsSettingsStruct,GetPointer(this));};
};


CArrayPurpleBear_M5_120_LowVol::CArrayPurpleBear_M5_120_LowVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CCustomBB* BB):
CArrayPurpleBear(graphicsSettingsStruct,BB)
{
}

