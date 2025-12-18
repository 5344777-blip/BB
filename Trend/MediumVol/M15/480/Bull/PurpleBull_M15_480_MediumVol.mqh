#include "..\..\..\..\..\Core\Wave\MA\MABull.mqh"


class CPurpleBull_M15_480_MediumVol: public CAreaWave
{
   public: CPurpleBull_M15_480_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray);
   public: CPurpleBull_M15_480_MediumVol();
   public: ~CPurpleBull_M15_480_MediumVol();

   public: CPurpleBull_M15_480_MediumVol(const CAreaWave &wave);
   public: CPurpleBull_M15_480_MediumVol(const CPurpleBull_M15_480_MediumVol &wave);

   private: virtual bool IsConditionStart(int shift = 0);
   private: virtual bool IsConditionFinish(int shift = 0);
};


CPurpleBull_M15_480_MediumVol::CPurpleBull_M15_480_MediumVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray):
CAreaWave(graphicsSettingsStruct,headArray)
{
}


CPurpleBull_M15_480_MediumVol::~CPurpleBull_M15_480_MediumVol()
{
}


bool CPurpleBull_M15_480_MediumVol::IsConditionStart(int shift = 0)
{
   return (iClose(_Symbol,_timeFrame,1 + shift) > ((CArrayPurpleBull*)_headArray).GetBB().Upper(1 + shift) + PointATR(10));
}


bool CPurpleBull_M15_480_MediumVol::IsConditionFinish(int shift = 0)
{
   return (iClose(_Symbol,_timeFrame,1 + shift) < ((CArrayPurpleBull*)_headArray).GetBB().MA(1 + shift) - PointATR(30));
}
