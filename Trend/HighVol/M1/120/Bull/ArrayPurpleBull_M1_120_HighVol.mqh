#include <Arrays\ArrayObj.mqh>
#include "PurpleBull_M1_120_HighVol.mqh"


class CArrayPurpleBull_M1_120_HighVol : public CArrayPurpleBull
{
   public: CArrayPurpleBull_M1_120_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CCustomBB* BB);

   protected: virtual CPurpleBull_M1_120_HighVol* NewWave() {return new CPurpleBull_M1_120_HighVol(_graphicsSettingsStruct,GetPointer(this));};
};


CArrayPurpleBull_M1_120_HighVol::CArrayPurpleBull_M1_120_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CCustomBB* BB):
CArrayPurpleBull(graphicsSettingsStruct,BB)
{
}
