#include "..\..\..\..\..\Core\Wave\MA\MABull.mqh"


class CBlueBull_M15_480_HighVol: public CMABull
{
   public: CBlueBull_M15_480_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray);
   public: CBlueBull_M15_480_HighVol();
   public: ~CBlueBull_M15_480_HighVol();

   public: CBlueBull_M15_480_HighVol(const CMABull &waveBlue);
   public: CBlueBull_M15_480_HighVol(const CBlueBull_M15_480_HighVol &waveBlue);

   private: virtual bool IsTouch(int shift = 0);
};


CBlueBull_M15_480_HighVol::CBlueBull_M15_480_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray):
CMABull(graphicsSettingsStruct,headArray)
{
}


CBlueBull_M15_480_HighVol::~CBlueBull_M15_480_HighVol()
{
}


bool CBlueBull_M15_480_HighVol::IsTouch(int shift = 0)
{
   CArrayMABull* headArray = (CArrayMABull*)(_headArray);
   bool result = false;

   //result = result ||((headArray._MA.MA(1) - headArray._MA.MA(200)) > PointATR(200) &&
   //(headArray._MA.IsTouchTop(1 + shift,180)));


   return (result && !headArray._isPenetrationBBMiddle ) || (!headArray._isPenetrationBBMiddle && (headArray._MA.IsTouchTop(1 + shift,120)));
}
