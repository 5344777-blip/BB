#include <Arrays\ArrayObj.mqh>
#include "MagentaBear.mqh"


class CArrayMagentaBear : public CArraySubWave
{
   public: CArrayMagentaBear(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL);
   public: CMagentaBear* At(const int index)const {return CArrayObj::At(index);};
};


CArrayMagentaBear::CArrayMagentaBear(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL):
CArraySubWave(graphicsSettingsStruct,headRedWave)
{
}

