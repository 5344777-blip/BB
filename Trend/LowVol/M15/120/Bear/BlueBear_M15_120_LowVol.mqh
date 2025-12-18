#include "..\..\..\..\..\Core\Wave\MA\MABear.mqh"


class CBlueBear_M15_120_LowVol: public CMABear
{
   public: CBlueBear_M15_120_LowVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray);
   public: CBlueBear_M15_120_LowVol(){};
   public: ~CBlueBear_M15_120_LowVol();

   public: CBlueBear_M15_120_LowVol(const CMABear &waveBlue);
   public: CBlueBear_M15_120_LowVol(const CBlueBear_M15_120_LowVol &waveBlue);

   private: virtual bool IsTouch(int shift = 0);
};


CBlueBear_M15_120_LowVol::CBlueBear_M15_120_LowVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray):
CMABear(graphicsSettingsStruct, headArray)
{
}


CBlueBear_M15_120_LowVol::~CBlueBear_M15_120_LowVol()
{
}


bool CBlueBear_M15_120_LowVol::IsTouch(int shift = 0)
{
   CArrayMABear* headArray = (CArrayMABear*)(_headArray);
   bool result = false;

   result = result ||((headArray._MA.MA(10) - headArray._MA.MA(1)) > PointATR(70) &&
   (headArray._MA.IsTouchBottom(1 + shift,60)));

   result = result ||((headArray._MA.MA(10) - headArray._MA.MA(1)) > PointATR(50) &&
   (headArray._MA.IsTouchBottom(1 + shift,50)));


   return (result && !headArray._isPenetrationBBMiddle ) || (!headArray._isPenetrationBBMiddle && (headArray._MA.IsTouchBottom(1 + shift,40)));
}
