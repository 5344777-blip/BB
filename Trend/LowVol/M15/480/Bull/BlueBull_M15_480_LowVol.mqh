#include "..\..\..\..\..\Core\Wave\MA\MABull.mqh"


class CBlueBull_M15_480_LowVol: public CMABull
{
   public: CBlueBull_M15_480_LowVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray);
   public: CBlueBull_M15_480_LowVol();
   public: ~CBlueBull_M15_480_LowVol();

   public: CBlueBull_M15_480_LowVol(const CMABull &waveBlue);
   public: CBlueBull_M15_480_LowVol(const CBlueBull_M15_480_LowVol &waveBlue);

   private: virtual bool IsTouch(int shift = 0);
};


CBlueBull_M15_480_LowVol::CBlueBull_M15_480_LowVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray):
CMABull(graphicsSettingsStruct,headArray)
{
}


CBlueBull_M15_480_LowVol::~CBlueBull_M15_480_LowVol()
{
}


bool CBlueBull_M15_480_LowVol::IsTouch(int shift = 0)
{
   CArrayMABull* headArray = (CArrayMABull*)(_headArray);
   bool result = false;

   result = result ||((headArray._MA.MA(1) - headArray._MA.MA(10)) > PointATR(60) &&
   (headArray._MA.IsTouchTop(1 + shift,40)));

   result = result ||((headArray._MA.MA(1) - headArray._MA.MA(10)) > PointATR(0) &&
   (headArray._MA.IsTouchTop(1 + shift,60)));


   return (result && !headArray._isPenetrationBBMiddle ) || (!headArray._isPenetrationBBMiddle && (headArray._MA.IsTouchTop(1 + shift,55)));
}
