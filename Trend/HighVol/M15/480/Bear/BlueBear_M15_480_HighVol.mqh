#include "..\..\..\..\..\Core\Wave\MA\MABear.mqh"


class CBlueBear_M15_480_HighVol: public CMABear
{
   public: CBlueBear_M15_480_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray);
   public: CBlueBear_M15_480_HighVol(){};
   public: ~CBlueBear_M15_480_HighVol();

   public: CBlueBear_M15_480_HighVol(const CMABear &waveBlue);
   public: CBlueBear_M15_480_HighVol(const CBlueBear_M15_480_HighVol &waveBlue);

   private: virtual bool IsTouch(int shift = 0);
};


CBlueBear_M15_480_HighVol::CBlueBear_M15_480_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray):
CMABear(graphicsSettingsStruct, headArray)
{
}


CBlueBear_M15_480_HighVol::~CBlueBear_M15_480_HighVol()
{
}


bool CBlueBear_M15_480_HighVol::IsTouch(int shift = 0)
{
   CArrayMABear* headArray = (CArrayMABear*)(_headArray);
   bool result = false;

   //result = result ||((headArray._MA.MA(200) - headArray._MA.MA(1)) > PointATR(200) &&
   //(headArray._MA.IsTouchBottom(1 + shift,180)));


   return (result && !headArray._isPenetrationBBMiddle ) || (!headArray._isPenetrationBBMiddle && (headArray._MA.IsTouchBottom(1 + shift,120)));
}