#include "..\..\..\..\..\Core\Wave\MA\MABull.mqh"


class CPurpleBear_M15_480_MediumVol: public CAreaWave
{
   public: CPurpleBear_M15_480_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray);
   public: CPurpleBear_M15_480_MediumVol();
   public: ~CPurpleBear_M15_480_MediumVol();

   public: CPurpleBear_M15_480_MediumVol(const CAreaWave &wave);
   public: CPurpleBear_M15_480_MediumVol(const CPurpleBear_M15_480_MediumVol &wave);

   private: virtual bool IsConditionStart(int shift = 0);
   private: virtual bool IsConditionFinish(int shift = 0);
};


CPurpleBear_M15_480_MediumVol::CPurpleBear_M15_480_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray):
CAreaWave(graphicsSettingsStruct,headArray)
{
}


CPurpleBear_M15_480_MediumVol::~CPurpleBear_M15_480_MediumVol()
{
}


bool CPurpleBear_M15_480_MediumVol::IsConditionStart(int shift = 0)
{
   return (iClose(_Symbol,_timeFrame,1 + shift) < ((CArrayPurpleBull*)_headArray).GetBB().Lower(1 + shift) - PointATR(10));
}


bool CPurpleBear_M15_480_MediumVol::IsConditionFinish(int shift = 0)
{
   return (iClose(_Symbol,_timeFrame,1 + shift) > ((CArrayPurpleBull*)_headArray).GetBB().MA(1 + shift) + PointATR(30));
}
