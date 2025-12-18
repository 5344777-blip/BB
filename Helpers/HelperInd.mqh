#include "Bar.mqh"
#include "../Wraps/BarInfo.mqh"

CBar* Bar(int i){return ExtExpert._arrayBar_M15.GetBars(i);}
CBar* Bar_M5(int i){return ExtExpert._arrayBar_M5.GetBars(i);}
CBar* Bar_M1(int i){return ExtExpert._arrayBar_M1.GetBars(i);}
CBar* Bar_M30(int i){return ExtExpert._arrayBar_M30.GetBars(i);}
//CBarInfo* BarInfo(){return ExtExpert._barInfo;}

void PositionClose(CPositionInfo* position)
{
   CTrade trade;
   trade.SetExpertMagicNumber(position.Magic());
   trade.PositionClose(position.Ticket());
}
