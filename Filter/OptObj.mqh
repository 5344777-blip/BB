#include "Filter.mqh"
#include "Config.mqh"
#include <Arrays\ArrayObj.mqh>

class COptObj : public CObject
{
   protected: ENUM_FILTER_TYPE _filterType;
   protected: virtual void SetMode() final;
   public: ENUM_MODE_FILTER _mode;
};


void COptObj::SetMode()
{
   switch(InpWhichPrintOrModel)
   {
      case _PRICE:
         switch(_filterType)
         {
            default: _mode = _OFF; break;
         }
      break;

      case _FILTERS_ALL:
         switch(_filterType)
         {
            case FILTERS_ALL : _mode = _PRINT; break;
            case TP1 : _mode = _SP; break;
            default: _mode = _OFF; break;
         }
      break;

      case _FILTERS_ML:
         switch(_filterType)
         {
            case FILTERS_ML : _mode = _PRINT; break;
            case TP1 : _mode = _SP; break;
            default: _mode = _OFF; break;
         }
      break;

      case _MODEL_FIL:
         switch(_filterType)
         {
            case FILTERS_ML : _mode = _MODEL; break;
            case FILTERS_SUPER : _mode = _WORK; break;
            default: _mode = _OFF; break;
         }
      break;


      default: _mode = _OFF; break;
   }
}
