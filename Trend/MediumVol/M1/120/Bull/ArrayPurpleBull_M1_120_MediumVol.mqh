#include <Arrays\ArrayObj.mqh>
#include "PurpleBull_M1_120_MediumVol.mqh"


class CArrayPurpleBull_M1_120_MediumVol : public CArrayPurpleBull
{
   public: CArrayPurpleBull_M1_120_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CCustomBB* BB);

   protected: virtual CPurpleBull_M1_120_MediumVol* NewWave() {return new CPurpleBull_M1_120_MediumVol(_graphicsSettingsStruct,GetPointer(this));};
};


CArrayPurpleBull_M1_120_MediumVol::CArrayPurpleBull_M1_120_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CCustomBB* BB):
CArrayPurpleBull(graphicsSettingsStruct,BB)
{
}
