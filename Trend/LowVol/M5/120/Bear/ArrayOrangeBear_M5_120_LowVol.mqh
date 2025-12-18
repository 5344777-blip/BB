#include "..\..\..\..\..\Core\Wave\Orange\ArrayOrangeBear.mqh"
#include "OrangeBear_M5_120_LowVol.mqh"


class CArrayOrangeBear_M5_120_LowVol :public CArrayOrangeBear
{
   public: CArrayOrangeBear_M5_120_LowVol(const  GraphicsSettingsStruct & graphicsSettingsStruct, CCustomBB* BB, CCustomBB* bigBB);
   public: ~CArrayOrangeBear_M5_120_LowVol(){};

   protected: virtual CAreaWave* NewWave(){return(new COrangeBear_M5_120_LowVol(_graphicsSettingsStruct, GetPointer(this)));};
};


CArrayOrangeBear_M5_120_LowVol::CArrayOrangeBear_M5_120_LowVol(const GraphicsSettingsStruct & graphicsSettingsStruct, CCustomBB* BB, CCustomBB* bigBB):
CArrayOrangeBear(graphicsSettingsStruct, BB, bigBB)
{
}
