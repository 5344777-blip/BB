#include "..\..\..\..\..\Core\Wave\MA\MABull.mqh"


class CBlueBull_M15_120_MediumVol: public CMABull
{
   public: CBlueBull_M15_120_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray);
   public: CBlueBull_M15_120_MediumVol();
   public: ~CBlueBull_M15_120_MediumVol();

   public: CBlueBull_M15_120_MediumVol(const CMABull &waveBlue);
   public: CBlueBull_M15_120_MediumVol(const CBlueBull_M15_120_MediumVol &waveBlue);

   private: virtual bool IsTouch(int shift = 0);
};


CBlueBull_M15_120_MediumVol::CBlueBull_M15_120_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray):
CMABull(graphicsSettingsStruct,headArray)
{
}


CBlueBull_M15_120_MediumVol::~CBlueBull_M15_120_MediumVol()
{
}


bool CBlueBull_M15_120_MediumVol::IsTouch(int shift = 0)
{
   CArrayMABull* headArray = (CArrayMABull*)(_headArray);
   bool result = false;

   result = result ||((headArray._MA.MA(1) - headArray._MA.MA(10)) > PointATR(70) &&
   (headArray._MA.IsTouchTop(1 + shift,60)));

   result = result ||((headArray._MA.MA(1) - headArray._MA.MA(10)) > PointATR(50) &&
   (headArray._MA.IsTouchTop(1 + shift,50)));


   return (result && !headArray._isPenetrationBBMiddle ) || (!headArray._isPenetrationBBMiddle && (headArray._MA.IsTouchTop(1 + shift,40)));
}
