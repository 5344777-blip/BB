#include "..\..\..\..\..\Core\Wave\MA\MABear.mqh"


class CBlueBear_M15_120_HighVol: public CMABear
{
   public: CBlueBear_M15_120_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray);
   public: CBlueBear_M15_120_HighVol(){};
   public: ~CBlueBear_M15_120_HighVol();

   public: CBlueBear_M15_120_HighVol(const CMABear &waveBlue);
   public: CBlueBear_M15_120_HighVol(const CBlueBear_M15_120_HighVol &waveBlue);

   private: virtual bool IsTouch(int shift = 0);
};


CBlueBear_M15_120_HighVol::CBlueBear_M15_120_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray):
CMABear(graphicsSettingsStruct, headArray)
{
}


CBlueBear_M15_120_HighVol::~CBlueBear_M15_120_HighVol()
{
}


bool CBlueBear_M15_120_HighVol::IsTouch(int shift = 0)
{
   CArrayMABear* headArray = (CArrayMABear*)(_headArray);
   bool result = false;

   result = result ||((headArray._MA.MA(10) - headArray._MA.MA(1)) > PointATR(70) &&
   (headArray._MA.IsTouchBottom(1 + shift,60)));

   result = result ||((headArray._MA.MA(10) - headArray._MA.MA(1)) > PointATR(50) &&
   (headArray._MA.IsTouchBottom(1 + shift,50)));


   return (result && !headArray._isPenetrationBBMiddle ) || (!headArray._isPenetrationBBMiddle && (headArray._MA.IsTouchBottom(1 + shift,40)));
}
