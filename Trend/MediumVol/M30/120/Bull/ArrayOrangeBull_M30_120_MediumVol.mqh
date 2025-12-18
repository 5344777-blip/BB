#include "..\..\..\..\..\Core\Wave\Orange\ArrayOrangeBull.mqh"
#include "OrangeBull_M30_120_MediumVol.mqh"


class CArrayOrangeBull_M30_120_MediumVol :public CArrayOrangeBull
{
   public: CArrayOrangeBull_M30_120_MediumVol(const  GraphicsSettingsStruct & graphicsSettingsStruct, CCustomBB* BB, CCustomBB* bigBB);
   public: ~CArrayOrangeBull_M30_120_MediumVol(){};

   protected: virtual CAreaWave* NewWave(){return(new COrangeBull_M30_120_MediumVol(_graphicsSettingsStruct, GetPointer(this)));};
};


CArrayOrangeBull_M30_120_MediumVol::CArrayOrangeBull_M30_120_MediumVol(const GraphicsSettingsStruct & graphicsSettingsStruct, CCustomBB* BB, CCustomBB* bigBB):
CArrayOrangeBull(graphicsSettingsStruct, BB, bigBB)
{
}
