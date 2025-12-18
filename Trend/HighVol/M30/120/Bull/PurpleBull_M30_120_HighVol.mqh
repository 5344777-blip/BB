#include "..\..\..\..\..\Core\Wave\MA\MABull.mqh"


class CPurpleBull_M30_120_HighVol: public CAreaWave
{
   public: CPurpleBull_M30_120_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray);
   public: CPurpleBull_M30_120_HighVol();
   public: ~CPurpleBull_M30_120_HighVol();

   public: CPurpleBull_M30_120_HighVol(const CAreaWave &wave);
   public: CPurpleBull_M30_120_HighVol(const CPurpleBull_M30_120_HighVol &wave);

   private: virtual bool IsConditionStart(int shift = 0);
   private: virtual bool IsConditionFinish(int shift = 0);
};


CPurpleBull_M30_120_HighVol::CPurpleBull_M30_120_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray):
CAreaWave(graphicsSettingsStruct,headArray)
{
}


CPurpleBull_M30_120_HighVol::~CPurpleBull_M30_120_HighVol()
{
}


bool CPurpleBull_M30_120_HighVol::IsConditionStart(int shift = 0)
{
   return (iClose(_Symbol,_timeFrame,1 + shift) > ((CArrayPurpleBull*)_headArray).GetBB().Upper(1 + shift) + PointATR(10));
}


bool CPurpleBull_M30_120_HighVol::IsConditionFinish(int shift = 0)
{
   return (iClose(_Symbol,_timeFrame,1 + shift) < ((CArrayPurpleBull*)_headArray).GetBB().MA(1 + shift) + ((CArrayPurpleBull*)_headArray).GetBB().Delta(1 + shift) * 0.3 - PointATR(40));
}
