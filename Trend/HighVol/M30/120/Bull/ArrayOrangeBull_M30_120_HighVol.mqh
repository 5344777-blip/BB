#include "..\..\..\..\..\Core\Wave\Orange\ArrayOrangeBull.mqh"
#include "OrangeBull_M30_120_HighVol.mqh"


class CArrayOrangeBull_M30_120_HighVol :public CArrayOrangeBull
{
   public: CArrayOrangeBull_M30_120_HighVol(const  GraphicsSettingsStruct & graphicsSettingsStruct, CCustomBB* BB, CCustomBB* bigBB);
   public: ~CArrayOrangeBull_M30_120_HighVol(){};

   protected: virtual CAreaWave* NewWave(){return(new COrangeBull_M30_120_HighVol(_graphicsSettingsStruct, GetPointer(this)));};
};


CArrayOrangeBull_M30_120_HighVol::CArrayOrangeBull_M30_120_HighVol(const GraphicsSettingsStruct & graphicsSettingsStruct, CCustomBB* BB, CCustomBB* bigBB):
CArrayOrangeBull(graphicsSettingsStruct, BB, bigBB)
{
}
