#include "..\..\..\..\..\Core\Wave\MA\MABear.mqh"


class CBlueBear_M1_120_HighVol: public CMABear
{
   public: CBlueBear_M1_120_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray);
   public: CBlueBear_M1_120_HighVol(){};
   public: ~CBlueBear_M1_120_HighVol();

   public: CBlueBear_M1_120_HighVol(const CMABear &waveBlue);
   public: CBlueBear_M1_120_HighVol(const CBlueBear_M1_120_HighVol &waveBlue);

   private: virtual bool IsTouch(int shift = 0);
};


CBlueBear_M1_120_HighVol::CBlueBear_M1_120_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray):
CMABear(graphicsSettingsStruct, headArray)
{
}


CBlueBear_M1_120_HighVol::~CBlueBear_M1_120_HighVol()
{
}


bool CBlueBear_M1_120_HighVol::IsTouch(int shift = 0)
{
   CArrayMABear* headArray = (CArrayMABear*)(_headArray);
   bool result = false;

   return (result && !headArray._isPenetrationBBMiddle ) || (!headArray._isPenetrationBBMiddle && (headArray._MA.IsTouchBottom(1 + shift,8)));
}
