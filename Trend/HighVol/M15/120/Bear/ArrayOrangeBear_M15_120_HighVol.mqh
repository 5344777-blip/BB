#include "..\..\..\..\..\Core\Wave\Orange\ArrayOrangeBear.mqh"
#include "OrangeBear_M15_120_HighVol.mqh"


class CArrayOrangeBear_M15_120_HighVol :public CArrayOrangeBear
{
   public: CArrayOrangeBear_M15_120_HighVol(const  GraphicsSettingsStruct & graphicsSettingsStruct, CCustomBB* BB, CCustomBB* bigBB);
   public: ~CArrayOrangeBear_M15_120_HighVol(){};

   protected: virtual CAreaWave* NewWave(){return(new COrangeBear_M15_120_HighVol(_graphicsSettingsStruct, GetPointer(this)));};
};


CArrayOrangeBear_M15_120_HighVol::CArrayOrangeBear_M15_120_HighVol(const GraphicsSettingsStruct & graphicsSettingsStruct, CCustomBB* BB, CCustomBB* bigBB):
CArrayOrangeBear(graphicsSettingsStruct, BB, bigBB)
{
}
