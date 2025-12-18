#include <Arrays\ArrayObj.mqh>
#include "PurpleBull_M15_120_LowVol.mqh"


class CArrayPurpleBull_M15_120_LowVol : public CArrayPurpleBull
{
   public: CArrayPurpleBull_M15_120_LowVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CCustomBB* BB);

   protected: virtual CPurpleBull_M15_120_LowVol* NewWave() {return new CPurpleBull_M15_120_LowVol(_graphicsSettingsStruct,GetPointer(this));};
};


CArrayPurpleBull_M15_120_LowVol::CArrayPurpleBull_M15_120_LowVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CCustomBB* BB):
CArrayPurpleBull(graphicsSettingsStruct,BB)
{
}
