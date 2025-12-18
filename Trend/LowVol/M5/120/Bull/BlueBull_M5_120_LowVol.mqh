#include "..\..\..\..\..\Core\Wave\MA\MABull.mqh"


class CBlueBull_M5_120_LowVol: public CMABull
{
   public: CBlueBull_M5_120_LowVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray);
   public: CBlueBull_M5_120_LowVol();
   public: ~CBlueBull_M5_120_LowVol();

   public: CBlueBull_M5_120_LowVol(const CMABull &waveBlue);
   public: CBlueBull_M5_120_LowVol(const CBlueBull_M5_120_LowVol &waveBlue);

   private: virtual bool IsTouch(int shift = 0);
};


CBlueBull_M5_120_LowVol::CBlueBull_M5_120_LowVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray):
CMABull(graphicsSettingsStruct,headArray)
{
}


CBlueBull_M5_120_LowVol::~CBlueBull_M5_120_LowVol()
{
}


bool CBlueBull_M5_120_LowVol::IsTouch(int shift = 0)
{
   CArrayMABull* headArray = (CArrayMABull*)(_headArray);
   bool result = false;

   result = result ||((headArray._MA.MA(1) - headArray._MA.MA(10)) > PointATR(10) &&
   (headArray._MA.IsTouchTop(1 + shift,30)));


   return (result && !headArray._isPenetrationBBMiddle ) || (!headArray._isPenetrationBBMiddle && (headArray._MA.IsTouchTop(1 + shift,15)));
}
