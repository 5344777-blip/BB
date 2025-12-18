#include "..\..\..\..\..\Core\Wave\Orange\ArrayOrangeBear.mqh"
#include "OrangeBear_M15_120_MediumVol.mqh"


class CArrayOrangeBear_M15_120_MediumVol :public CArrayOrangeBear
{
   public: CArrayOrangeBear_M15_120_MediumVol(const  GraphicsSettingsStruct & graphicsSettingsStruct, CCustomBB* BB, CCustomBB* bigBB);
   public: ~CArrayOrangeBear_M15_120_MediumVol(){};

   protected: virtual CAreaWave* NewWave(){return(new COrangeBear_M15_120_MediumVol(_graphicsSettingsStruct, GetPointer(this)));};
};


CArrayOrangeBear_M15_120_MediumVol::CArrayOrangeBear_M15_120_MediumVol(const GraphicsSettingsStruct & graphicsSettingsStruct, CCustomBB* BB, CCustomBB* bigBB):
CArrayOrangeBear(graphicsSettingsStruct, BB, bigBB)
{
}
