#include "..\..\..\..\..\Core\Wave\Orange\ArrayOrangeBull.mqh"
#include "OrangeBull_M30_120_LowVol.mqh"


class CArrayOrangeBull_M30_120_LowVol :public CArrayOrangeBull
{
   public: CArrayOrangeBull_M30_120_LowVol(const  GraphicsSettingsStruct & graphicsSettingsStruct, CCustomBB* BB, CCustomBB* bigBB);
   public: ~CArrayOrangeBull_M30_120_LowVol(){};

   protected: virtual CAreaWave* NewWave(){return(new COrangeBull_M30_120_LowVol(_graphicsSettingsStruct, GetPointer(this)));};
};


CArrayOrangeBull_M30_120_LowVol::CArrayOrangeBull_M30_120_LowVol(const GraphicsSettingsStruct & graphicsSettingsStruct, CCustomBB* BB, CCustomBB* bigBB):
CArrayOrangeBull(graphicsSettingsStruct, BB, bigBB)
{
}
