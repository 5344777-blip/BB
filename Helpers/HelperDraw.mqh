//+------------------------------------------------------------------+
//|                                                   HelperDraw.mqh |
//+------------------------------------------------------------------+
//|                                                                  |
//|                                    Copyright 2019, StabilityAlgo |
//|                                                                  |
//+------------------------------------------------------------------+

#property copyright "StabilityAlgo"
#property link      ""
#include "Bar.mqh"

void DrawNumber(int indexBar,ENUM_TIMEFRAMES timeframes,color clr,int offset, string docket, string patterns, bool back=true, bool selection=true)
{
   datetime time = iTime(Symbol(),timeframes,indexBar);// время  точки привязки
   double price = (offset > 0) ? iHigh(Symbol(),timeframes,indexBar) + offset*_Point : iLow(Symbol(),timeframes,indexBar) + offset*_Point;// цена  точки привязки
   ObjectCreate(0, patterns,OBJ_TEXT,0,time,price);
   ObjectSetInteger(0,patterns,OBJPROP_ANCHOR,ANCHOR_CENTER);
   ObjectSetDouble(0,patterns,OBJPROP_ANGLE,0);

   ObjectSetInteger(0,patterns,OBJPROP_COLOR,clr);
   ObjectSetString(0,patterns,OBJPROP_FONT,"Tahoma");
   ObjectSetInteger(0,patterns,OBJPROP_FONTSIZE,10);
   ObjectSetString(0,patterns,OBJPROP_TEXT,string(docket));
   
   ObjectSetInteger(0,patterns,OBJPROP_BACK,back);
   ObjectSetInteger(0,patterns,OBJPROP_SELECTABLE,selection);
}

void DrawRectangle(datetime dt1,double price1,datetime dt2,double price2, color clr,ENUM_LINE_STYLE style,string patterns, int width = 1)
{
   if(ObjectFind(0,patterns)>=0)
   {
      ObjectMove(0,patterns,1,dt1,price1);
      ObjectMove(0,patterns,0,dt2,price2);
   }
   else
   {
      ObjectCreate(0,patterns,OBJ_RECTANGLE,0,dt1,price1,dt2,price2);

      ObjectSetInteger(0,patterns,OBJPROP_STYLE,style);
      ObjectSetInteger(0,patterns,OBJPROP_COLOR,clr);
      ObjectSetInteger(0,patterns,OBJPROP_BACK,false);
      ObjectSetInteger(0,patterns,OBJPROP_WIDTH,width);
      ObjectSetString(0,patterns,OBJPROP_TEXT,patterns);
   }
}

void DrawArrowUp(int indexBar,color clr, string docket, string patterns)
{
   if(ObjectFind(0,patterns)>=0) ObjectDelete(0,patterns);
   
   datetime time = iTime(Symbol(),PERIOD_H1,indexBar);// время  точки привязки
   double price = iClose(Symbol(),PERIOD_H1,indexBar);// цена  точки привязки
   ObjectCreate(0, patterns,OBJ_ARROW_UP,0,time,price);
   ObjectSetInteger(0,patterns,OBJPROP_ANCHOR,ANCHOR_CENTER);
   ObjectSetDouble(0,patterns,OBJPROP_ANGLE,0);

   ObjectSetInteger(0,patterns,OBJPROP_COLOR,clr);
   ObjectSetString(0,patterns,OBJPROP_FONT,"Tahoma");
   ObjectSetInteger(0,patterns,OBJPROP_FONTSIZE,10);
   ObjectSetString(0,patterns,OBJPROP_TEXT,string(docket));
}

void DrawArrowDown(int indexBar,color clr, string docket, string patterns)
{
   if(ObjectFind(0,patterns)>=0)ObjectDelete(0,patterns);
   
   datetime time = iTime(Symbol(),PERIOD_H1,indexBar);// время  точки привязки
   double price = iClose(Symbol(),PERIOD_H1,indexBar);// цена  точки привязки
   ObjectCreate(0, patterns,OBJ_ARROW_DOWN,0,time,price);
   ObjectSetInteger(0,patterns,OBJPROP_ANCHOR,ANCHOR_CENTER);
   ObjectSetDouble(0,patterns,OBJPROP_ANGLE,0);

   ObjectSetInteger(0,patterns,OBJPROP_COLOR,clr);
   ObjectSetString(0,patterns,OBJPROP_FONT,"Tahoma");
   ObjectSetInteger(0,patterns,OBJPROP_FONTSIZE,10);
   ObjectSetString(0,patterns,OBJPROP_TEXT,string(docket));
}


//*** +++
enum ENUM_DRAW_STYLE 
{
   STYLE_SKY,
   STYLE_STEEL,
   STYLE_LIGHT,
   STYLE_CYAN,
   STYLE_DARKER
};

//рисует галочку по трём точкам индексам
/*bool DrawCheck (int ind1, int ind2, int ind3, string objNamePrefix, ENUM_DRAW_STYLE style=STYLE_SKY, color clr=clrSkyBlue, int width=5)
{
         switch (style)
         {
            case STYLE_STEEL: clr=clrSteelBlue; width=4;
            case STYLE_LIGHT: clr=clrLightBlue; width=4;
            case STYLE_CYAN:  clr=clrLightCyan; width=4;
            case STYLE_DARKER:clr=clrDarkOrange; width=4;
         }
         //упорядочиваем индексы:
         int copy;
         if (ind1>ind2) {copy=ind1; ind1=ind2; ind2=copy;}
         if (ind3<ind2) {copy=ind3; ind3=ind2; ind2=copy;}
        //--выделяем трендовую линию последнего зигзага 14--
         CANDLE_STRUCTURE node1, node2, node3;
         ind1--; ind2--; ind3--;
         if(!RecognizeCandle(Symbol(),PERIOD_H1,iTime(Symbol(),PERIOD_H1,ind1),30,node1)) return false;
         if(!RecognizeCandle(Symbol(),PERIOD_H1,iTime(Symbol(),PERIOD_H1,ind2),30,node2)) return false;
         if(!RecognizeCandle(Symbol(),PERIOD_H1,iTime(Symbol(),PERIOD_H1,ind3),30,node3)) return false;
         datetime tm1=iTime(Symbol(),PERIOD_H1,ind1),
                  tm2=iTime(Symbol(),PERIOD_H1,ind2),
                  tm3=iTime(Symbol(),PERIOD_H1,ind3);
                  
         string pfx=TimeToString(iTime(Symbol(),PERIOD_H1,1));
         double node3mid=(node3.high+node3.low+node3.open+node3.close)/4,
                node2mid=(node2.high+node2.low+node2.open+node2.close)/4,
                node1mid=(node1.high+node1.low+node1.open+node1.close)/4;

            ObjectCreate(0,objNamePrefix+"PrevLine"+pfx,OBJ_TREND,0,tm3,node3mid>node2mid?node3.high:node3.low,tm2,node2mid<node3mid?node2.low:node2.high);
            ObjectSetInteger(0,objNamePrefix+"PrevLine"+pfx,OBJPROP_COLOR,clrSkyBlue);
            ObjectSetInteger(0,objNamePrefix+"PrevLine"+pfx,OBJPROP_WIDTH,width);
            ObjectCreate(0,objNamePrefix+"LastLine"+pfx,OBJ_TREND,0,tm2,node2mid<node1mid?node2.low:node2.high,tm1,node1mid>node2mid?node1.high:node1.low);
            ObjectSetInteger(0,objNamePrefix+"LastLine"+pfx,OBJPROP_COLOR,clrSkyBlue);
            ObjectSetInteger(0,objNamePrefix+"LastLine"+pfx,OBJPROP_WIDTH,width);

         return true;
         //---------       
}
*/
//рисует линию по двум точкам индексам
/*bool DrawLine (int ind1, int ind2, string objNamePrefix, ENUM_DRAW_STYLE style=STYLE_SKY, color clr=clrSkyBlue, int width=5)
{
         switch (style)
         {
            case STYLE_STEEL: clr=clrSteelBlue; width=4;
            case STYLE_LIGHT: clr=clrLightBlue; width=4;
            case STYLE_CYAN:  clr=clrLightCyan; width=4;
            case STYLE_DARKER:clr=clrDarkOrange; width=3;
         }
         //упорядочиваем индексы:
         int copy;
         if (ind1>ind2) {copy=ind1; ind1=ind2; ind2=copy;}
        //--выделяем трендовую линию последнего зигзага 14--
         CANDLE_STRUCTURE node1, node2, node3;
         ind1--; ind2--; 
         if(!RecognizeCandle(Symbol(),PERIOD_H1,iTime(Symbol(),PERIOD_H1,ind1),30,node1)) return false;
         if(!RecognizeCandle(Symbol(),PERIOD_H1,iTime(Symbol(),PERIOD_H1,ind2),30,node2)) return false;
         datetime tm1=iTime(Symbol(),PERIOD_H1,ind1),
                  tm2=iTime(Symbol(),PERIOD_H1,ind2);
                  
         string pfx=TimeToString(iTime(Symbol(),PERIOD_H1,1));
         double node2mid=(node2.high+node2.low+node2.open+node2.close)/4,
                node1mid=(node1.high+node1.low+node1.open+node1.close)/4;

            ObjectCreate(0,objNamePrefix+"LastLine"+pfx,OBJ_TREND,0,tm2,node2mid<node1mid?node2.low:node2.high,tm1,node1mid>node2mid?node1.high:node1.low);
            ObjectSetInteger(0,objNamePrefix+"LastLine"+pfx,OBJPROP_COLOR,clrSkyBlue);
            ObjectSetInteger(0,objNamePrefix+"LastLine"+pfx,OBJPROP_WIDTH,width);

         return true;
         //---------       
}
*/
//рисует большое наклонное под прямым углом число
void DrawCount(int countzebra,color clr)
{
      ObjectCreate(0, "Patterns"+string(iTime(Symbol(),Period(),1))+string((datetime)PositionGetInteger(POSITION_TIME)),OBJ_TEXT,0,iTime(Symbol(),Period(),1),iHigh(Symbol(),Period(),1));
      ObjectSetInteger(0,"Patterns"+string(iTime(Symbol(),Period(),1))+string((datetime)PositionGetInteger(POSITION_TIME)),OBJPROP_ANCHOR,ANCHOR_LEFT);
      ObjectSetDouble(0,"Patterns"+string(iTime(Symbol(),Period(),1))+string((datetime)PositionGetInteger(POSITION_TIME)),OBJPROP_ANGLE,90);
  
      ObjectSetInteger(0,"Patterns"+string(iTime(Symbol(),Period(),1))+string((datetime)PositionGetInteger(POSITION_TIME)),OBJPROP_COLOR,clr);
      ObjectSetString(0,"Patterns"+string(iTime(Symbol(),Period(),1))+string((datetime)PositionGetInteger(POSITION_TIME)),OBJPROP_FONT,"Tahoma");
      ObjectSetInteger(0,"Patterns"+string(iTime(Symbol(),Period(),1))+string((datetime)PositionGetInteger(POSITION_TIME)),OBJPROP_FONTSIZE,14);
      ObjectSetString(0,"Patterns"+string(iTime(Symbol(),Period(),1))+string((datetime)PositionGetInteger(POSITION_TIME)),OBJPROP_TEXT,"    "+string(countzebra));
}