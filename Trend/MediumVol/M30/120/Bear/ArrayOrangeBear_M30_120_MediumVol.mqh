#include "..\..\..\..\..\Core\Wave\Orange\ArrayOrangeBear.mqh"
#include "OrangeBear_M30_120_MediumVol.mqh"


class CArrayOrangeBear_M30_120_MediumVol :public CArrayOrangeBear
{
   public: CArrayOrangeBear_M30_120_MediumVol(const  GraphicsSettingsStruct & graphicsSettingsStruct, CCustomBB* BB, CCustomBB* bigBB);
   public: ~CArrayOrangeBear_M30_120_MediumVol(){};

   protected: virtual CAreaWave* NewWave(){return(new COrangeBear_M30_120_MediumVol(_graphicsSettingsStruct, GetPointer(this)));};
};


CArrayOrangeBear_M30_120_MediumVol::CArrayOrangeBear_M30_120_MediumVol(const GraphicsSettingsStruct & graphicsSettingsStruct, CCustomBB* BB, CCustomBB* bigBB):
CArrayOrangeBear(graphicsSettingsStruct, BB, bigBB)
{
}
