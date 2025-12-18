#include <Arrays\ArrayObj.mqh>
#include "PurpleBear_M30_120_HighVol.mqh"


class CArrayPurpleBear_M30_120_HighVol : public CArrayPurpleBear
{
   public: CArrayPurpleBear_M30_120_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CCustomBB* BB);

   protected: virtual CPurpleBear_M30_120_HighVol* NewWave() {return new CPurpleBear_M30_120_HighVol(_graphicsSettingsStruct,GetPointer(this));};
};


CArrayPurpleBear_M30_120_HighVol::CArrayPurpleBear_M30_120_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CCustomBB* BB):
CArrayPurpleBear(graphicsSettingsStruct,BB)
{
}

