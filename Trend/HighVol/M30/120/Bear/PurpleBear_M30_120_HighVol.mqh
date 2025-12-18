#include "..\..\..\..\..\Core\Wave\MA\MABull.mqh"


class CPurpleBear_M30_120_HighVol: public CAreaWave
{
   public: CPurpleBear_M30_120_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray);
   public: CPurpleBear_M30_120_HighVol();
   public: ~CPurpleBear_M30_120_HighVol();

   public: CPurpleBear_M30_120_HighVol(const CAreaWave &wave);
   public: CPurpleBear_M30_120_HighVol(const CPurpleBear_M30_120_HighVol &wave);

   private: virtual bool IsConditionStart(int shift = 0);
   private: virtual bool IsConditionFinish(int shift = 0);
};


CPurpleBear_M30_120_HighVol::CPurpleBear_M30_120_HighVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray):
CAreaWave(graphicsSettingsStruct,headArray)
{
}


CPurpleBear_M30_120_HighVol::~CPurpleBear_M30_120_HighVol()
{
}


bool CPurpleBear_M30_120_HighVol::IsConditionStart(int shift = 0)
{
   return (iClose(_Symbol,_timeFrame,1 + shift) < ((CArrayPurpleBear*)_headArray).GetBB().Lower(1 + shift) - PointATR(10));
}


bool CPurpleBear_M30_120_HighVol::IsConditionFinish(int shift = 0)
{
   return (iClose(_Symbol,_timeFrame,1 + shift) > ((CArrayPurpleBear*)_headArray).GetBB().MA(1 + shift) - ((CArrayPurpleBear*)_headArray).GetBB().Delta(1 + shift) * 0.3 + PointATR(40));
}
