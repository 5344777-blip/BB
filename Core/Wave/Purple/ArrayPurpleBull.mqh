#include "..\ArraySubWave.mqh"


class CArrayPurpleBull :public CArraySubWave
{
   public:  CArrayPurpleBull(const  GraphicsSettingsStruct & graphicsSettingsStruct, CCustomBB* BB);
   public:  ~CArrayPurpleBull(){};

   private: CCustomBB* _BB;
   public: CCustomBB* GetBB(){return _BB;};
};


CArrayPurpleBull::CArrayPurpleBull(const GraphicsSettingsStruct & graphicsSettingsStruct, CCustomBB* BB):
CArraySubWave(graphicsSettingsStruct)
{
   _timeFrame = BB.Period();
   _BB = BB;
}
