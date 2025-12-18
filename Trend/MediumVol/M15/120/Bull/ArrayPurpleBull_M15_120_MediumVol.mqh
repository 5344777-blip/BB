#include <Arrays\ArrayObj.mqh>
#include "PurpleBull_M15_120_MediumVol.mqh"


class CArrayPurpleBull_M15_120_MediumVol : public CArrayPurpleBull
{
   public: CArrayPurpleBull_M15_120_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CCustomBB* BB);

   protected: virtual CPurpleBull_M15_120_MediumVol* NewWave() {return new CPurpleBull_M15_120_MediumVol(_graphicsSettingsStruct,GetPointer(this));};
};


CArrayPurpleBull_M15_120_MediumVol::CArrayPurpleBull_M15_120_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CCustomBB* BB):
CArrayPurpleBull(graphicsSettingsStruct,BB)
{
}
