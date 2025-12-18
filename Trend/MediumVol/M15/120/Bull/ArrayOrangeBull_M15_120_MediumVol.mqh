#include "..\..\..\..\..\Core\Wave\Orange\ArrayOrangeBull.mqh"
#include "OrangeBull_M15_120_MediumVol.mqh"


class CArrayOrangeBull_M15_120_MediumVol :public CArrayOrangeBull
{
   public: CArrayOrangeBull_M15_120_MediumVol(const  GraphicsSettingsStruct & graphicsSettingsStruct, CCustomBB* BB, CCustomBB* bigBB);
   public: ~CArrayOrangeBull_M15_120_MediumVol(){};

   protected: virtual CAreaWave* NewWave(){return(new COrangeBull_M15_120_MediumVol(_graphicsSettingsStruct, GetPointer(this)));};
};


CArrayOrangeBull_M15_120_MediumVol::CArrayOrangeBull_M15_120_MediumVol(const GraphicsSettingsStruct & graphicsSettingsStruct, CCustomBB* BB, CCustomBB* bigBB):
CArrayOrangeBull(graphicsSettingsStruct, BB, bigBB)
{
}
